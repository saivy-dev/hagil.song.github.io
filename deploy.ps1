# Vercel 배포 스크립트
# 사용법: PowerShell에서 .\deploy.ps1 실행
# (Node.js가 설치되어 있어야 합니다: https://nodejs.org/)

$ErrorActionPreference = "Stop"
$projectPath = $PSScriptRoot

Set-Location $projectPath

Write-Host "Node.js 확인 중..." -ForegroundColor Cyan
try {
    $nodeVersion = node -v
    Write-Host "  OK: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "  Node.js가 설치되어 있지 않거나 PATH에 없습니다." -ForegroundColor Red
    Write-Host "  https://nodejs.org/ 에서 LTS 버전을 설치한 뒤 다시 실행하세요." -ForegroundColor Yellow
    exit 1
}

Write-Host "`nVercel 배포 실행 중... (처음이면 로그인 창이 뜹니다)" -ForegroundColor Cyan
npx vercel --yes

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n배포가 완료되었습니다. 위에 표시된 URL로 접속하세요." -ForegroundColor Green
} else {
    Write-Host "`n배포 중 오류가 발생했습니다. 로그인 후 다시 시도해 보세요." -ForegroundColor Yellow
    Write-Host "  npx vercel" -ForegroundColor Gray
}
