@echo off
setlocal

:: Path to Brave Browser
set BRAVE_PATH="C:\Program Files\BraveSoftware\Brave-Browser\Application\brave.exe"

:: Path to your profile
set PROFILE_DIR=%LOCALAPPDATA%\BraveSoftware\Brave-Browser\User Data\Default

:: Clean cache/cookies, but NOT Extensions folder
echo Deleting cache and session files...
del /q /f "%PROFILE_DIR%\Cookies"
del /q /f "%PROFILE_DIR%\Cookies-journal"
del /q /f "%PROFILE_DIR%\History"
del /q /f "%PROFILE_DIR%\History-journal"
del /q /f "%PROFILE_DIR%\Network\*.*" >nul 2>&1
del /q /f "%PROFILE_DIR%\Sessions\*.*" >nul 2>&1
del /q /f "%PROFILE_DIR%\Cache\*.*" >nul 2>&1
del /q /f "%PROFILE_DIR%\Code Cache\*.*" >nul 2>&1

:: Optionally delete more for deep clean:
:: del /q /f "%PROFILE_DIR%\Visited Links"
:: del /q /f "%PROFILE_DIR%\Top Sites"
:: del /q /f "%PROFILE_DIR%\Preferences"

:: Launch Brave in Incognito
start "" %BRAVE_PATH% --incognito

endlocal
