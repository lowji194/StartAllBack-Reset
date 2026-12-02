# Tự động tìm và xóa khóa tracking đếm ngày rỗng của StartAllBack
Get-ChildItem 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID' -ErrorAction SilentlyContinue |
    Where-Object { $_.SubKeyCount -eq 0 -and $_.ValueCount -eq 0 } |
    Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
