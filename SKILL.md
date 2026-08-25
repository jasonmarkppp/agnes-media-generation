---
name: agnes-media-generation
description: >
  通过 AGNES AI API 生成图片和视频。
  支持文生图（agnes-image-2.1-flash，免费）和文生视频（agnes-video-v2.0，免费）。
  触发词：生成图片、生成视频、文生图、文生视频、agnes。
version: 1.2.0
author: custom
---

# AGNES 媒体生成技能

通过 AGNES AI 平台生成图片和视频内容。

---

## 🚀 快速开始（30 秒）

在 **WorkBuddy、Cursor、Claude Code、Codex** 等任意智能体中，直接说：

> "帮我安装这个 Skill：https://github.com/jasonmarkppp/agnes-media-generation"

智能体会自动完成安装，并询问你的 API Key，帮你配置好。

安装完成后，直接对话即可：
- "生成一张赛博朋克城市的图片"
- "生成一个猫咪在沙滩散步的视频"

---

## 📝 使用方式

### 在任意智能体中

**第一步：安装 Skill**
```
帮我安装这个 Skill：https://github.com/jasonmarkppp/agnes-media-generation
```

**第二步：提供 API Key**
智能体会询问你的 API Key，从 [agnes-ai.cn](https://www.agnes-ai.cn) 获取（免费）。

**第三步：开始使用**
直接对话即可，例如：
- "生成一张夕阳下的雪山图片"
- "生成一个猫咪在沙滩散步的视频"

---

## 🤖 支持的模型

| 类型 | 模型 ID | 说明 | 价格 |
|------|---------|------|------|
| 图片生成 | `agnes-image-2.1-flash` | 文生图，快速高质量 | **免费** |
| 视频生成 | `agnes-video-v2.0` | 文生视频，免费！ | **免费** |

---

## 🔌 API 端点

- **图片生成**: `POST https://apihub.agnes-ai.cn/v1/images/generations`
- **视频生成**: `POST https://apihub.agnes-ai.cn/v1/videos`
- **状态查询**: `GET https://apihub.agnes-ai.cn/agnesapi?video_id=<VIDEO_ID>`

> 国内用户请使用 `.cn` 域名，访问更稳定。

---

## 💻 命令行使用

如需直接在终端运行脚本：

```bash
# 生成图片
python scripts/agnes_media.py image "prompt描述"

# 生成视频
python scripts/agnes_media.py video "prompt描述"

# 自定义参数
python scripts/agnes_media.py image "古风荷花图" --size 1024x1536
python scripts/agnes_media.py video "赛博朋克城市夜景" --width 1920 --height 1080
```

**配置 API Key：**
```bash
# Windows PowerShell
$env:AGNES_API_KEY = "sk-你的key"

# Mac / Linux (bash/zsh)
export AGNES_API_KEY="sk-你的key"
```

---

## 📤 输出格式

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
  "task_id": "task_xxx"
}
```

**失败时:**
```json
{
  "error": "错误信息",
  "status_code": 401
}
```

---

## ⚠️ 注意事项

1. **API Key 获取**：从 [agnes-ai.cn](https://www.agnes-ai.cn) 免费获取
2. **代理绕过**：脚本已处理，自动绕过系统代理
3. **队列限制**：视频生成有队列限制，高峰期可能需要等待
4. **视频等待**：视频生成需要数十秒，脚本会自动轮询等待
5. **依赖**：需要 `requests` 库（`requirements.txt` 已包含）

---

## 🙋 常见问题

**Q：真的完全免费吗？**
A：对，图片和视频现在都是 $0，注册就能用。

**Q：我去哪里获取 API Key？**
A：[agnes-ai.cn](https://www.agnes-ai.cn) → 注册 → API Key 页面创建，完全免费。

**Q：报错了怎么办？**
A：90% 是 Key 问题，检查 Key 是否正确（以 `sk-` 开头）。

**Q：生成的图/视频能商用吗？**
A：个人学习可以使用，商业用途请参考 agnes-ai.cn 服务条款。

**Q：为什么视频有时候很慢？**
A：视频生成受队列影响，高峰期会排队等待。

---

## 📦 文件结构

```
agnes-media-generation/
├── SKILL.md              # 技能说明
├── README.md             # 使用文档
├── requirements.txt      # Python 依赖
├── scripts/
│   ├── agnes_media.py    # 主脚本
│   └── .env.example      # API Key 配置模板
└── demo/                 # 演示图片
```

---

## 📄 License

[MIT License](LICENSE) —— 随便用，随便改，随便分享，署名即可。

> 版权归 `jasonmarkppp`（2026），详见仓库里的 [`LICENSE`](LICENSE) 文件。

---

*如果这个工具帮到了你，点个 ⭐ 让更多人看到它。*
