@echo off
:: Map the path (including UNC/WSL) to a temporary drive letter
pushd "%~dp0"

:: Visual header for console only
echo ##################################################
echo #                                                #
echo #             G E T T R E E   V 1.0              #
echo #                                                #
echo ##################################################
echo Copyright (c) 2026 Martin Splichal. All rights reserved.
echo.
echo Generating folder structure for:
echo %CD%
echo.

:: Run the PS logic
powershell -NoProfile -ExecutionPolicy Bypass -File "GetTree_logic.ps1"

echo.
set /p "create_file=Do you want to create GetTree_output.txt? (y/n): "

if /I "%create_file%"=="Y" (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Clipboard | Out-File -FilePath 'GetTree_output.txt' -Encoding utf8"
    echo [OK] File GetTree_output.txt has been created.
)

:: Unmap the temporary drive
popd
echo.
echo Task completed. You can close this window.
pause