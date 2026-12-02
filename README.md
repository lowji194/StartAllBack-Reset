# StartAllBack 100-Day Trial Reset

Bộ script hỗ trợ làm mới chu kỳ dùng thử 100 ngày cho **StartAllBack** trên Windows bằng cách xóa khóa CLSID rỗng theo dõi trạng thái dùng thử trong Registry (`HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID`).

## Thành phần

- `Reset_StartAllBack.ps1`: Script PowerShell tìm và xóa khóa CLSID rỗng (`SubKeyCount = 0` và `ValueCount = 0`).
- `Silent_Reset_StartAllBack.vbs`: Wrapper VBScript chạy ẩn hoàn toàn qua `wscript.exe` (không hiện cửa sổ console), phù hợp để gắn vào Windows Task Scheduler chạy khi đăng nhập.
- `Reset_StartAllBack_100Days.cmd`: Script 1-click chạy thủ công (tắt `StartAllBackCfg.exe` và `explorer.exe`, xóa khóa Registry rồi khởi động lại `explorer.exe`).
- `PROMPT_RESET_STARTALLBACK.md`: Tài liệu hướng dẫn và prompt mẫu.

## Cách sử dụng

### 1. Chạy thủ công (1-Click)
Nhấp đúp vào `Reset_StartAllBack_100Days.cmd`.

### 2. Chạy ngầm tự động khi đăng nhập Windows (Task Scheduler)
Tạo tác vụ trong **Task Scheduler** trỏ tới `wscript.exe` với tham số:

```text
//B //Nologo "<đường-dẫn-thư-mục>\Silent_Reset_StartAllBack.vbs"
```

- **Trigger:** At log on
- **Action:** `C:\Windows\System32\wscript.exe`
- **Arguments:** `//B //Nologo "<đường-dẫn-thư-mục>\Silent_Reset_StartAllBack.vbs"`
