# AGNES Media Generation Skill - 安装说明

## 📦 方式一：手动安装（推荐新手）

### 步骤

1. **创建工作目录**
   ```bash
   # Windows
   mkdir "%USERPROFILE%\.workbuddy\skills\agnes-media-generation"
   mkdir "%USERPROFILE%\.workbuddy\skills\agnes-media-generation\scripts"

   # Mac/Linux
   mkdir -p ~/.workbuddy/skills/agnes-media-generation/scripts
   ```
2. **复制文件**
   - 将 `SKILL.md` 复制到 `~/.workbuddy/skills/agnes-media-generation/`
   - 将 `scripts/agnes_media.py` 复制到 `~/.workbuddy/skills/agnes-media-generation/scripts/`
3. **安装依赖**
   ```bash
   pip install requests
   ```
4. **重启 WorkBuddy**
5. **开始使用**
   - 打开 WorkBuddy
   - 输入提示词即可调用，例如："生成一张风景图片"、"生成一个视频"

---

## 📦 方式二：GitHub 仓库安装（推荐开发者）

### 步骤

1. **克隆仓库**
   ```bash
   git clone https://github.com/your-repo/agnes-media-generation.git \
     ~/.workbuddy/skills/agnes-media-generation
   ```

2. **安装依赖**
   ```bash
   cd ~/.workbuddy/skills/agnes-media-generation
   pip install requests
   ```
3. **重启 WorkBuddy**

---

## 🚀 方式三：WorkBuddy 专家技能市场（推荐发布）

### 发布流程

1. **进入专家中心**
   - 打开 WorkBuddy
   - 点击左侧菜单「专家」
   - 选择「我的专家」→「创建专家包」
2. **填写信息**
   - **名称**：AGNES 媒体生成
   - **描述**：通过 AGNES AI API 免费生成图片和视频
   - **分类**：创作工具 / AI 工具
   - **版本**：1.0.0
   - **作者**：你的用户名
3. **上传文件**
   - 上传 `SKILL.md` 和 `scripts/` 文件夹
   - 确保文件结构正确
4. **提交审核**
   - 点击「提交审核」
   - 等待 WorkBuddy 团队审核通过
5. **发布上线**
   - 审核通过后，用户可以在「专家技能市场」搜索并安装

---

## 📝 Skill 文件结构

```
agnes-media-generation/
├── SKILL.md              # 技能说明文档
└── scripts/
    └── agnes_media.py    # Python 脚本
```

---

## 🔧 使用方式

### 在 WorkBuddy 中使用

直接对话即可，例如：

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

---

## ⚠️ 注意事项

1. **API Key**：脚本中已内置 API Key，无需额外配置
2. **代理绕过**：脚本已处理代理问题，自动绕过系统代理
3. **队列限制**：视频生成有队列限制，高峰期可能需要等待
4. **免费使用**：图片和视频生成目前都完全免费

---

## 📞 常见问题

### Q: 安装后提示找不到 Skill？

A: 重启 WorkBuddy，确保文件结构正确。

### Q: 生成图片/视频失败？

A: 检查网络连接，可能是队列已满或 API 临时故障。

### Q: 如何在其他智能体中使用？

A: 将 `scripts/agnes_media.py` 复制到任意支持自定义工具的 AI 智能体（如 Claude Code、Cursor）即可。

### Q: 可以商用吗？

A: 个人学习和练手可以使用，商业用途请参考 AGNES AI 服务条款。

---

*更新时间：2026-08-23*
