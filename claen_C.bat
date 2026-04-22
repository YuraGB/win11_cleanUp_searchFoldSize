@echo off
echo ===============================
echo Безпечна очистка системи
echo ===============================

:: 1. Очистка TEMP користувача (тільки вміст, не папка)
echo.
echo [1/6] Очистка %TEMP%
del /s /f /q "%TEMP%\*" >nul 2>&1
for /d %%x in ("%TEMP%\*") do rd /s /q "%%x" >nul 2>&1

:: 2. Очистка Windows Temp (обережно, тільки вміст)
echo.
echo [2/6] Очистка C:\Windows\Temp
del /s /f /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1

:: 3. Очистка кешу Windows Update
echo.
echo [3/6] Очистка Windows Update кешу
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1

del /s /f /q "C:\Windows\SoftwareDistribution\Download\*" >nul 2>&1
for /d %%x in ("C:\Windows\SoftwareDistribution\Download\*") do rd /s /q "%%x" >nul 2>&1

net start wuauserv >nul 2>&1
net start bits >nul 2>&1

:: 4. Очистка кошика
echo.
echo [4/6] Очистка кошика
PowerShell -Command "Clear-RecycleBin -Force" >nul 2>&1

:: 5. Очистка кешу браузерів (Chrome/Edge)
echo.
echo [5/6] Очистка кешу браузерів

:: Chrome
if exist "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache" (
    del /s /f /q "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache\*" >nul 2>&1
)

:: Edge
if exist "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Cache" (
    del /s /f /q "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Cache\*" >nul 2>&1
)

:: 6. Очистка WinSxS (дуже важливо)
echo.
echo [6/6] Очистка системних компонентів (WinSxS)
DISM /Online /Cleanup-Image /StartComponentCleanup

echo.
echo ===============================
echo Очистка завершена!
echo ===============================
pause
exit