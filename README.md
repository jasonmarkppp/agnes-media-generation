# AGNES Media Generation Skill

通过 AGNES AI API 免费生成图片和视频。支持文生图、文生视频、图生视频、关键帧动画。

## 🎯 核心卖点

- **图片生成免费**：agnes-image-2.0-flash（$0/张）
- **视频生成免费**：agnes-video-v2.0（$0/秒）
- **大模型免费**：agnes-2.0-flash 文本生成
- **任何智能体都能用**：WorkBuddy、Claude Code、Cursor、其他 Agent 框架

## 📦 快速安装

### 一键安装

**Windows:**
```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

**Mac / Linux:**
```bash
bash install.sh
```

### GitHub 克隆（开发者）

```bash
git clone https://github.com/jasonmarkppp/agnes-media-generation.git \
  ~/.workbuddy/skills/agnes-media-generation

cd ~/.workbuddy/skills/agnes-media-generation

# Windows
powershell -ExecutionPolicy Bypass -File install.ps1
# Mac / Linux
bash install.sh
```

安装脚本会自动：安装依赖 → 生成 `scripts/.env` 配置模板 → 提示你填入 API Key。

## 🔑 配置 API Key

脚本按以下顺序查找你的 API Key：

1. **环境变量** `AGNES_API_KEY`
2. **本地文件** `scripts/.env`（推荐）

首次使用前，复制模板并填入你自己的 Key：

```bash
# Windows
copy scripts\.env.example scripts\.env
# Mac / Linux
cp scripts/.env.example scripts/.env
```

编辑 `scripts/.env`：
```
AGNES_API_KEY=sk-你的key
```

> **API Key 获取地址**：https://www.agnes-ai.com （登录后进入 API Key 管理页面）
> `.env` 已被 `.gitignore` 排除，不会被提交到 Git，安全。

## 🚀 使用方式

### 命令行使用

```bash
# 生成图片
python scripts/agnes_media.py image "prompt描述" --size 1024x1024

# 生成视频
python scripts/agnes_media.py video "prompt描述" --width 1152 --height 768
```

### 在 WorkBuddy 中使用

直接对话即可：
- "生成一张赛博朋克城市的图片"
- "生成一个猫咪在沙滩散步的视频"
- "文生图：一只可爱的猫咪"
- "文生视频：日落时分的海边"

### 在其他智能体中使用

将整个 skill 目录复制到任意支持自定义工具的 AI 智能体（如 Claude Code、Cursor）即可。

## 📝 支持的模型

| 类型 | 模型 ID | 说明 | 价格 |
|------|---------|------|------|
| 图片生成 | `agnes-image-2.0-flash` | 文生图，快速高质量 | **免费** |
| 视频生成 | `agnes-video-v2.0` | 文生视频，免费！ | **免费** |
| 文本生成 | `agnes-2.0-flash` | 大语言模型 | **免费** |

## 🔧 API 端点

- **图片生成**: `POST https://apihub.agnes-ai.com/v1/images/generations`
- **视频创建**: `POST https://apihub.agnes-ai.com/v1/videos`
- **状态查询**: `GET https://apihub.agnes-ai.com/agnesapi?video_id=<VIDEO_ID>`

## ⚠️ 注意事项

1. **API Key 安全**: 不硬编码在代码里，通过 `.env` 或环境变量注入
2. **代理设置**: 脚本内已处理代理绕过，直接调用 API
3. **队列限制**: 视频生成有队列限制，高峰期可能需要等待
4. **视频等待**: 视频生成需要数十秒，脚本会自动轮询等待
5. **免费额度**: 图片和视频生成目前都免费，但可能随时调整

## 📚 文档

- [SKILL.md](./SKILL.md) - 技能说明文档
- [Script 代码](./scripts/agnes_media.py) - Python 脚本
- [安装说明](./Skill安装说明.md) - 详细安装教程

## 📄 License

MIT License

## 🙏 致谢

- AGNES AI 提供免费的图片、视频和大模型 API
- WorkBuddy 提供技能集成平台

---

*Last Updated: 2026-08-23*
