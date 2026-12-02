<#
.SYNOPSIS
    Installs StartAllBack 100-Day Trial Reset scripts and registers a silent logon task.

.DESCRIPTION
    Downloads the required reset scripts into %LOCALAPPDATA%\StartAllBack-Reset,
    registers the 'StartAllBack_AutoReset' Windows Scheduled Task to run silently
    on user logon (via wscript.exe, zero console window), and runs an initial
    registry cleanup.
#>

[CmdletBinding()]
param(
    [string]$InstallDir = (Join-Path $env:LOCALAPPDATA "StartAllBack-Reset"),
    [string]$TaskName = "StartAllBack_AutoReset",
    [switch]$SkipInitialRun,
    [switch]$RestartExplorer
)

$ErrorActionPreference = "Stop"
$RepoRawBase = "https://raw.githubusercontent.com/lowji194/StartAllBack-Reset/main"
$Files = @(
    "Reset_StartAllBack.ps1",
    "Silent_Reset_StartAllBack.vbs",
    "Reset_StartAllBack_100Days.cmd"
)

Write-Host "==> Installing StartAllBack-Reset to: $InstallDir" -ForegroundColor Cyan
if (-not (Test-Path -LiteralPath $InstallDir)) {
    New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
}

foreach ($file in $Files) {
    $dest = Join-Path $InstallDir $file
    $url = "$RepoRawBase/$file"
    Write-Host "    Downloading $file..." -ForegroundColor Gray
    Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
}

$vbsPath = Join-Path $InstallDir "Silent_Reset_StartAllBack.vbs"
$wscriptPath = Join-Path $env:SystemRoot "System32\wscript.exe"
$taskArgs = "//B //Nologo `"$vbsPath`""

Write-Host "==> Registering Scheduled Task '$TaskName' (AtLogOn, silent)..." -ForegroundColor Cyan
try {
    $action = New-ScheduledTaskAction -Execute $wscriptPath -Argument $taskArgs -WorkingDirectory $InstallDir
    $trigger = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable

    Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger $trigger -Settings $settings -User $env:USERNAME -Description "Silently resets StartAllBack trial tracking CLSID at user logon." -Force | Out-Null
    Write-Host "    Scheduled Task registered successfully." -ForegroundColor Green
} catch {
    Write-Warning "Failed to register Scheduled Task in current session: $($_.Exception.Message)"
    Write-Host "    Tip: Re-run PowerShell as Administrator if your system restricts logon task creation." -ForegroundColor Yellow
}

if (-not $SkipInitialRun) {
    Write-Host "==> Running initial registry cleanup..." -ForegroundColor Cyan
    & (Join-Path $InstallDir "Reset_StartAllBack.ps1")
}

if ($RestartExplorer) {
    Write-Host "==> Restarting explorer.exe..." -ForegroundColor Cyan
    taskkill /f /im StartAllBackCfg.exe 2>$null | Out-Null
    taskkill /f /im explorer.exe 2>$null | Out-Null
    Start-Sleep -Seconds 1
    Start-Process explorer.exe
}

Write-Host "`n[DONE] StartAllBack-Reset is installed." -ForegroundColor Green
Write-Host "       Location : $InstallDir"
Write-Host "       Manual   : $(Join-Path $InstallDir 'Reset_StartAllBack_100Days.cmd')"
