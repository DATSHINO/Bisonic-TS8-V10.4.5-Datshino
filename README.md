# Bisonic TS8 Custom Firmware — Datshino R5.1 (`V10.4.5_TW2-X`)

![Device](https://img.shields.io/badge/Device-Bisonic%20TS8%20(Topway%20TW2--X)-58D0DC?style=flat-square)
![Base ROM](https://img.shields.io/badge/Base%20ROM-V10.4.5__20191207-9E7CD6?style=flat-square)
![Android](https://img.shields.io/badge/Android-6.0%20(API%2023)-4CD4A0?style=flat-square)
![Release](https://img.shields.io/badge/Release-Datshino%20R5.1-58D0DC?style=flat-square)
![Signing](https://img.shields.io/badge/Signed-Datshino%20RSA--4096%20%2B%20R8-6B8BD6?style=flat-square)

Bản firmware tùy biến và bộ 5 ứng dụng buồng lái dành riêng cho đầu màn hình ô tô **Bisonic TS8 (Topway TS8)**, phát triển sạch trực tiếp từ nền ROM gốc **`V10.4.5_20191207.121529_TW2-X`** (`1024×600`, `SC9832A`, `ROHM37534`, `GreenEye2 GNSS`, `Marlin WCN`).

> Xem lịch sử thay đổi chi tiết từng bản phát hành tại [`CHANGELOG.md`](./CHANGELOG.md).

---

## 1. Tính năng mới (`Datshino R5.1`)

### Giao diện Buồng lái Bento Neon Dịu & Brand Lockup `[Logo Crest] DATSHINO`
- **Nhận diện thương hiệu đồng bộ:** Hiển thị biểu tượng khiên vector ghép cùng tên nhà phát triển **`DATSHINO`** trên đảo trạng thái Launcher và thanh điều hướng của *Bluetooth*, *Settings*, *File Explorer*.
- **Thiết kế mới hoàn toàn popup Tất cả ứng dụng (`v4.1.0`):** Đồng bộ 1:1 khung **Double-Bezel Bento Neon Dịu**, gồm thanh lọc danh mục dọc bên trái (`180dp`) có icon vector, bộ đếm ứng dụng, lockup `DATSHINO`, thanh tìm kiếm nổi có nút xóa nhanh (`×`), lưới 5 cột rộng rãi với khung lót icon kính mờ (`bg_icon_well`) và menu nhấn giữ ghim vào **`ô Nhanh 1 / 2 / 3`**.
- **Bố cục màn hình chính Asymmetrical Automotive Bento:** Thanh điều khiển dọc bên trái (`74dp` gần tay người lái), đồng hồ trung tâm AGAMA + cột thông số nhanh (*TRIP / Hi-Fi / EQ*), **Media Island** đồng bộ nhạc Bluetooth & nội bộ, mô hình ô tô **Sports Coupe 3D** và 3 ô ghim nhanh tùy chỉnh.
- **Hệ màu Neon Dịu chống chói:** 10 bảng màu hòa sắc nhẹ nhàng (*Sương băng, Hồng ngọc dịu, Cực quang dịu, Hổ phách ấm, Tím dịu, Bạch kim mờ, Neon Băng, Neon San hô, Neon Ngọc, Neon Hoàng hôn*) với 3 phong cách (*Đơn sắc / Đa sắc / Neon Dịu*).
- **10 biểu tượng hãng xe vector/canvas:** *Honda, Toyota, Hyundai, Kia, Mazda, Ford, VinFast, Mitsubishi, Mercedes* và *khiên Datshino* trong đồng hồ trung tâm.
- **Tự động Sáng / Tối:** Tự chuyển theo khung giờ (`18:00–06:00`), độ sáng màn hình hoặc tín hiệu đèn xe (ILL qua MCU).

### Đổi tên Bluetooth trực tiếp & mặc định `DATSHINO` (`Bluetooth v1.1.1`)
- Tự động đặt tên thiết bị Bluetooth mặc định thành **`DATSHINO`** an toàn ở runtime khi adapter vào `STATE_ON`.
- Đổi tên Bluetooth trực tiếp ngay trong app (có nút khôi phục nhanh `Mặc định: DATSHINO`) mà không cần mở Bluetooth gốc.
- Tích hợp nút **Hiện cho điện thoại** (Discoverable) và **Làm mới BT (giữ nguyên ghép đôi)**.

### Đồng bộ trực tiếp với hệ thống (`Settings v1.2.1` / `Music v1.2.0` / `File Explorer v1.2.1`)
- **Quét & kết nối Wi-Fi trực tiếp trong `Bisonic Settings`:** Hiển thị danh sách Wi-Fi xung quanh, nhập mật khẩu (có hiện mật khẩu), kết nối/quên mạng ngay trong app.
- **Điều khiển phần cứng đồng bộ sâu:** Thanh trượt **Âm lượng tổng MCU STM32 (0–30)** (`TWUtil 0x0203`), công tắc **GPS (`LOCATION_MODE`)**, **Độ sáng tự động**, **Định dạng 24 giờ**, **đổi tên Bluetooth** đồng bộ giữa *Settings ↔ Bluetooth ↔ Launcher*.
- **Tự động kích hoạt đọc tên bài hát:** Launcher tự bật quyền `NotificationListenerService` qua `WRITE_SECURE_SETTINGS` khi chạy ở `/system/priv-app/`.
- **Format SDCard / USB 2 chế độ** trong *File Explorer* kèm tự động quét lại `MediaStore` (`MediaScannerConnection`) để *Bisonic Music* cập nhật thư viện tức thì.

---

## 2. Các mục đã fix

| Vấn đề | Nguyên nhân | Cách khắc phục trong R5.1 |
|---|---|---|
| **Popup Tất cả ứng dụng lệch tông, viền neon gắt** | Dùng style dialog & viền cũ `#00F5FF` từ R4 | Thiết kế lại hoàn toàn 2 cột Double-Bezel Bento đồng bộ màu theme, icon well kính mờ |
| **Thiếu nhận diện nhà phát triển `DATSHINO`** | Bản R5 ẩn toàn bộ chữ thương hiệu | Ghép lockup `[Logo Crest] + DATSHINO` tinh tế trên Launcher & companion apps |
| **Tắt máy qua đêm mất tự kết nối Bluetooth** | `ATBluetoothService` không đặt `PRIORITY_AUTO_CONNECT` | `BtReconnectGuard` đặt `PRIORITY_AUTO_CONNECT=1000`, tự kết nối nhẹ khi `BOOT_COMPLETED` / `DO_WAKEUP` / `SCREEN_ON` |
| **Mở BT tự thoát sau Factory Reset** *(lỗi v2 cũ)* | Sửa tệp Marlin `.ini` | Giữ nguyên 100% file Marlin/BT gốc & `net.bt.name=Android` |
| **Nhạc BT bị chuyển sang cuộc gọi HFP** *(lỗi v2.3.0 cũ)* | Gọi `RECORD_AUDIO`/`Visualizer`/proxy HFP | Gỡ sạch hoàn toàn (`dexdump`: 0 lời gọi cấm), dùng AVRCP gốc `TWUtil 0x9E08`/`0x9E11` |
| **GPS chậm & Wi-Fi kén kênh tại Việt Nam** | Máy chủ A-GPS TQ & thiếu kênh 13 VN | `supl.google.com:7275`, `vn.pool.ntp.org`, `GPS+BeiDou`, mở 13 kênh Wi-Fi VN (`pmf=0`, `bgscan`) |

---

## 3. Các phần đã mod

### 3.1. Bộ 5 ứng dụng buồng lái (`R8` + ký `CN=Datshino` RSA-4096 V1+V2+V3)

| Ứng dụng | Phiên bản | Kích thước | Vị trí `/system` |
|---|---|---:|---|
| **Bisonic Car Launcher** | `4.1.0-Datshino` (`code 13`) | `118,331` B | `/system/priv-app/BisonicCarLauncher/` |
| **Bisonic Bluetooth** | `1.1.1-Datshino` (`code 3`) | `63,565` B | `/system/priv-app/BisonicBluetooth/` |
| **Bisonic Settings** | `1.2.1-Datshino` (`code 4`) | `59,044` B | `/system/priv-app/BisonicSettings/` |
| **Bisonic Music** | `1.2.0-Datshino` (`code 3`) | `54,927` B | `/system/app/BisonicMusic/` |
| **Bisonic File Explorer** | `1.2.1-Datshino` (`code 4`) | `67,954` B | `/system/app/BisonicFileExplorer/` |

### 3.2. Cấu hình hệ thống đã tinh chỉnh
- `/system/etc/supl.xml` (`supl.google.com:7275`, `MCC 452`, `MNC 4`, VN coords, `HORIZON-ACCURACY=15`).
- `/system/etc/gps.conf` (`vn.pool.ntp.org`, Google SUPL, XTRA).
- `/system/etc/config.xml` (`CP-MODE=101` GPS+BeiDou, `SPREADORBIT=TRUE`, `CMCC-ENABLE=FALSE`, `SLEEP-ENABLE=FALSE`).
- `/system/etc/wifi/wpa_supplicant.conf` (`country=VN`, `pmf=0`, `bss_expiration_age=30`, `bgscan="simple:30:-65:300"`).
- `/system/build.prop` (Wi-Fi 13 kênh VN, DNS `1.1.1.1`/`8.8.8.8`, `ro.HOME_APP_ADJ=1`, `dex2oat-filter=speed`, tắt telemetry ngầm, `vi-VN`, `Asia/Ho_Chi_Minh`, giữ nguyên `net.bt.name=Android`).
- Gỡ 3 hình nền động nặng (`Galaxy4`, `LiveWallpapers`, `NoiseField`).

### 3.3. Thành phần gốc giữ nguyên 100%
- `boot.img`, `/etc/connectivity_configure.ini`, `/etc/marlinba/connectivity_configure.ini`, `/etc/connectivity_calibration.ini`, `/etc/bluetooth/*`, `net.bt.name=Android`, `com.tw.bt_305c`, `Bluetooth.apk`, `Settings.apk`, `DoFunCarSetting.apk`, `com.tw.music_a41e`, `com.tw.eq`, Google Play.

---

## 4. Cách cài đặt

1. Dùng USB **`8 GB – 32 GB`**, format chuẩn **`FAT32`**.
2. Chép đúng **3 tệp** trong thư mục `USB/` vào **thư mục gốc** của USB (không đổi tên):

| Tệp trong `USB/` | Kích thước | `SHA-256` |
|---|---:|---|
| `71cc15dc-3eed-11e8-ab81-df8b0cfc9c58` | `11,894,816` B | `cac56cc36c6db15ce0cbf612033871ea80a442514954037a03c2f33e377627f0` |
| `72bcb672-3eed-11e8-9400-2be03dc87d31.0` | `419,430,400` B | `95aee7b03c8a668dec4d227506347c419d5a1f624caed31f83266a2c5ebd3340` |
| `72bcb672-3eed-11e8-9400-2be03dc87d31.1` | `419,008,516` B | `27268d9a3c66dc3a508438cf7ecce2370587227542f398547a67c28f0027a295` |

*(Ảnh gốc sau vá `system.img`: `838,438,912` B — `SHA-256`: `f2916dfc9856de805b10af6c5f62e8a75b5bce43d800b1f0f9ae7f65d5927bbd`)*

3. **Nổ máy xe**, cắm USB → **Cài đặt xe → Cập nhật hệ thống (`System Update`)** *(không chọn Cập nhật MCU)*.
4. Chờ **5 – 10 phút** đến khi tự khởi động lại (**không tắt máy khi đang nạp**). Lần đầu vào màn hình chính mất ~2–3 phút (`ART dex2oat`).
5. Rút USB, đợi 5–10 giây để Bluetooth tự đặt tên **`DATSHINO`**, kiểm tra kết nối điện thoại & nhạc A2DP.

---

## 5. Kết quả kiểm chứng `R5.1`
- **`e2fsck -fn`:** Đạt 5/5 bước, **0 lỗi** (mã thoát `0`), dung lượng trống `/system`: **`19.99 MB`**.
- **Nhãn `SELinux`:** **15/15** mục đúng `u:object_r:system_file:s0` (`26` byte), `root:root`, `0755`/`0644`.
- **Trích xuất ngược `SHA-256`:** **10/10** tệp chèn/sửa khớp từng byte; **3/3** tệp Marlin/Bluetooth gốc nguyên vẹn.
- **Checksum Topway:** Footer `5C-B1-49-7D`, tổng kiểm tra vòng `uint32 (mod 2³²)` = **`0` (`PASS`)**.
- **`dexdump`:** **0** lời gọi cấm (`RECORD_AUDIO`, `Visualizer`, `connectAudio`, `startVoiceRecognition`, `AudioManager.setMode`).

---

*Dự án lưu trữ cá nhân do **Datshino** phát triển & kiểm chứng trên Bisonic TS8 `V10.4.5_TW2-X`.*
