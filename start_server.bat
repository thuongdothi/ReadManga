@echo off
title MangaStream Server
echo ========================================================
echo   MangaStream - He thong Doc Truyen Tranh ^& Manga Shop
echo   Do An Lap Trinh Web PHP ^& MySQL - Muc Tieu Diem A
echo ========================================================
echo.

echo [1/3] Kiem tra MySQL (Cong 3306)...
netstat -ano | findstr ":3306 " | findstr "LISTENING" >nul
if errorlevel 1 (
    echo     -> MySQL chua chay. Dang khoi dong XAMPP1 MySQL...
    start "" /B "C:\xampp1\mysql\bin\mysqld.exe" --defaults-file="C:\xampp1\mysql\bin\my.ini" --standalone
    timeout /t 3 /nobreak >nul
) else (
    echo     -> MySQL dang chay san sang!
)

echo.
echo [2/3] Dang mo trinh duyet den http://127.0.0.1:8000 ...
start "" http://127.0.0.1:8000

echo.
echo [3/3] Dang khoi dong Web Server tai http://127.0.0.1:8000 ...
echo Nhan Ctrl + C de dung server.
echo.
"C:\xampp1\php\php.exe" artisan serve --port=8000
pause
