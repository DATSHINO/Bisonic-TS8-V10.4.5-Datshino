# Changelog — Bisonic TS8 Custom Firmware (`V10.4.5_TW2-X`)

Tất cả các bản phát hành và cập nhật chính của dự án **Datshino** cho đầu màn hình ô tô **Bisonic TS8 / Topway TS8** đều được ghi nhận tại đây để lưu trữ trên GitHub.

---

## [R5.1] — 2026-12-29

### Thêm mới / Cải tiến giao diện
- **Nhận diện thương hiệu `[Logo Crest] DATSHINO`:**
  - Launcher (`v4.1.0-Datshino`, `code 13`): thêm lại tên nhà phát triển **`DATSHINO`** ghép cùng biểu tượng khiên vector trên đảo trạng thái phía trên giữa hai đường chỉ mảnh hòa sắc.
  - Đồng bộ huy hiệu `[Logo Crest] + DATSHINO` gọn đẹp ở thanh điều hướng trái trên **Bisonic Bluetooth (`v1.1.1`)**, **Bisonic Settings (`v1.2.1`)** và **Bisonic File Explorer (`v1.2.1`)**.
  - Vẫn giữ nguyên toàn bộ **10 biểu tượng hãng xe vector/canvas** bên trong đồng hồ trung tâm (`AgamaGaugeView`).
- **Thiết kế lại hoàn toàn popup Tất cả ứng dụng (`AppDrawerDialog`):**
  - Đồng bộ kiến trúc **Double-Bezel Bento Neon Dịu** với màn hình chính (bỏ viền neon gắt và vòng icon cũ).
  - Chia 2 cột trực quan: **thanh lọc danh mục dọc bên trái (`180dp`)** với icon vector (*Tất cả / Xe & Bản đồ / Nhạc & Video / Hệ thống*), bộ đếm ứng dụng, lockup `DATSHINO` và nút *Đóng*; **khung lưới 5 cột thoáng rộng bên phải** với thẻ squircle dịu mắt và khung lót icon kính mờ (`bg_icon_well`).
  - Bổ sung thanh tìm kiếm nổi có **nút xóa nhanh (`×`)**.
  - Màu viền và tab danh mục tự động đổi theo bảng màu người dùng chọn.
  - Cập nhật nhãn menu nhấn giữ thành **`Ghim vào ô Nhanh 1 / 2 / 3`** cho khớp bố cục mới.

### Cập nhật tài liệu
- Khởi tạo tệp **`CHANGELOG.md`** chuẩn GitHub và cập nhật **`README.md`** kèm đầy đủ mã kiểm tra `SHA-256` bản `R5.1` (từ bản này về sau mọi cập nhật đều ghi vào `CHANGELOG.md` và `README.md`).

### Kiểm chứng bản dựng `R5.1`
- `e2fsck -fn`: exit `0`, `0` lỗi (`19.99 MB` trống `/system`).
- `SELinux`: `15/15` thư mục & tệp đúng `u:object_r:system_file:s0` (`26` byte).
- `SHA-256` round-trip: `10/10` tệp chèn/sửa khớp từng byte; `3/3` tệp Marlin/BT gốc nguyên vẹn.
- `dexdump`: `0` lời gọi cấm (`RECORD_AUDIO`, `Visualizer`, `connectAudio`, `startVoiceRecognition`, `AudioManager.setMode`).
- Checksum Topway: footer `5C-B1-49-7D`, tổng vòng `uint32 (mod 2³²)` = `0` (`PASS`).

---

## [R5] — 2026-12-29

### Tính năng mới
- **Thiết kế lại hoàn toàn Launcher (`v4.0.0-Datshino`, `code 12`):** chuyển sang bố cục **Asymmetrical Automotive Bento** (`1024×600`) với khung **Double-Bezel**, thanh điều khiển dọc bên trái (`74dp`), đảo trạng thái nổi, Media Island và 3 ô ghim nhanh bên phải.
- **Hệ màu Neon Dịu chống chói:** thay toàn bộ tông neon gắt bằng 10 bảng màu hòa sắc nhẹ nhàng (mặc định *Neon Băng nhạt*).
- **100% biểu tượng vector/canvas thay logo chữ/emoji:** 10 biểu tượng hãng xe riêng (*Honda, Toyota, Hyundai, Kia, Mazda, Ford, VinFast, Mitsubishi, Mercedes, Datshino crest*), biển số xe 3D hình chevron kép, và toàn bộ icon điều hướng trên các app companion.
- **Đổi tên Bluetooth trực tiếp & mặc định `DATSHINO` (`Bisonic Bluetooth v1.1.0`):** tự áp dụng tên `DATSHINO` an toàn ở runtime khi `STATE_ON`, thêm nút **Đổi tên BT** (có khôi phục nhanh `DATSHINO`) và nút **Hiện cho điện thoại** (Discoverable).
- **Đồng bộ trực tiếp giữa 5 app mod & hệ thống:**
  - `Bisonic Settings v1.2.0`: quét & kết nối Wi-Fi trực tiếp (nhập mật khẩu / quên mạng), đổi tên BT đồng bộ, độ sáng tự động, định dạng 24h, thanh trượt **Âm lượng tổng MCU STM32 (0–30)**, công tắc **GPS (`LOCATION_MODE`)**, bật 1 chạm Notification Listener.
  - Launcher tự bật `NotificationListenerService` qua `WRITE_SECURE_SETTINGS` khi chạy ở `/system/priv-app/`.
  - `Bisonic Music v1.2.0` ↔ Launcher đồng bộ lệnh & trạng thái phát (`com.bisonic.music.CMD` / `STATE`).
  - `Bisonic File Explorer v1.2.0` tự gọi `MediaScannerConnection.scanFile()` + phát `com.bisonic.fileexplorer.MEDIA_CHANGED` sau khi sao chép/di chuyển/đổi tên/xóa.

### Kiểm chứng bản dựng `R5`
- Footer Topway `BA-FC-E2-31`, tổng vòng `0` (`PASS`), `e2fsck -fn` exit `0`, `15/15` SELinux, `10/10` SHA-256, `3/3` Marlin/BT gốc nguyên vẹn.

---

## [R4] — 2026-12-29
- Giữ nguyên 100% cấu hình Marlin/BT gốc từ `R3`; bổ sung lại tinh chỉnh **GPS Google SUPL VN**, **Wi-Fi 13 kênh VN** và tối ưu độ mượt SP9832A.
- Thêm **Bisonic Bluetooth (`v1.0.0`)** 3 tab, **Neon Glow**, mô hình xe **Sports Coupe 3D**, **AppDrawerDialog** lọc danh mục, **Bisonic Settings (`v1.1.0`)** trong `/system/priv-app/`, **Bisonic Music (`v1.1.0`)** và **2 chế độ Format SDCard/USB** trong **File Explorer (`v1.1.0`)**.

## [R3] — 2026-12-28
- Dựng sạch lại từ ảnh gốc `V10.4.5`, khôi phục 100% cấu hình Marlin/BT/Wi-Fi/GPS nguyên bản để cô lập lỗi tự thoát Bluetooth sau Factory Reset.

## [v1 / v2] — 2026-12-26 – 2026-12-27
- Bản đầu tích hợp Launcher (`v2.4.x`), File Explorer (`v1.0.0`), tối ưu GPS/Wi-Fi/mượt; phát hiện và ghi nhận 2 bài học quan trọng: không sửa `.ini` Marlin (tránh lỗi BT out sau Factory Reset) và không gọi `RECORD_AUDIO`/`Visualizer`/`connectAudio` (tránh lỗi nhạc BT chuyển sang cuộc gọi HFP).
