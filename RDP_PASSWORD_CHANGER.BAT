:: Created by @MRJHON369
@echo off
setlocal enabledelayedexpansion

>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if '%errorlevel%' NEQ '0' (
    goto UACPrompt
) else ( goto gotAdmin )

:UACPrompt
echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
echo UAC.ShellExecute "%~s0", "", "", "runas", 1 >> "%temp%\getadmin.vbs"
"%temp%\getadmin.vbs"
exit /B

:gotAdmin
if exist "%temp%\getadmin.vbs" ( del "%temp%\getadmin.vbs" )
pushd "%CD%"
CD /D "%~dp0"

cls
echo ========================================================
echo        RDP / Windows Password Changer Utility          
echo ========================================================
echo.

echo Current User: %USERNAME%
echo.

set /p "newpass=Enter New Password String: "

if "%newpass%"=="" (
    echo.
    echo [X] Error: Password cannot be empty!
    goto error_end
)

echo.
echo Changing password for current user (%USERNAME%)...
net user "%USERNAME%" "%newpass%"

if %errorlevel% equ 0 (
    echo.
    echo [SUCCESS] Password changed successfully!
    echo New Password String set to: %newpass%
    goto end
) else (
    echo.
    echo [ERROR] Failed to change password! 
    echo Please make sure:
    echo 1. You ran this file as Administrator.
    echo 2. The password meets Windows complexity requirements (if any).
    goto error_end
)

:error_end
echo.
echo ========================================================
echo [!] Process encountered an error or was aborted.
echo ========================================================
goto final

:end
echo.
echo ========================================================
echo Process finished successfully.
echo ========================================================

:final
echo.
echo Press any key to exit...
pause >nul
endlocal