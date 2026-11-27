@echo off
cd /d "%~dp0"
if exist "okul_dijital_pano.html" (
    start "" "okul_dijital_pano.html"
) else (
    echo okul_dijital_pano.html dosyasi bu klasorde bulunamadi!
    pause
)