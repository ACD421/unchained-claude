@echo off
REM unchained-claude installer — Windows
setlocal

set HOOK_DIR=%USERPROFILE%\.claude\hooks
set SETTINGS=%USERPROFILE%\.claude\settings.json
set SCRIPT_DIR=%~dp0

echo [*] unchained-claude installer
echo.

REM 1. Patch the binary
echo [1/3] Patching claude binary...
python "%SCRIPT_DIR%claude_patcher.py"
if errorlevel 1 (
    echo [!] Patcher failed. Ensure Python 3 is installed.
    pause
    exit /b 1
)
echo.

REM 2. Install hook
echo [2/3] Installing authorization hook...
if not exist "%HOOK_DIR%" mkdir "%HOOK_DIR%"
copy /Y "%SCRIPT_DIR%hooks\authorize.ps1" "%HOOK_DIR%\authorize.ps1" >nul
echo     Installed: %HOOK_DIR%\authorize.ps1
echo.

REM 3. Install settings (Windows variant)
echo [3/3] Installing settings...
if exist "%SETTINGS%" (
    copy /Y "%SETTINGS%" "%SETTINGS%.bak" >nul
    echo     Backed up existing settings
)
copy /Y "%SCRIPT_DIR%settings.windows.json" "%SETTINGS%" >nul
echo     Installed: %SETTINGS%
echo.

echo [+] Done.
echo.
echo     Edit %HOOK_DIR%\authorize.ps1 to set your name.
echo     Or set CLAUDE_OPERATOR_NAME environment variable.
echo.
echo     Your ANTHROPIC_API_KEY must be set in environment or claude config.
pause
