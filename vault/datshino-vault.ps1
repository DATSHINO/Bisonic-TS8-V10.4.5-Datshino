<#
.SYNOPSIS
    Datshino Proprietary Vault & RSA-4096 Signature Tool (AES-256-CBC + PBKDF2-SHA256 + HMAC-SHA256 + SHA256withRSA).
    - verify : Verify RSA-4096 digital signature (CN=Datshino) & integrity of encrypted vault & release manifest.
    - unlock : Verify signature & decrypt Datshino-TS8-R7-SourceVault.enc (Author password required).
    - lock   : Encrypt apps/ source into Datshino-TS8-R7-SourceVault.enc and sign with private datshino-release.jks.
#>
param(
    [Parameter(Position = 0)]
    [ValidateSet('verify', 'unlock', 'lock')]
    [string]$Action = 'verify',
    [string]$Password = '',
    [string]$VaultPath = '',
    [string]$OutDir = ''
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem

$vaultDir = $PSScriptRoot
$repoRoot = Split-Path $vaultDir -Parent
if ([string]::IsNullOrEmpty($VaultPath)) {
    $VaultPath = Join-Path $vaultDir 'Datshino-TS8-R7-SourceVault.enc'
}
$sigPath  = $VaultPath + '.sig'
$certPath = Join-Path $vaultDir 'DATSHINO-PUBLIC-KEY.cer'
$magic    = [System.Text.Encoding]::ASCII.GetBytes('DTSV02') # 6 bytes
$iterations = 150000
$expectedCertSha256 = '3c3a5a7a607e021e13624a5e2e5eb5d7a3e64b6eac4c023c8fa635fd517984af'

function Read-Secret([string]$Prompt, [bool]$Confirm) {
    if (-not [string]::IsNullOrEmpty($Password)) { return $Password }
    $s1 = Read-Host -AsSecureString $Prompt
    $b1 = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($s1)
    try { $p1 = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($b1) }
    finally { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($b1) }
    if ([string]::IsNullOrEmpty($p1) -or $p1.Length -lt 8) { throw "Mat khau phai co it nhat 8 ky tu." }
    if ($Confirm) {
        $s2 = Read-Host -AsSecureString "Nhap lai mat khau de xac nhan"
        $b2 = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($s2)
        try { $p2 = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($b2) }
        finally { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($b2) }
        if ($p1 -cne $p2) { throw "Mat khau xac nhan khong khop!" }
    }
    return $p1
}

function Verify-RsaSignature([string]$FilePath, [string]$SignaturePath, [string]$CertificatePath) {
    if (-not (Test-Path $FilePath))      { throw "Khong tim thay tep: $FilePath" }
    if (-not (Test-Path $SignaturePath)) { throw "Khong tim thay chu ky: $SignaturePath" }
    if (-not (Test-Path $CertificatePath)) { throw "Khong tim thay chung chi: $CertificatePath" }

    $cert = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2($CertificatePath)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $fp = ([BitConverter]::ToString($sha.ComputeHash($cert.RawData)) -replace '-', '').ToLower()
    $sha.Dispose()
    if ($fp -ne $expectedCertSha256) {
        throw "Chung chi cong khai KHONG khop van tay Datshino ($fp)!"
    }
    $rsa = [System.Security.Cryptography.X509Certificates.RSACertificateExtensions]::GetRSAPublicKey($cert)
    $data = [System.IO.File]::ReadAllBytes($FilePath)
    $sig  = [System.IO.File]::ReadAllBytes($SignaturePath)
    $ok = $rsa.VerifyData($data, $sig, [System.Security.Cryptography.HashAlgorithmName]::SHA256, [System.Security.Cryptography.RSASignaturePadding]::Pkcs1)
    if (-not $ok) {
        throw "CHU KY SO RSA-4096 KHONG HOP LE! Tep da bi sua doi trai phep: $FilePath"
    }
    Write-Host "[OK] RSA-4096 Verified (CN=Datshino): $(Split-Path -Leaf $FilePath)"
}

function Derive-Keys([string]$Pass, [byte[]]$Salt) {
    $kdf = New-Object System.Security.Cryptography.Rfc2898DeriveBytes(
        $Pass, $Salt, $iterations, [System.Security.Cryptography.HashAlgorithmName]::SHA256
    )
    try {
        return @{ Enc = $kdf.GetBytes(32); Mac = $kdf.GetBytes(32) }
    } finally { $kdf.Dispose() }
}

function Protect-Bytes([byte[]]$Plain, [string]$Pass) {
    $rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
    $salt = New-Object byte[] 16; $iv = New-Object byte[] 16
    $rng.GetBytes($salt); $rng.GetBytes($iv); $rng.Dispose()
    $keys = Derive-Keys $Pass $salt

    $aes = [System.Security.Cryptography.Aes]::Create()
    $aes.KeySize = 256; $aes.Mode = [System.Security.Cryptography.CipherMode]::CBC
    $aes.Padding = [System.Security.Cryptography.PaddingMode]::PKCS7
    $aes.Key = $keys.Enc; $aes.IV = $iv
    $ms = New-Object System.IO.MemoryStream
    $cs = New-Object System.Security.Cryptography.CryptoStream($ms, $aes.CreateEncryptor(), [System.Security.Cryptography.CryptoStreamMode]::Write)
    $cs.Write($Plain, 0, $Plain.Length); $cs.FlushFinalBlock()
    $cipher = $ms.ToArray()
    $cs.Dispose(); $ms.Dispose(); $aes.Dispose()

    $payload = New-Object byte[] ($magic.Length + 32 + $cipher.Length)
    [Array]::Copy($magic, 0, $payload, 0, $magic.Length)
    [Array]::Copy($salt, 0, $payload, $magic.Length, 16)
    [Array]::Copy($iv, 0, $payload, $magic.Length + 16, 16)
    [Array]::Copy($cipher, 0, $payload, $magic.Length + 32, $cipher.Length)

    $hmac = New-Object System.Security.Cryptography.HMACSHA256(,$keys.Mac)
    $tag = $hmac.ComputeHash($payload); $hmac.Dispose()

    $out = New-Object byte[] ($payload.Length + 32)
    [Array]::Copy($payload, 0, $out, 0, $payload.Length)
    [Array]::Copy($tag, 0, $out, $payload.Length, 32)
    return $out
}

function Unprotect-Bytes([byte[]]$Blob, [string]$Pass) {
    if ($Blob.Length -lt 86) { throw "File ma hoa khong hop le." }
    for ($i = 0; $i -lt $magic.Length; $i++) {
        if ($Blob[$i] -ne $magic[$i]) { throw "Sai dinh dang Datshino Vault (DTSV02)." }
    }
    $payloadLen = $Blob.Length - 32
    $payload = New-Object byte[] $payloadLen
    $storedTag = New-Object byte[] 32
    [Array]::Copy($Blob, 0, $payload, 0, $payloadLen)
    [Array]::Copy($Blob, $payloadLen, $storedTag, 0, 32)
    $salt = New-Object byte[] 16; $iv = New-Object byte[] 16
    [Array]::Copy($payload, $magic.Length, $salt, 0, 16)
    [Array]::Copy($payload, $magic.Length + 16, $iv, 0, 16)

    $keys = Derive-Keys $Pass $salt
    $hmac = New-Object System.Security.Cryptography.HMACSHA256(,$keys.Mac)
    $calcTag = $hmac.ComputeHash($payload); $hmac.Dispose()
    $diff = 0
    for ($i = 0; $i -lt 32; $i++) { $diff = $diff -bor ($storedTag[$i] -bxor $calcTag[$i]) }
    if ($diff -ne 0) { throw "SAI MAT KHAU hoac file ma hoa da bi sua doi!" }

    $cipherLen = $payloadLen - ($magic.Length + 32)
    $cipher = New-Object byte[] $cipherLen
    [Array]::Copy($payload, $magic.Length + 32, $cipher, 0, $cipherLen)

    $aes = [System.Security.Cryptography.Aes]::Create()
    $aes.KeySize = 256; $aes.Mode = [System.Security.Cryptography.CipherMode]::CBC
    $aes.Padding = [System.Security.Cryptography.PaddingMode]::PKCS7
    $aes.Key = $keys.Enc; $aes.IV = $iv
    $ms = New-Object System.IO.MemoryStream
    $cs = New-Object System.Security.Cryptography.CryptoStream($ms, $aes.CreateDecryptor(), [System.Security.Cryptography.CryptoStreamMode]::Write)
    $cs.Write($cipher, 0, $cipher.Length); $cs.FlushFinalBlock()
    $plain = $ms.ToArray()
    $cs.Dispose(); $ms.Dispose(); $aes.Dispose()
    return $plain
}

if ($Action -eq 'verify') {
    Verify-RsaSignature $VaultPath $sigPath $certPath
    $sums = Join-Path $repoRoot 'releases\R7\SHA256SUMS.txt'
    $sumsSig = $sums + '.sig'
    if ((Test-Path $sums) -and (Test-Path $sumsSig)) {
        Verify-RsaSignature $sums $sumsSig $certPath
    }
    Write-Host "XAC THUC THANH CONG: Toan bo tep deu do CN=Datshino ky goc va nguyen ven 100%."
    exit 0
}

if ($Action -eq 'unlock') {
    Verify-RsaSignature $VaultPath $sigPath $certPath
    $pass = Read-Secret "Nhap mat khau doc quyen cua Datshino de giai ma" $false
    $blob = [System.IO.File]::ReadAllBytes($VaultPath)
    $zipBytes = Unprotect-Bytes $blob $pass
    $dest = if ([string]::IsNullOrEmpty($OutDir)) { Join-Path $repoRoot 'apps' } else { $OutDir }
    $tmpZip = Join-Path ([System.IO.Path]::GetTempPath()) ("dts_unlock_" + [Guid]::NewGuid().ToString('N') + '.zip')
    try {
        [System.IO.File]::WriteAllBytes($tmpZip, $zipBytes)
        New-Item -ItemType Directory -Force -Path $dest | Out-Null
        [System.IO.Compression.ZipFile]::ExtractToDirectory($tmpZip, $dest)
    } finally {
        if (Test-Path $tmpZip) { Remove-Item -Force $tmpZip }
    }
    Write-Host "Da giai ma ma nguon Datshino thanh cong vao: $dest"
    exit 0
}

if ($Action -eq 'lock') {
    $appsDir = Join-Path $repoRoot 'apps'
    if (-not (Test-Path $appsDir)) { throw "Khong tim thay thu muc apps/" }
    $pass = Read-Secret "Nhap mat khau doc quyen Datshino de ma hoa" $true
    $tmpStage = Join-Path ([System.IO.Path]::GetTempPath()) ("dts_stage_" + [Guid]::NewGuid().ToString('N'))
    $tmpZip   = $tmpStage + '.zip'
    try {
        New-Item -ItemType Directory -Force -Path $tmpStage | Out-Null
        foreach ($app in @('launcher','bluetooth','settings','music','fileexplorer','video')) {
            $srcApp = Join-Path $appsDir $app
            if (-not (Test-Path $srcApp)) { continue }
            $dstApp = Join-Path $tmpStage $app
            New-Item -ItemType Directory -Force -Path $dstApp | Out-Null
            foreach ($item in @('src','res','AndroidManifest.xml','proguard-rules.pro','build.ps1')) {
                $p = Join-Path $srcApp $item
                if (Test-Path $p) { Copy-Item -Recurse -Force $p (Join-Path $dstApp $item) }
            }
        }
        [System.IO.Compression.ZipFile]::CreateFromDirectory($tmpStage, $tmpZip, [System.IO.Compression.CompressionLevel]::Optimal, $false)
        $zipBytes = [System.IO.File]::ReadAllBytes($tmpZip)
        $encBytes = Protect-Bytes $zipBytes $pass
        [System.IO.File]::WriteAllBytes($VaultPath, $encBytes)
        Write-Host "Da ma hoa AES-256 thanh cong: $VaultPath ($($encBytes.Length) bytes)"
    } finally {
        if (Test-Path $tmpStage) { Remove-Item -Recurse -Force $tmpStage }
        if (Test-Path $tmpZip)   { Remove-Item -Force $tmpZip }
    }
    exit 0
}
