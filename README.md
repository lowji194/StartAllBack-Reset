# StartAllBack Trial Reset

Lightweight, zero-popup Windows utility to reset the 100-day evaluation state of **StartAllBack** by removing its empty trial-tracking `CLSID` key from the user registry hive (`HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID`), with optional silent automation via Windows Task Scheduler.

---

## Features

- **100% Silent Background Execution** — Uses `wscript.exe` (`Silent_Reset_StartAllBack.vbs`) to invoke PowerShell hidden (`WindowStyle Hidden`), preventing any CMD or PowerShell window flash at logon.
- **One-Command Installer** — Deploy scripts and register the Task Scheduler job in seconds via PowerShell (`irm | iex`) or `curl`.
- **1-Click Manual Reset** — Includes `Reset_StartAllBack_100Days.cmd` for immediate reset and `explorer.exe` reload when needed.
- **Zero External Dependencies** — Uses native Windows components (`PowerShell`, `WScript`, `Task Scheduler`).

---

## Quick Install

### Option 1: PowerShell (Recommended)

Open **PowerShell** and run:

```powershell
irm https://raw.githubusercontent.com/lowji194/StartAllBack-Reset/main/install.ps1 | iex
```

### Option 2: Command Prompt (`curl`)

Open **Command Prompt (`cmd`)** and run:

```cmd
curl -fsSL https://raw.githubusercontent.com/lowji194/StartAllBack-Reset/main/install.ps1 -o "%TEMP%\sab-install.ps1" && powershell -NoProfile -ExecutionPolicy Bypass -File "%TEMP%\sab-install.ps1" && del "%TEMP%\sab-install.ps1"
```

### What `install.ps1` Does

1. Downloads `Reset_StartAllBack.ps1`, `Silent_Reset_StartAllBack.vbs`, and `Reset_StartAllBack_100Days.cmd` to `%LOCALAPPDATA%\StartAllBack-Reset`.
2. Registers a Windows Scheduled Task named `StartAllBack_AutoReset` triggered **At log on** for the current user (`wscript.exe //B //Nologo ...`).
3. Runs an initial registry cleanup pass.

> **Note:** If your Windows account restricts creating `AtLogOn` tasks without elevation, run PowerShell or Command Prompt **as Administrator**.

---

## Manual Usage

### 1-Click Reset
Double-click `Reset_StartAllBack_100Days.cmd` to:
1. Close `StartAllBackCfg.exe` and `explorer.exe`.
2. Remove the empty tracking `CLSID` key under `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID`.
3. Restart `explorer.exe`.

### PowerShell One-Liner (No Install)
```powershell
taskkill /f /im explorer.exe 2>$null; Get-ChildItem "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID" | Where-Object { $_.SubKeyCount -eq 0 -and $_.ValueCount -eq 0 } | Remove-Item -Recurse -Force; Start-Process explorer.exe
```

---

## How It Works

StartAllBack runs in-process inside `explorer.exe` (`StartAllBackLoaderX64.dll` / `StartAllBackX64.dll`) and tracks its 100-day evaluation timestamp using a randomly generated, empty `CLSID` subkey under:

```text
HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\CLSID
```

Unlike time-shifting utilities (such as RunAsDate), removing this empty `CLSID` subkey (`SubKeyCount = 0` and `ValueCount = 0`) causes StartAllBack to reinitialize a fresh 100-day evaluation period on the next `explorer.exe` startup.

---

## Repository Structure

| File | Purpose |
| :--- | :--- |
| `install.ps1` | Automated installer for scripts and the silent `StartAllBack_AutoReset` Scheduled Task |
| `Reset_StartAllBack.ps1` | Core PowerShell script that deletes the empty trial-tracking `CLSID` key |
| `Silent_Reset_StartAllBack.vbs` | Hidden VBScript wrapper for `wscript.exe` (no console window) |
| `Reset_StartAllBack_100Days.cmd` | Interactive 1-click batch script that also restarts `explorer.exe` |
| `PROMPT_RESET_STARTALLBACK.md` | Vietnamese reference notes and AI prompt |

---

## Uninstall

Run the following in **PowerShell** to remove the Scheduled Task and installed files:

```powershell
Unregister-ScheduledTask -TaskName "StartAllBack_AutoReset" -Confirm:$false -ErrorAction SilentlyContinue
Remove-Item -Path "$env:LOCALAPPDATA\StartAllBack-Reset" -Recurse -Force -ErrorAction SilentlyContinue
```

---

## Disclaimer

This repository is provided for educational and personal configuration management purposes. If you use StartAllBack regularly, consider supporting the developer by purchasing an official license.
