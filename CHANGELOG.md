# Changelog — Bisonic TS8 Custom Firmware (`V10.4.5_TW2-X`)

Tất cả các bản phát hành và cập nhật chính của dự án **Datshino** cho đầu màn hình ô tô **Bisonic TS8 / Topway TS8** đều được ghi nhận tại đây để lưu trữ trên GitHub.

---

## [R7] — 2026-12-31

### Tính năng mới (New Features)
- **Vòng tốc độ 4 màu Cảnh báo An toàn (`Launcher v5.2.0` — `AgamaGaugeView`):**
  - Chuyển màu cung tốc độ & vạch chia chủ động mượt mà theo 4 ngưỡng `km/h`:
    - **`0 – 24 km/h`:** **Trắng** (*Đang dừng / Tốc độ thấp*, có viền tương phản dịu ở chế độ Ban ngày).
    - **`25 – 60 km/h`:** **Xanh lá (Green)** (*An toàn / Nội đô êm ái*).
    - **`61 – 95 km/h`:** **Xanh dương (Blue)** (*Cao tốc / Đường trường ổn định*).
    - **`96 km/h – Max`:** **Đỏ (Red)** (*Cảnh báo nguy hiểm* kèm hiệu ứng nhịp sáng nhẹ).
  - Khắc phục hoàn toàn lỗi dòng chữ `GPS Sẵn sàng • MAX` chạm vào đầu cung vòng dưới; bổ sung nhãn trạng thái tốc độ đồng màu.
- **Mod & Nâng cấp Ứng dụng Video hoàn toàn mới (`Bisonic Video v1.0.0` — `/system/app/BisonicVideo/`):**
  - Phát phần cứng trực tiếp (`SurfaceView + MediaPlayer`), 3 chế độ tỷ lệ (**Vừa khung / Đầy màn / 16:9**), hỗ trợ quét kép Bộ nhớ trong + USB/SDCard (`MP4, MKV, AVI, MOV, 3GP, WEBM, M4V, TS, FLV`).
  - HUD tự ẩn sau 4 giây với nút bấm lớn `48–66 dp`, vuốt nửa trái chỉnh Độ sáng, vuốt nửa phải chỉnh Âm lượng, chạm đúp tua `-10s/+10s`, khóa chạm màn hình, tự nhớ vị trí xem dở cho từng video và liên kết trực tiếp từ `File Explorer`.

### Sửa lỗi & Tối ưu Toàn bộ 6 Ứng dụng
- **Fix toàn bộ liên kết trong `Bisonic Settings v1.4.0`:**
  - Chuyển nút **Cập nhật phần mềm (`System Update`)** mở đúng **`com.android.settings.CarActivity`** (`← Car settings` chứa *Steering wheel, Navi application, Speech settings, Sleep, Sleep mode, MCU update, System update*) thay vì `DoFunCarSetting`.
  - Tách riêng **Car settings gốc**, **Cài đặt xe DoFun**, **Ngôn ngữ hệ thống** (`ACTION_LOCALE_SETTINGS`) và **Bàn phím** (`ACTION_INPUT_METHOD_SETTINGS`); bổ sung lối tắt trực tiếp tới **Học phím vô lăng (`KeyPad2Activity`)**, **App dẫn đường (`NaviActivity`)**, **Logo khởi động (`LogoActivity`)**, **Cài đặt nhà máy (`FactorySettings`)**, **Hiệu chỉnh cảm ứng (`TouchActivity`)**, **Wi-Fi gốc** & **BT gốc**.
- **Tăng độ chính xác, hiệu quả & độ mượt toàn bộ 6 ứng dụng:**
  - **Launcher (`v5.2.0`):** Lọc nhiễu tốc độ GPS (`EMA + Accuracy Gate`), giải mã bản đồ `RGB_565` (giảm 50% RAM, kéo map mượt hơn), bỏ cấp phát `RectF` trong `onDraw()`, tạm dừng hoạt ảnh sóng nhạc khi ẩn nền.
  - **Music (`v1.3.0`) & File Explorer (`v1.3.0`):** Phóng to toàn bộ nút nhỏ lên `46–48 dp`, hạ `targetSdkVersion=22` đồng bộ cả 6 app để đọc/ghi USB & SDCard tức thì không bị chặn quyền trên Android 6.0; chạm video/nhạc trong `File Explorer` mở thẳng vào `Bisonic Video` / `Bisonic Music`.

### Kiểm chứng bản dựng `R7`
- `e2fsck -fn`: exit `0`, `0` lỗi (`19.63 MB` trống `/system`).
- `SELinux`: `17/17` thư mục & tệp đúng `u:object_r:system_file:s0` (`26` byte).
- `SHA-256` round-trip: `11/11` tệp chèn/sửa khớp từng byte; `3/3` tệp Marlin/BT gốc nguyên vẹn + `net.bt.name=Android`.
- `dexdump` (tất cả 6 APK): `0` lời gọi cấm (`RECORD_AUDIO`, `Visualizer`, `connectAudio`, `startVoiceRecognition`, `AudioManager.setMode`).
- Checksum Topway: footer `5C-D4-3B-6D`, tổng vòng `uint32 (mod 2³²)` = `0` (`PASS`).

---

## [R6.1] — 2026-12-30
- Tải sẵn trọn bộ **`2,372` ô bản đồ đường phố Việt Nam Offline (`29.68 MB`)** vào `DatshinoMaps/tiles/` + tính năng tự nhận USB và bấm 1 chạm **`Nhập Map USB`** trên màn hình chính.
- Phóng to toàn bộ nút bấm nhỏ trên Launcher (`v5.1.0`), Bản đồ Offline (`+8 dp` hit-slop), `Bisonic Settings v1.3.2` và `Bisonic Bluetooth v1.2.1` lên chuẩn cảm ứng ô tô `46 – 58 dp`. (Footer `63-A2-C5-E2`, tổng vòng `0`).

## [R6] — 2026-12-30
- **Tự động chuyển đổi Giao diện Sáng / Tối thực thụ theo thời gian** (`06:00–17:59` Daylight Pearl ↔ `18:00–05:59` hoặc bật đèn pha ILL Night Ambient-Neon).
- **Auto AI DSP (`SmartTrackAudioEngine`)** tự chỉnh Bass/EQ/3D & bù âm lượng theo từng bài hát (6 thể loại) và tốc độ GPS.
- **Thay mô hình ô tô bằng Bản đồ Việt Nam Offline phong cách Google Maps** (`VietnamOfflineMapView`) + nút `Google Maps`. (Footer `03-59-6A-2F`, tổng vòng `0`).

## [R5.2] — 2026-12-30
- Fix Bluetooth Mod (`v1.2.0`) tự mở hiển thị vô thời hạn `DATSHINO` & tự ghép đôi PIN `0000`/SSP không cần app gốc; Fix Settings Mod → Wi-Fi (`v1.3.0`) kết nối trực tiếp chuẩn AOSP 6.0; đồng bộ logo chữ ký `Datshino` (PNG trong suốt) trên toàn bộ ứng dụng. (Footer `98-9F-6F-C4`, tổng vòng `0`).

## [R5.1] — 2026-12-29
- Thiết kế lại popup **Tất cả ứng dụng** 2 cột Double-Bezel Bento Neon Dịu, khởi tạo `CHANGELOG.md`. (Footer `5C-B1-49-7D`, tổng vòng `0`).

## [R5] — 2026-12-29
- Thiết kế lại màn hình chính Launcher (`v4.0.0`) theo bố cục Asymmetrical Automotive Bento, Neon Dịu chống chói, 10 logo xe vector, đổi tên BT trực tiếp `DATSHINO`. (Footer `BA-FC-E2-31`, tổng vòng `0`).

## [R4] — 2026-12-29
- Giữ nguyên 100% Marlin/BT gốc; tối ưu GPS Google SUPL VN, Wi-Fi 13 kênh VN; thêm `Bisonic Bluetooth` và 2 chế độ Format SDCard/USB trong `File Explorer`.

## [R3] — 2026-12-28
- Dựng sạch từ ảnh gốc `V10.4.5`, khôi phục 100% cấu hình Marlin/BT/Wi-Fi/GPS nguyên bản.

## [v1 / v2] — 2026-12-26 – 2026-12-27
- Bản đầu tích hợp Launcher & File Explorer; xác định 2 nguyên tắc an toàn cốt lõi: không sửa `.ini` Marlin gốc và không dùng `RECORD_AUDIO`/`Visualizer`/`connectAudio`.
