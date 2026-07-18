@echo off
color 30
title CLEAN MY PC

echo ========================================
echo     WELCOME TO THE "CLEAN MY PC"!
echo ========================================
echo.
timeout /t 6 >nul
echo Deleting temporary files...
timeout /t 3 >nul
del /f /s /q "%TEMP%\*" 2>nul
timeout /t 3 >nul
del /f /s /q "C:\Windows\Temp\*" >nul 2>&1

echo Emptying the trash...
echo CreateObject("Shell.Application").Namespace(0).Self.InvokeVerb("empty") > "%temp%\empty.vbs"
cscript "%temp%\empty.vbs"
del "%temp%\empty.vbs"

echo Ready! Space has been freed!
pause