@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo Node.js 확인 중...
node -v >nul 2>&1
if errorlevel 1 (
    echo   Node.js가 설치되어 있지 않습니다.
    echo   https://nodejs.org/ 에서 LTS 버전을 설치한 뒤 다시 실행하세요.
    pause
    exit /b 1
)
echo   OK
echo.

echo Vercel 배포 실행 중...
call npx vercel --yes

echo.
pause
