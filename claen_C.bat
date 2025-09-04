@echo off
echo ===============================
echo Очистка тимчасових файлів Windows
echo ===============================

:: Очистка тимчасових файлів користувача
echo Видаляємо %TEMP%
rd /s /q "%TEMP%"
md "%TEMP%"

:: Очистка системних тимчасових файлів
echo Видаляємо C:\Windows\Temp
rd /s /q "C:\Windows\Temp"
md "C:\Windows\Temp"

:: Очистка кешу Windows Update
echo Зупиняємо службу Windows Update
net stop wuauserv /y
echo Видаляємо C:\Windows\SoftwareDistribution\Download
rd /s /q "C:\Windows\SoftwareDistribution\Download"
md "C:\Windows\SoftwareDistribution\Download"
echo Запускаємо службу Windows Update
net start wuauserv

:: Очистка логів подій
echo Очищаємо журнали подій
for /F "tokens=*" %%G in ('wevtutil el') do wevtutil cl "%%G"

echo Очистка завершена!
pause
exit
