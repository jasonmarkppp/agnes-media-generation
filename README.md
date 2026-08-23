# AGNES Media Generation Skill

通过 AGNES AI API 免费生成图片和视频。支持文生图、文生视频、图生视频、关键帧动画。

## 🎯 核心卖点

- **图片生成免费**：agnes-image-2.0-flash（$0/张）
- **视频生成免费**：agnes-video-v2.0（$0/秒）
- **大模型免费**：agnes-2.0-flash 文本生成
- **任何智能体都能用**：WorkBuddy、Claude Code、Cursor、其他 Agent 框架

## 📦 安装方式

### 方式一：手动安装（推荐新手）

```bash
# 创建工作目录
mkdir -p ~/.workbuddy/skills/agnes-media-generation/scripts

# 复制文件
# 1. 将 SKILL.md 复制到 ~/.workbuddy/skills/agnes-media-generation/
# 2. 将 agnes_media.py 复制到 ~/.workbuddy/skills/agnes-media-generation/scripts/

# 安装依赖
pip install requests

# 重启 WorkBuddy
```

### 方式二：GitHub 克隆（推荐开发者）

```bash
# 克隆仓库
git clone <your-repo-url> ~/.workbuddy/skills/agnes-media-generation

# 进入目录
cd ~/.workbuddy/skills/agnes-media-generation

# 安装依赖
pip install requests

# 重启 WorkBuddy
```

### 方式三：WorkBuddy 专家技能市场（推荐发布）

1. 打开 WorkBuddy
2. 点击左侧菜单「专家」
3. 选择「我的专家」→「创建专家包」
4. 填写信息并提交审核
5. 审核通过后，用户可在「专家技能市场」搜索安装

详见：[Skill安装说明.md](./Skill安装说明.md)

## 🚀 使用方式

### 在 WorkBuddy 中使用

直接对话即可：
- "生成一张赛博朋克城市的图片"
- "生成一个猫咪在沙滩散步的视频"
- "文生图：一只可爱的猫咪"
- "文生视频：日落时分的海边"

### 命令行使用

```bash
# 进入 Skill 目录
cd ~/.workbuddy/skills/agnes-media-generation

# 生成图片
python scripts/agnes_media.py image "prompt描述" --size 1024x1024

# 生成视频
python scripts/agnes_media.py video "prompt描述" --width 1152 --height 768
```

### 在其他智能体中使用

将 `scripts/agnes_media.py` 复制到任意支持自定义工具的 AI 智能体（如 Claude Code、Cursor）即可。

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

1. **代理设置**: 脚本内已处理代理绕过，直接调用 API
2. **队列限制**: 视频生成有队列限制，高峰期可能需要等待
3. **视频等待**: 视频生成需要数十秒，脚本会自动轮询等待
4. **依赖**: 需要 `requests` 库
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

*Created by [Your Name]*
*Last Updated: 2026-08-23*
