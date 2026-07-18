@echo off
color 30
echo ========================================
echo   WELCOME TO THE "START MY DAY"!
echo ========================================
echo They're about to open:
echo - TurboWarp
echo - Steam (if installed)
echo - YouTube
echo - Google Gemini
echo.
echo If Steam is not installed, that's okay!
echo Just close this error and continue.
timeout /t 40 >nul
echo Check internet...

timeout /t 6 >nul

curl -s --head http://www.google.com | find "200" >nul
if %errorlevel% neq 0 (
    echo MsgBox "There is no internet connection, check your internet connection and try again.", 16, "Connection error" > "%temp%\net_err.vbs"
    start "" "%temp%\net_err.vbs" & timeout /t 3 >nul & del "%temp%\net_err.vbs" & exit
)

echo Internet found!

timeout /t 1 >nul

title Starting a workplace

echo YouTube...
start "" https://www.youtube.com/

if %errorlevel% neq 0 (
    echo MsgBox "Something went wrong, try again later.", 16, "Critical download error" > "%temp%\error.vbs"
    start "" "%temp%\error.vbs"
    timeout /t 3 >nul
    del "%temp%\error.vbs"
    exit
)

timeout /t 1 >nul

echo TurboWarp...
start "" https://turbowarp.org/editor

if %errorlevel% neq 0 (
    echo MsgBox "Something went wrong, try again later.", 16, "Critical download error" > "%temp%\error.vbs"
    start "" "%temp%\error.vbs"
    timeout /t 3 >nul
    del "%temp%\error.vbs"
    exit
)

timeout /t 1 >nul

echo Steam...
start "" steam://open/main

if %errorlevel% neq 0 (
    echo MsgBox "Something went wrong, try again later.", 16, "Critical download error" > "%temp%\error.vbs"
    start "" "%temp%\error.vbs"
    timeout /t 3 >nul
    del "%temp%\error.vbs"
    exit
)

timeout /t 1 >nul

echo Gemini...
start "" https://gemini.google.com/app?hl=ru

if %errorlevel% neq 0 (
    echo MsgBox "Something went wrong, try again later.", 16, "Critical download error" > "%temp%\error.vbs"
    start "" "%temp%\error.vbs"
    timeout /t 3 >nul
    del "%temp%\error.vbs"
    exit
)

timeout /t 1 >nul

echo end...
(
    echo MsgBox "Everything is ready! Create in TurboWarp, relax on Steam, watch YouTube and chat with Gemini!", 64, "start my day"
) > "%temp%\notify.vbs"

start "" "%temp%\notify.vbs"

timeout /T 2 >%null%

exit