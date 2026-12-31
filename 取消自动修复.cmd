@echo off
chcp 936 >nul 2>nul
title 最终棱镜 - 取消自动修复
set "LNK=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\棱镜光标自动修复.lnk"
set "AF=%LOCALAPPDATA%\PrismCursors\_prism_apply.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-CimInstance Win32_Process | Where-Object { $_.Name -eq 'powershell.exe' -and $_.ProcessId -ne $PID -and $_.CommandLine -like '*_prism_apply.ps1*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }"
if exist "%LNK%" del /f /q "%LNK%" >nul 2>nul
if exist "%AF%" del /f /q "%AF%" >nul 2>nul
echo.
echo   已停止后台守护并取消开机自动修复，当前光标设置不受影响。
echo.
pause
