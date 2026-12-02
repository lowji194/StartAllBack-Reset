Dim oShell, sCurDir
Set oShell = CreateObject("WScript.Shell")
sCurDir = CreateObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName)
oShell.Run "powershell.exe -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -File """ & sCurDir & "\Reset_StartAllBack.ps1""", 0, True
Set oShell = Nothing
