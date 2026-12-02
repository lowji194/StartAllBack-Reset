# TÀI LIỆU & PROMPT RESET 100 NGÀY DÙNG THỬ STARTALLBACK

Tài liệu này lưu trữ prompt mẫu để gửi cho các trợ lý AI (Gemini, ChatGPT, Antigravity, Claude, Codex...) và kịch bản dòng lệnh chạy nhanh khi cần gia hạn lại 100 ngày dùng thử cho StartAllBack.

---

## 1. PROMPT MẪU ĐỂ GỬI CHO AI (Copy & Dán)

Khi StartAllBack báo hết hạn dùng thử hoặc bạn muốn đặt lại 100 ngày mới, chỉ cần sao chép đoạn prompt dưới đây và gửi cho AI:

> **"Hãy reset lại 100 ngày dùng thử cho phần mềm StartAllBack trên máy của tôi bằng cách tìm và xóa khóa tracking CLSID rỗng (SubKeyCount = 0) bên dưới `HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID`, sau đó khởi động lại tiến trình explorer.exe."**

---

## 2. TÁC VỤ TỰ ĐỘNG CHẠY NGẦM (ĐÃ CÀI ĐẶT SẴN TRÊN MÁY)
Hệ thống đã được thiết lập tác vụ tự động trong Task Scheduler:
* **Tên tác vụ:** `StartAllBack_AutoReset`
* **Thời điểm chạy:** Tự động chạy ngầm mỗi khi bạn đăng nhập Windows (`At logon`).
* **Cơ chế ẩn:** Chạy qua `wscript.exe` gọi file [`Silent_Reset_StartAllBack.vbs`](file:///E:/Onedrive/document/Silent_Reset_StartAllBack.vbs), đảm bảo **100% không hiện bất kỳ cửa sổ CMD hay PowerShell nào**.
* **Hiệu quả:** Bạn **không cần phải bấm lại bất kỳ thứ gì nữa**, máy tính sẽ tự động làm mới chu kỳ 100 ngày liên tục mãi mãi.

---

## 3. CHẠY THỦ CÔNG 1-CLICK (Khi cần)
Nếu cần reset thủ công ngay lập tức:
* Nhấp đúp vào: [`E:\Onedrive\document\Reset_StartAllBack_100Days.cmd`](file:///E:/Onedrive/document/Reset_StartAllBack_100Days.cmd)

---

## 4. LỆNH DÒNG MÃ (POWERSHELL ONE-LINER)
Nếu bạn tự mở PowerShell để chạy:

```powershell
taskkill /f /im explorer.exe 2>$null; Get-ChildItem "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID" | Where-Object { $_.SubKeyCount -eq 0 -and $_.ValueCount -eq 0 } | Remove-Item -Recurse -Force; Start-Process explorer.exe
```

---

## 4. GIẢI THÍCH KỸ THUẬT (Tại sao cách này hoạt động?)
1. **Cơ chế theo dõi của StartAllBack:**
   * StartAllBack giấu một khóa GUID ngẫu nhiên viết thường (ví dụ: `{be59a1a8-0000-3821-0000-00900000000}`) tại `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID`.
   * Khóa này là **khóa rỗng duy nhất** (`SubKeyCount = 0`), dùng để ghi nhận thời điểm cài đặt ban đầu.
2. **Khi khóa này bị xóa:**
   * Khi `explorer.exe` khởi động lại, StartAllBack kiểm tra không thấy dấu vết cài đặt cũ nên hiểu nhầm máy tính này vừa mới cài đặt lần đầu tiên.
   * Ngay lập tức, phần mềm sẽ sinh ra một khóa mới và **cấp lại trọn vẹn chu kỳ 100 ngày dùng thử mới tinh**.
3. **Tại sao không dùng RunAsDate:**
   * RunAsDate chỉ lùi ngày khi mở file `.exe` đơn lẻ, trong khi StartAllBack chạy ngầm trực tiếp qua DLL trong `explorer.exe` và đọc mốc ngày lưu cứng trong Registry. Do đó RunAsDate hoàn toàn không có tác dụng với StartAllBack.
