---
name: agnes-media-generation
description: >
  通过 AGNES AI API 生成图片和视频。
  支持文生图（agnes-image-2.1-flash，免费）和文生视频（agnes-video-v2.0，免费）。
  触发词：生成图片、生成视频、文生图、文生视频、agnes。
version: 1.1.0
author: custom
---

# AGNES 媒体生成技能

通过 AGNES AI 平台生成图片和视频内容。

---

## ⚡ 快速开始（5 分钟）

### 第 1 步：注册并获取 API Key

1. 打开 [agnes-ai.cn](https://www.agnes-ai.cn)
2. 注册账号（支持手机号，**完全免费**）
3. 进入「API Key」页面，创建一个新的 Key
4. 复制 Key（格式 `sk-xxx`），保存到安全的地方

---

### 第 2 步：安装 Skill

**在 WorkBuddy 中：**
```bash
git clone https://github.com/jasonmarkppp/agnes-media-generation.git \
  ~/.workbuddy/skills/agnes-media-generation
```

**在 Cursor / Claude Code / Codex 中：**
直接在对话里说：
> "帮我安装这个 Skill：https://github.com/jasonmarkppp/agnes-media-generation"

---

### 第 3 步：配置 API Key

Skill 会读取以下位置的 API Key（优先级从高到低）：

1. **环境变量** `AGNES_API_KEY`
2. **本地文件** `scripts/.env`

#### 方式 A：环境变量（推荐，跨工具通用）

```bash
# Windows PowerShell
$env:AGNES_API_KEY = "sk-你的key"

# Mac / Linux (bash/zsh)
export AGNES_API_KEY="sk-你的key"
```

或者在系统环境变量中永久设置（Windows）：
```
系统属性 → 环境变量 → 新建 → AGNES_API_KEY=sk-你的key
```

#### 方式 B：本地文件（仅 CLI 用户）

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

> ⚠️ `.env` 文件已被 `.gitignore` 排除，不会提交到 Git，请放心使用。

---

### 第 4 步：测试

安装完成后，直接在对话中说：
- "生成一张赛博朋克城市的图片"
- "生成一个猫咪在沙滩散步的视频"

---

## 📋 详细配置指南

### 在 WorkBuddy 中配置

1. 克隆仓库：
   ```bash
   git clone https://github.com/jasonmarkppp/agnes-media-generation.git \
     ~/.workbuddy/skills/agnes-media-generation
   ```

2. 设置环境变量：
   ```bash
   export AGNES_API_KEY="sk-你的key"
   ```

3. 重启 WorkBuddy，直接对话即可。

### 在 Cursor / Claude Code / Codex 中配置

这些智能体不支持配置文件加载，必须使用环境变量：

**临时设置（当前终端会话）：**
```bash
# Windows PowerShell
$env:AGNES_API_KEY = "sk-你的key"

# Mac / Linux
export AGNES_API_KEY="sk-你的key"
```

**永久设置（Windows）：**
1. 右键「此电脑」→ 属性 → 高级系统设置
2. 环境变量 → 系统变量 → 新建
3. 变量名：`AGNES_API_KEY`
4. 变量值：`sk-你的key`
5. 重启智能体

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

```bash
# 生成图片
python scripts/agnes_media.py image "prompt描述"

# 生成视频
python scripts/agnes_media.py video "prompt描述"

# 自定义参数
python scripts/agnes_media.py image "古风荷花图" --size 1024x1536 --n 2
python scripts/agnes_media.py video "赛博朋克城市夜景" --width 1920 --height 1080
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

1. **API Key 配置**：必须在使用前设置好，否则调用会失败
2. **代理绕过**：脚本已处理代理绕过，自动使用直连
3. **队列限制**：视频生成有队列限制，高峰期可能需要等待
4. **视频等待**：视频生成需要数十秒，脚本会自动轮询等待（默认最多 180 秒）
5. **依赖**：需要 `requests` 库（`requirements.txt` 已包含）
6. **免费政策**：图片和视频生成目前都免费，但可能随时调整

---

## 🙋 常见问题

**Q：我在 WorkBuddy 里需要配 Key 吗？**
A：需要先设置环境变量 `AGNES_API_KEY`，否则 Skill 无法调用 API。

**Q：Codex 提示找不到 API Key 怎么办？**
A：在 Codex 所在的终端设置环境变量：
```bash
$env:AGNES_API_KEY = "sk-你的key"  # Windows PowerShell
export AGNES_API_KEY="sk-你的key"  # Mac/Linux
```

**Q：我去哪里注册 API Key？**
A：[agnes-ai.cn](https://www.agnes-ai.cn) → 注册 → API Key 页面创建，完全免费。

**Q：报错了怎么办？**
A：90% 是 Key 问题，检查：
- Key 是否正确复制（以 `sk-` 开头）
- Key 前后是否有空格
- 环境变量是否已设置（`echo $AGNES_API_KEY` 验证）

**Q：生成的图/视频能商用吗？**
A：个人学习可以使用，商业用途请参考 [agnes-ai.cn](https://www.agnes-ai.cn) 服务条款。

**Q：为什么图片质量还不错，视频有点抽风？**
A：视频生成受队列影响较大，高峰期会慢，但免费就用这个心态 😄

---

## 📦 文件结构

```
agnes-media-generation/
├── SKILL.md              # 技能说明（WorkBuddy 读取）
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
