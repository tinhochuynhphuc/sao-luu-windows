# Sao lưu dữ liệu ra ổ cứng rời (Windows)

Script PowerShell sao lưu các thư mục quan trọng trên máy Windows ra ổ cứng rời.
**Chỉ chép thêm, không bao giờ xóa** gì trên ổ sao lưu: file lỡ xóa trên máy vẫn còn trong bản sao lưu.

## Vì sao dùng

- Không cần cài phần mềm: dùng `robocopy` có sẵn trong Windows.
- Lần chạy sau chỉ chép file mới hoặc file đã sửa, nên rất nhanh.
- Tự bỏ qua thư mục rác, cache, thư viện tải lại được (`node_modules`, `.venv`, `__pycache__`, `Temp`, `build`, `dist`, `models`...).
- Có file nhật ký sau mỗi lần chạy.

## Cách dùng

1. Tải file `sao-luu.ps1` về máy.
2. Cắm ổ cứng rời, xem ký tự ổ trong **This PC** (ví dụ `E`).
3. Mở PowerShell ở thư mục chứa script và chạy:

```powershell
powershell -ExecutionPolicy Bypass -File .\sao-luu.ps1 -O E
```

4. Chạy xong, **rút ổ ra và cất đi**. Bản sao lưu chỉ thật sự an toàn khi không cắm vào máy (tránh ransomware và xóa nhầm).

Dữ liệu được chép vào `E:\SaoLuu\<tên máy>\`, nhật ký ở `E:\SaoLuu\nhat-ky-<ngày giờ>.txt`.

## Thư mục mặc định

`Documents`, `Desktop`, `Pictures`, `Downloads` của người dùng hiện tại, cùng `D:\Ai` và `C:\Ai` nếu có. Thư mục không tồn tại sẽ được bỏ qua.

Muốn chọn thư mục khác:

```powershell
powershell -ExecutionPolicy Bypass -File .\sao-luu.ps1 -O E -ThuMuc "D:\KeToan","D:\HinhAnh"
```

## Sao lưu Gmail và Google Drive

Vào [takeout.google.com](https://takeout.google.com), chọn Gmail và Drive, tải file nén về thư mục Downloads. Lần chạy script tiếp theo sẽ chép luôn vào ổ rời.

## Lưu ý

- Script không mã hóa dữ liệu. Nếu ổ rời chứa dữ liệu nhạy cảm, nên bật BitLocker To Go cho ổ.
- Vì không xóa gì, ổ sao lưu sẽ đầy dần theo thời gian. Thỉnh thoảng anh/chị tự dọn bằng tay.
- Gặp lỗi? Mở mục **Issues** của repo này và gửi kèm file nhật ký.

## Giấy phép

MIT. Dùng tự do, kể cả cho mục đích thương mại.

---
Cần cài đặt sao lưu tự động, NAS, camera, mạng tại Quảng Ngãi: [huynhphuc.com](https://huynhphuc.com) · 0916 046 479
