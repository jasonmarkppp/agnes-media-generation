# AGNES Media Generation - Windows 一键安装脚本
# 双击或右键"使用 PowerShell 运行"，或执行：
#   powershell -ExecutionPolicy Bypass -File install.ps1

$ErrorActionPreference = "Stop"

Write-Host "=== AGNES Media Generation 安装脚本 ===" -ForegroundColor Cyan

# 1. 检查 Python
try {
    python --version | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "python 未安装" }
} catch {
    Write-Host "错误：未检测到 Python，请先安装 Python 3.10+" -ForegroundColor Red
    Write-Host "下载地址：https://www.python.org/downloads/" -ForegroundColor Yellow
    exit 1
}

# 2. 安装依赖
Write-Host "正在安装依赖 (requests)..." -ForegroundColor Cyan
python -m pip install -r requirements.txt

# 3. 检查/创建 .env 配置
$envFile = Join-Path $PSScriptRoot "scripts\.env"
$envExample = Join-Path $PSScriptRoot "scripts\.env.example"
if (-not (Test-Path $envFile)) {
    Copy-Item $envExample $envFile
    Write-Host "" -ForegroundColor Yellow
    Write-Host "已创建 scripts\.env 配置文件。" -ForegroundColor Yellow
    Write-Host "请编辑该文件，填入你的 AGNES API Key：" -ForegroundColor Yellow
    Write-Host "  AGNES_API_KEY=sk-你的key" -ForegroundColor White
    Write-Host "获取地址：https://www.agnes-ai.com" -ForegroundColor Cyan
} else {
    Write-Host "已检测到 scripts\.env，跳过配置。" -ForegroundColor Green
}

Write-Host ""
Write-Host "安装完成！" -ForegroundColor Green
Write-Host "使用方式：" -ForegroundColor Cyan
Write-Host "  python scripts\agnes_media.py image `"一张风景图`""
Write-Host "  python scripts\agnes_media.py video `"一只猫在沙滩散步`""
