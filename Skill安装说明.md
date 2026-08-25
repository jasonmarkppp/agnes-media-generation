# AGNES Media Generation Skill - 安装说明

## 📦 方式一：WorkBuddy 用户（推荐，零配置）

如果你是 **WorkBuddy 用户**，装好 Skill 之后**直接就能用**，无需手动配置 API Key：

```bash
git clone https://github.com/jasonmarkppp/agnes-media-generation.git \
  ~/.workbuddy/skills/agnes-media-generation
```

重启 WorkBuddy，然后直接对话：

> "生成一张赛博朋克雨夜城市图片"
> "生成一个猫咪在沙滩散步的视频"

✅ 开箱即用，Key 已在环境中配置好。

---

## 📦 方式二：命令行 / 其他智能体用户

如果你想在 **Cursor / Claude Code / 其他 AI 智能体** 里用，需要自己注册获取 API Key：

### 第 1 步：注册并获取 API Key

1. 打开 [agnes-ai.cn](https://www.agnes-ai.cn)
2. 注册账号（支持手机号，**免费**）
3. 进入「API Key」页面，复制 Key（格式 `sk-xxx`）

### 第 2 步：克隆仓库

```bash
git clone https://github.com/jasonmarkppp/agnes-media-generation.git \
  ~/.workbuddy/skills/agnes-media-generation
```

### 第 3 步：一键安装

```bash
cd ~/.workbuddy/skills/agnes-media-generation

# Windows
powershell -ExecutionPolicy Bypass -File install.ps1
# Mac / Linux
bash install.sh
```

### 第 4 步：配置 API Key

安装脚本会自动创建 `scripts/.env`，填入你的 Key：

```
AGNES_API_KEY=sk-你的key
```

或者设置环境变量（推荐）：
```bash
# Windows PowerShell
$env:AGNES_API_KEY = "sk-你的key"
# Mac / Linux
export AGNES_API_KEY="sk-你的key"
```

### 第 5 步：使用

```bash
# 生成图片
python scripts/agnes_media.py image "prompt描述"

# 生成视频
python scripts/agnes_media.py video "prompt描述"
```

---

## 📦 方式三：手动安装（无 git）

1. 下载仓库 ZIP，解压到 `~/.workbuddy/skills/agnes-media-generation/`
2. 确保文件结构如下：
   ```
   agnes-media-generation/
   ├── SKILL.md
   └── scripts/
       └── agnes_media.py
   ```
3. 安装依赖：`pip install requests`
4. 配置 API Key（见方式二第 4 步）
5. 重启 WorkBuddy 即可使用

---

## 📝 文件结构

```
agnes-media-generation/
├── SKILL.md              # 技能说明（WorkBuddy 读取）
├── README.md             # 使用文档
├── scripts/
│   ├── agnes_media.py    # Python 主脚本
│   └── .env.example      # API Key 配置模板
└── demo/                 # 演示图片
```

---

## 🔧 使用方式

### 在 WorkBuddy 中（零配置）

直接对话，例如：
- "生成一张赛博朋克城市的图片"
- "生成一个猫咪在沙滩散步的视频"
- "文生图：一只可爱的猫咪"
- "文生视频：日落时分的海边"

### 命令行使用

```bash
# 生成图片
python scripts/agnes_media.py image "prompt描述" --size 1024x1024

# 生成视频
python scripts/agnes_media.py video "prompt描述" --width 1152 --height 768
```

---

## ⚠️ 注意事项

1. **API Key 配置**
   - **WorkBuddy 用户**：已内置 Key，无需配置，直接调用
   - **命令行用户**：需要自行注册获取 Key，填入 `scripts/.env` 或环境变量
2. **代理绕过**：脚本已处理，自动绕过系统代理
3. **队列限制**：视频生成有队列限制，高峰期可能需要等待
4. **国内直连**：使用 `.cn` 节点，国内访问稳定，无需梯子

---

## 📞 常见问题

### Q: 我在 WorkBuddy 里还需要配 Key 吗？
A: **不需要**。Key 已在环境中配置好，直接调用 Skill 即可。

### Q: 我去哪里注册 API Key？
A: [agnes-ai.cn](https://www.agnes-ai.cn) → 注册 → API Key 页面复制，完全免费。

### Q: 安装后提示找不到 Skill？
A: 重启 WorkBuddy，确保文件结构正确（SKILL.md 和 scripts/ 在同级目录）。

### Q: 生成图片/视频失败？
A: 检查网络连接，可能是队列已满或 API 临时故障。

### Q: 可以商用吗？
A: 个人学习和练手可以使用，商业用途请参考 [agnes-ai.cn](https://www.agnes-ai.cn) 服务条款。
