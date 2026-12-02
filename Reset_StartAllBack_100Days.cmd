@echo off
:: ==============================================================================
:: KỊCH BẢN RESET 100 NGÀY DÙNG THỬ STARTALLBACK
:: Tự động tìm và xóa khóa theo dõi CLSID rỗng trong Registry của StartAllBack
:: ==============================================================================
chcp 65001 >nul
title Reset 100 Ngày Dùng Thử StartAllBack
cls
echo ==============================================================================
echo              RESET 100 NGÀY DÙNG THỬ CHO STARTALLBACK
echo ==============================================================================
echo.
echo [1/3] Đang đóng tiến trình Explorer và bảng cài đặt...
taskkill /f /im StartAllBackCfg.exe >nul 2>&1
taskkill /f /im explorer.exe >nul 2>&1

echo [2/3] Đang tìm và xóa khóa tracking đếm ngày trong Registry...
powershell -NoProfile -Command "Get-ChildItem 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID' | Where-Object { $_.SubKeyCount -eq 0 -and $_.ValueCount -eq 0 } | Remove-Item -Recurse -Force"

echo [3/3] Đang khởi động lại Windows Explorer...
start explorer.exe

echo.
echo ==============================================================================
echo  [THÀNH CÔNG] Đã cấp lại chu kỳ 100 ngày dùng thử mới cho StartAllBack!
echo ==============================================================================
echo Cửa sổ sẽ tự đóng sau 3 giây...
timeout /t 3 >nul
exit
