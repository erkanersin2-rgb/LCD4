@echo off
chcp 65001 >nul
set "PANO_DIR=%~dp0"
set "PANO_FILE=%~dp0okul_dijital_pano.html"
if not exist "%PANO_FILE%" set "PANO_FILE=%~dp0okul_dijital_pano_sistemi.html"
schtasks /Create /TN "OkulDijitalPanoBaslat" /TR "cmd /c start "" "%PANO_FILE%"" /SC ONLOGON /F
if %errorlevel% equ 0 (
    echo Okul Dijital Panosu oturum acilisinda calismak uzere Gorev Zamanlayicisina eklendi!
) else (
    echo Gorev Zamanlayicisina eklemek icin bu dosyayi Yonetici olarak calistirin.
)
pause