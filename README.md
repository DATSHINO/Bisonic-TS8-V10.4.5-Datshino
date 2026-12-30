# Bisonic TS8 Custom Firmware — Datshino R7 (`V10.4.5_TW2-X`)

![Device](https://img.shields.io/badge/Device-Bisonic%20TS8%20(Topway%20TW2--X)-58D0DC?style=flat-square)
![Base ROM](https://img.shields.io/badge/Base%20ROM-V10.4.5__20191207-9E7CD6?style=flat-square)
![Android](https://img.shields.io/badge/Android-6.0%20(API%2023)-4CD4A0?style=flat-square)
![Release](https://img.shields.io/badge/Release-Datshino%20R7-58D0DC?style=flat-square)
![Signing](https://img.shields.io/badge/Signed-Datshino%20RSA--4096%20%2B%20R8-6B8BD6?style=flat-square)
![License](https://img.shields.io/badge/License-Proprietary%20%E2%80%94%20All%20Rights%20Reserved-E5534B?style=flat-square)

> **BẢN QUYỀN ĐỘC QUYỀN (`ALL RIGHTS RESERVED © DATSHINO`):** Đây là bản mod **độc quyền — KHÔNG PHẢI MÃ NGUỒN MỞ** (xem [`LICENSE`](./LICENSE)). Nghiêm cấm giải mã, dịch ngược, chỉnh sửa, đóng gói lại hoặc phân phối lại trái phép. Toàn bộ mã nguồn được mã hóa **`AES-256-CBC + PBKDF2-HMAC-SHA256 (150,000 vòng) + HMAC-SHA256`** và ký số **`RSA-4096 (CN=Datshino)`** trong [`vault/Datshino-TS8-R7-SourceVault.enc`](./vault/Datshino-TS8-R7-SourceVault.enc) — **chỉ duy nhất tác giả Datshino** có mật khẩu và khóa ký để mở & chỉnh sửa.

Bản firmware tùy biến và **bộ 6 ứng dụng buồng lái** dành riêng cho đầu màn hình ô tô **Bisonic TS8 (Topway TS8)**, phát triển sạch trực tiếp từ nền ROM gốc **`V10.4.5_20191207.121529_TW2-X`** (`1024×600`, `SC9832A`, `ROHM37534`, `GreenEye2 GNSS`, `Marlin WCN`).

### Xác thực Chữ ký số Độc quyền `CN=Datshino`
- **Chứng chỉ công khai:** [`vault/DATSHINO-PUBLIC-KEY.cer`](./vault/DATSHINO-PUBLIC-KEY.cer) (`SHA-256`: `3c3a5a7a607e021e13624a5e2e5eb5d7a3e64b6eac4c023c8fa635fd517984af`)
- **Chữ ký số RSA-4096:** [`vault/Datshino-TS8-R7-SourceVault.enc.sig`](./vault/Datshino-TS8-R7-SourceVault.enc.sig) · [`releases/R7/SHA256SUMS.txt.sig`](./releases/R7/SHA256SUMS.txt.sig)
- **Kiểm tra tính nguyên vẹn & xác thực chính chủ:**
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\vault\datshino-vault.ps1 verify
  ```

> Xem lịch sử thay đổi chi tiết từng bản phát hành tại [`CHANGELOG.md`](./CHANGELOG.md).

---

## 1. Tính năng mới & Nâng cấp trong `Datshino R7`

### 1.1. Đồng hồ Vòng tốc độ 4 màu Cảnh báo An toàn & Tối ưu độ chính xác GPS (`Launcher v5.2.0`)
- **Vòng viền tốc độ chuyển màu tự động theo dải `km/h` thực tế (`AgamaGaugeView`):**
  - **`0 – 24 km/h` → Trắng (`#FFFFFF`)** — *Đang dừng / Tốc độ thấp* (có viền tương phản dịu ở chế độ Ban ngày để vẫn nổi rõ trên nền sáng).
  - **`25 – 60 km/h` → Xanh lá (`#22E584` / `#12B866`)** — *An toàn / Êm ái nội đô*.
  - **`61 – 95 km/h` → Xanh dương (`#2997FF` / `#1A73E8`)** — *Đường trường / Cao tốc ổn định*.
  - **`96 km/h → Max` → Đỏ (`#FF3B30` / `#D92626`)** — *Cảnh báo tốc độ cao / Nguy hiểm* (kèm hiệu ứng nhịp sáng nhẹ dễ nhận biết).
- **Sửa lỗi chữ đè viền dưới đồng hồ:** Căn lại vị trí dòng `GPS Sẵn sàng • MAX` gọn gàng hoàn toàn bên trong mặt đồng hồ, hiển thị kèm nhãn trạng thái tốc độ tương ứng.
- **Lọc nhiễu & làm mượt tốc độ GPS (`EMA + Accuracy Gate`):** Loại bỏ gai tốc độ GPS bất thường khi xe đứng yên, cho số `km/h` và kim cung chạy mượt, chính xác hơn.
- **Tối ưu hiệu năng & RAM toàn bộ Launcher:** Giải mã bản đồ đường phố ở định dạng `RGB_565` (giảm **50% RAM** & kéo bản đồ mượt gấp đôi trên `SC9832A`), loại bỏ cấp phát bộ nhớ thừa trong `onDraw()`, tự tạm dừng vòng lặp sóng nhạc khi thu nhỏ ứng dụng.

### 1.2. Ứng dụng **Bisonic Video (`v1.0.0`)** hoàn toàn mới — Ứng dụng buồng lái thứ 6
- **Giải mã phần cứng trực tiếp (`SurfaceView + MediaPlayer`):** Phát mượt video HD/FullHD trên `SC9832A` với 3 chế độ tỷ lệ (**Vừa khung / Đầy màn / 16:9**).
- **Quét kép Bộ nhớ trong + USB / SDCard:** Kết hợp `MediaStore` và quét trực tiếp thư mục USB (`/mnt/usb_storage/*`, `/storage/*`) cho mọi định dạng phổ biến (`MP4, MKV, AVI, MOV, 3GP, WEBM, M4V, TS, FLV`).
- **Điều khiển cảm ứng chuyên dụng ô tô (`48 – 66 dp`):** Thanh danh sách thu gọn bên trái, HUD tự ẩn sau 4 giây, **vuốt nửa trái chỉnh Độ sáng**, **vuốt nửa phải chỉnh Âm lượng**, **chạm đúp trái/phải tua `-10s` / `+10s`**, nút **Khóa chạm màn hình**, tự nhớ vị trí đang xem dở cho từng video, và mở trực tiếp khi bấm video trong `Bisonic File Explorer`.

### 1.3. Chuẩn hóa 100% liên kết trong **Bisonic Settings (`v1.4.0`)**
- **Sửa đúng liên kết `System Update`:** Chuyển mục **Cập nhật phần mềm qua USB (`System Update`)** mở thẳng **`com.android.settings.CarActivity`** — đúng màn hình **`← Car settings`** gốc chứa *Steering wheel, Navi application, Speech settings, Sleep, Sleep mode, MCU update, System update* (thay vì mở nhầm sang `DoFunCarSetting`).
- **Rà soát & bổ sung toàn bộ liên kết cài đặt TS8 chính xác:**
  - Tách rõ **`Car settings` gốc (`CarActivity`)** và **Cài đặt xe chuyên sâu (`DoFunCarSetting`)**.
  - Bổ sung phím tắt mở thẳng **Học phím vô lăng (`KeyPad2Activity`)**, **App Dẫn đường (`NaviActivity`)**, **Logo khởi động (`LogoActivity`)**, **Cài đặt nhà máy (`FactorySettings`)**, **Hiệu chỉnh cảm ứng (`TouchActivity`)**.
  - Tách rõ **Ngôn ngữ hệ thống (`ACTION_LOCALE_SETTINGS`)** và **Bàn phím & Nhập liệu (`ACTION_INPUT_METHOD_SETTINGS`)**, bổ sung lối tắt **Wi-Fi gốc** & **Bluetooth gốc** cùng phím tắt **System Update** ngay trong tab *Thông tin hệ thống*.

### 1.4. Tối ưu đồng bộ toàn bộ 6 ứng dụng (`targetSdkVersion=22` & nút bấm chuẩn ô tô `46 – 58 dp`)
- Đưa cả **`Bisonic Music v1.3.0`** và **`Bisonic File Explorer v1.3.0`** về `targetSdkVersion=22` (đồng bộ cùng *Launcher, Bluetooth, Settings, Video*) để đọc/ghi Bộ nhớ trong & USB tức thì không bị chặn quyền trên Android 6.0.
- Phóng to toàn bộ nút bấm nhỏ trên **cả 6 ứng dụng** lên chuẩn cảm ứng ô tô (`46 – 58 dp`); chạm video/nhạc trong `File Explorer` mở thẳng vào `Bisonic Video` / `Bisonic Music`.
- Kế thừa trọn vẹn toàn bộ tính năng R6 / R6.1: **Gói Bản đồ Việt Nam Offline tải sẵn (`2,372` ô PNG — `29.68 MB`) + Nhập từ USB 1 chạm**, **Sáng/Tối tự động theo giờ & đèn xe**, **Auto AI DSP chỉnh Bass/EQ/Âm lượng theo từng bài**, **Bluetooth Mod tự mở `DATSHINO`**, **Wi-Fi Mod kết nối trực tiếp**, và **Logo chữ ký `Datshino`**.

---

## 2. Các mục đã fix (tích lũy đến R7)

| Vấn đề | Nguyên nhân | Cách khắc phục |
|---|---|---|
| **Bấm `System Update` trong Cài đặt mod bị đưa sang DoFun thay vì `Car settings`** | Liên kết cũ trỏ vào `com.dofun.carsetting` | Trỏ chính xác vào `com.android.settings.CarActivity` (đúng màn hình `← Car settings` có `System update` & `MCU update`) |
| **Một số liên kết cài đặt chưa hợp lý (Ngôn ngữ mở sang Bàn phím, thiếu lối tắt Vô lăng/Touch/Navi)** | Map Action chưa tách biệt | Chuẩn hóa toàn bộ 7 tab trong `Bisonic Settings v1.4.0` với đúng Activity gốc của TS8 |
| **Chữ `GPS Sẵn sàng • MAX 0` chạm nhẹ vào đầu viền cung đồng hồ** | Tọa độ chữ quá sát đáy vòng `135°–405°` | Căn gọn vào trong mặt đồng hồ + thêm vòng tốc độ **4 màu Trắng / Xanh lá / Xanh dương / Đỏ** |
| **Nút bấm nhỏ hay bấm lệch trên màn hình 1024×600** | Nút cũ `32–36 dp` | Phóng to toàn bộ nút lên **`46 – 58 dp`** trên cả 6 ứng dụng + vùng đệm chạm `+8 dp` trên bản đồ |
| **Music & File Explorer đôi khi bị chặn đọc USB sau Factory Reset** | `targetSdkVersion=23` trên Android 6.0 | Hạ `targetSdkVersion=22` đồng bộ cả 6 app + kết nối thẳng File Explorer → Bisonic Video / Music |
| **Bluetooth mod / Wi-Fi mod / Tự kết nối qua đêm / HFP Call / Marlin** | Đã xử lý triệt để từ R4–R5.2 | Giữ nguyên 100% Marlin/BT gốc, `net.bt.name=Android`, `dexdump`: **0** lời gọi cấm |

---

## 3. Bộ 6 ứng dụng buồng lái & Cấu hình hệ thống (`R8` + ký `CN=Datshino` RSA-4096)

| Ứng dụng | Phiên bản | Kích thước | `targetSdk` | Vị trí `/system` |
|---|---|---:|---:|---|
| **Bisonic Car Launcher** | `5.2.0-Datshino` (`code 17`) | `188,435` B | `22` | `/system/priv-app/BisonicCarLauncher/` |
| **Bisonic Bluetooth** | `1.2.1-Datshino` (`code 5`) | `112,803` B | `22` | `/system/priv-app/BisonicBluetooth/` |
| **Bisonic Settings** | `1.4.0-Datshino` (`code 8`) | `112,378` B | `22` | `/system/priv-app/BisonicSettings/` |
| **Bisonic Music** | `1.3.0-Datshino` (`code 5`) | `104,163` B | `22` | `/system/app/BisonicMusic/` |
| **Bisonic File Explorer** | `1.3.0-Datshino` (`code 6`) | `113,096` B | `22` | `/system/app/BisonicFileExplorer/` |
| **Bisonic Video** *(Mới)* | `1.0.0-Datshino` (`code 1`) | `104,020` B | `22` | `/system/app/BisonicVideo/` |

- **Đã tinh chỉnh hệ thống:** GPS Google SUPL VN (`supl.xml`, `gps.conf`, `config.xml` GPS+BeiDou), Wi-Fi 13 kênh VN (`wpa_supplicant.conf`), `build.prop` tối ưu mượt (`Datshino R7 Tuning`, DNS `1.1.1.1/8.8.8.8`, `vi-VN`, giữ nguyên `net.bt.name=Android`), gỡ 3 hình nền động nặng.
- **Giữ nguyên 100% thành phần gốc:** `boot.img`, `/etc/connectivity_configure.ini`, `/etc/marlinba/connectivity_configure.ini`, `/etc/connectivity_calibration.ini`, `/etc/bluetooth/*`, `com.tw.bt_305c`, `Bluetooth.apk`, `Settings.apk`, `DoFunCarSetting.apk`, `com.tw.music_a41e`, `com.tw.video_869a`, `com.tw.eq`, Google Play.

---

## 4. Cách cài đặt ROM `Datshino R7` & Thêm Bản đồ Offline lên xe

1. Format USB (`8 GB – 32 GB`) chuẩn **`FAT32`** và chép vào **thư mục gốc của USB**:
   - Đúng **3 tệp** trong `USB/`:

| Tệp trong `USB/` | Kích thước | `SHA-256` |
|---|---:|---|
| `71cc15dc-3eed-11e8-ab81-df8b0cfc9c58` | `11,894,816` B | `cac56cc36c6db15ce0cbf612033871ea80a442514954037a03c2f33e377627f0` |
| `72bcb672-3eed-11e8-9400-2be03dc87d31.0` | `419,430,400` B | `63e7ef19222ea2a7d3d74592021947015e9b51ec484c1c81f8ff4c9b9ff9a169` |
| `72bcb672-3eed-11e8-9400-2be03dc87d31.1` | `419,008,516` B | `b8c385297358521f992dc6dcddfdae6151c48992653cb65b6643c30268399392` |

*(Ảnh gốc sau vá `system.img`: `838,438,912` B — `SHA-256`: `edb17e092cf94f5e81fd684cbe6c91dcae59ccf6ae5bfc90c457062abb751d66`)*

   - Chép kèm thư mục **`DatshinoMaps/`** (`2,372` ô PNG Việt Nam Offline) vào cùng thư mục gốc USB.
2. **Nổ máy xe**, cắm USB → **Cài đặt TS8 → Cài đặt xe & GPS → Cập nhật phần mềm (`Car settings → System update`)** *(không chọn MCU update)* → chờ **5 – 10 phút** đến khi đầu tự khởi động lại.
3. Sau khi vào màn hình chính (vẫn giữ USB cắm): bấm **1 chạm** vào nút xanh **`Nhập Map USB`** ở góc dưới-trái khung bản đồ để chép toàn bộ bản đồ Việt Nam Offline vào `/sdcard/DatshinoMaps/tiles/`, chờ xong rồi rút USB!

---

## 5. Kết quả kiểm chứng `R7`
- **`e2fsck -fn`:** Đạt 5/5 bước, **0 lỗi** (mã thoát `0`), dung lượng trống `/system`: **`19.63 MB`**.
- **Nhãn `SELinux`:** **17/17** mục (6 thư mục + 6 APK + 5 cấu hình) đúng `u:object_r:system_file:s0` (`26` byte), `root:root`, `0755`/`0644`.
- **Trích xuất ngược `SHA-256`:** **11/11** tệp chèn/sửa khớp từng byte; **3/3** tệp Marlin/Bluetooth gốc nguyên vẹn + `net.bt.name=Android`.
- **Checksum Topway:** Footer `5C-D4-3B-6D`, tổng kiểm tra vòng `uint32 (mod 2³²)` = **`0` (`PASS`)**.
- **`dexdump` (tất cả 6 APK):** **0** lời gọi cấm (`RECORD_AUDIO`, `Visualizer`, `connectAudio`, `startVoiceRecognition`, `AudioManager.setMode`).

---

*Dự án lưu trữ cá nhân do **Datshino** phát triển & kiểm chứng trên Bisonic TS8 `V10.4.5_TW2-X`.*
