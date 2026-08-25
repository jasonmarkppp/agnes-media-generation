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

在 **WorkBuddy、Cursor、Claude Code、Codex** 等任意智能体中，直接说：

> "帮我安装这个 Skill：https://github.com/jasonmarkppp/agnes-media-generation"

它会自动搞定。安装完成后直接对话即可：
- "生成一张赛博朋克城市的图片"
- "生成一个猫咪在沙滩散步的视频"
它会自动完成安装和配置。安装完成后，直接对话即可：
- "生成一张赛博朋克城市的图片"
- "生成一个猫咪在沙滩散步的视频"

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