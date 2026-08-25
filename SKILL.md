---
name: agnes-media-generation
description: >
  通过 AGNES AI API 生成图片和视频。
  支持文生图（agnes-image-2.0-flash，免费）和文生视频（agnes-video-v2.0，免费）。
  触发词：生成图片、生成视频、文生图、文生视频、agnes。
version: 1.0.0
author: custom
---

# AGNES 媒体生成技能

通过 AGNES AI 平台生成图片和视频内容。

## 安装

### 一键安装

**Windows:**
```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

**Mac / Linux:**
```bash
bash install.sh
```

### 手动安装

```bash
pip install -r requirements.txt
```

## 配置 API Key

**WorkBuddy 用户**：无需配置，Key 已在环境中配置好，直接调用即可。

**命令行/其他智能体用户**：需要先注册获取 API Key：
1. 访问 [agnes-ai.cn](https://www.agnes-ai.cn) 注册账号
2. 进入「API Key」页面复制 Key

脚本会按以下顺序查找 API Key：
1. **环境变量** `AGNES_API_KEY`
2. **本地文件** `scripts/.env`

配置方法：
```bash
# Windows
copy scripts\.env.example scripts\.env
# Mac / Linux
cp scripts/.env.example scripts/.env
```

然后编辑 `scripts/.env`：
```
AGNES_API_KEY=sk-你的key
```

> 注意：`.env` 已被 `.gitignore` 排除，不会被提交到 Git。

## 支持的模型

| 类型 | 模型 ID | 说明 | 价格 |
|------|---------|------|------|
| 图片生成 | `agnes-image-2.0-flash` | 文生图，快速高质量 | **免费** |
| 视频生成 | `agnes-video-v2.0` | 文生视频，免费！ | **免费** |

## API 端点

- **图片生成**: `POST https://apihub.agnes-ai.cn/v1/images/generations`
- **视频生成**: `POST https://apihub.agnes-ai.cn/v1/videos`
- **状态查询**: `GET https://apihub.agnes-ai.cn/agnesapi?video_id=<VIDEO_ID>`

## 使用方式

### 图片生成

```bash
python scripts/agnes_media.py image "prompt描述" [选项]
```

**参数:**
- `prompt`: 图片描述（必填）
- `--model`, `-m`: 模型（默认 agnes-image-2.0-flash）
- `--size`, `-s`: 尺寸（默认 1024x1024，可选 1024x1536, 1536x1024）
- `--n`: 生成数量（默认 1）
- `--output-dir`, `-o`: 输出目录（默认当前目录）

**示例:**
```bash
# 生成风景图
python scripts/agnes_media.py image "A beautiful mountain landscape at sunset"

# 生成多图
python scripts/agnes_media.py image "Abstract art" --n 2 --size 1024x1536
```

### 视频生成

```bash
python scripts/agnes_media.py video "prompt描述" [选项]
```

**参数:**
- `prompt`: 视频描述（必填）
- `--model`, `-m`: 模型（默认 agnes-video-v2.0）
- `--width`, `-W`: 宽度（默认 1152）
- `--height`, `-H`: 高度（默认 768）
- `--frames`, `-f`: 帧数（默认 121，需满足 8n+1 规则，最大 441）
- `--fps`: 帧率（默认 24）
- `--max-wait`: 最大等待时间（秒，默认 180）
- `--output-dir`, `-o`: 输出目录（默认当前目录）

**示例:**
```bash
# 文生视频
python scripts/agnes_media.py video "A cat walking on the beach at sunset"

# 自定义尺寸
python scripts/agnes_media.py video "Scenic drone footage" --width 1920 --height 1080
```

## 输出格式

脚本输出 JSON 到 stdout：

**图片生成成功:**
```json
{
  "status": "success",
  "images": ["C:\\path\\to\\agnes_image_1.png"],
  "raw": {...}
}
```

**视频生成成功:**
```json
{
  "status": "success",
  "video_url": "https://...",
  "video_path": "C:\\path\\to\\agnes_video.mp4",
  "task_id": "task_xxx",
  "raw": {...}
}
```

**失败时:**
```json
{
  "error": "错误信息",
  "status_code": 400
}
```

生成结果会自动下载到 `--output-dir` 指定目录。

## 注意事项

1. **API Key**: 从环境变量 `AGNES_API_KEY` 或 `scripts/.env` 读取，不硬编码在代码里
2. **代理设置**: 脚本内已处理代理绕过，直接调用 API
3. **队列限制**: 视频生成有队列限制，高峰期可能需要等待
4. **视频等待**: 视频生成需要数十秒，脚本会自动轮询等待
5. **依赖**: 需要 `requests` 库（`requirements.txt` 已包含）
6. **API 额度**: 图片和视频生成目前都免费，但可能随时调整