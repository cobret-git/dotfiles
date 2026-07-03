@echo off
:: Target file name: VS 2026 initial settings.bat
:: Description: Restores custom VS templates. Requires Admin rights.

:: ==========================================
:: Administrative Rights Check & Elevation
:: ==========================================
net session >nul 2>&1
if %errorLevel% == 0 (
    goto :init
) else (
    goto :elevate
)

:elevate
echo Requesting administrative privileges...
set "vbs=%temp%\vbs_elevate.vbs"
echo Set UAC = CreateObject("Shell.Application") > "%vbs%"
echo UAC.ShellExecute "cmd.exe", "/c %~s0", "", "runas", 1 >> "%vbs%"
"%vbs%"
exit /B

:init
if exist "%temp%\vbs_elevate.vbs" ( del "%temp%\vbs_elevate.vbs" )
cd /d "%~dp0"
cls

:: ==========================================
:: Main Execution
:: ==========================================
echo ============================================================
echo   Restoring Visual Studio 2026 Custom Item Templates
echo ============================================================
echo.

:: --- Copying Class.cs ---
echo Processing Class.cs...

if exist "Class.cs" (
    xcopy /Y "Class.cs" "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\IDE\ItemTemplates\AspNetCore\Code\1033\Class\"
    xcopy /Y "Class.cs" "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\IDE\ItemTemplates\CSharp\Code\1033\Class\"
    xcopy /Y "Class.cs" "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\IDE\Extensions\Microsoft\Dot Net\ItemTemplates\Code\1033\Class\"
) else (
    echo [ERROR] Class.cs not found in the current directory!
)

echo.
:: --- Copying Interface.cs ---
echo Processing Interface.cs...

if exist "Interface.cs" (
    xcopy /Y "Interface.cs" "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\IDE\Extensions\Microsoft\Dot Net\ItemTemplates\Code\1033\Interface\"
    xcopy /Y "Interface.cs" "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\IDE\ItemTemplates\AspNetCore\Code\1033\Interface\"
    xcopy /Y "Interface.cs" "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\IDE\ItemTemplates\CSharp\Code\1033\Interface\"
) else (
    echo [ERROR] Interface.cs not found in the current directory!
)

echo.
echo ============================================================
echo   Template restoration complete!
echo ============================================================
echo.
pause