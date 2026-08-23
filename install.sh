#!/usr/bin/env bash
# AGNES Media Generation - Mac/Linux 一键安装脚本
# 用法：bash install.sh

set -e

echo "=== AGNES Media Generation 安装脚本 ==="

# 1. 检查 Python
if ! command -v python3 &>/dev/null; then
    echo "错误：未检测到 python3，请先安装 Python 3.10+"
    exit 1
fi

# 2. 安装依赖
echo "正在安装依赖 (requests)..."
python3 -m pip install -r requirements.txt

# 3. 检查/创建 .env 配置
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/scripts/.env"
ENV_EXAMPLE="$SCRIPT_DIR/scripts/.env.example"

if [ ! -f "$ENV_FILE" ]; then
    cp "$ENV_EXAMPLE" "$ENV_FILE"
    echo ""
    echo "已创建 scripts/.env 配置文件。"
    echo "请编辑该文件，填入你的 AGNES API Key："
    echo "  AGNES_API_KEY=sk-你的key"
    echo "获取地址：https://www.agnes-ai.com"
else
    echo "已检测到 scripts/.env，跳过配置。"
fi

echo ""
echo "安装完成！"
echo "使用方式："
echo "  python3 scripts/agnes_media.py image \"一张风景图\""
echo "  python3 scripts/agnes_media.py video \"一只猫在沙滩散步\""
