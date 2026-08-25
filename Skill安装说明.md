# AGNES Media Generation Skill - 安装说明

## 📦 方式一：WorkBuddy 用户

### 配置 API Key（必须）

**方法 A：环境变量（推荐，所有智能体通用）**

```bash
# Windows PowerShell
$env:AGNES_API_KEY = "sk-你的key"

# Mac / Linux (bash/zsh)
export AGNES_API_KEY = "sk-你的key"
```

**方法 B：本地文件（仅命令行用户）**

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

### 安装 Skill

```bash
git clone https://github.com/jasonmarkppp/agnes-media-generation.git \
  ~/.workbuddy/skills/agnes-media-generation
```

### 测试

重启 WorkBuddy，然后对话：
> "生成一张赛博朋克雨夜城市图片"

✅ 搞定！

---

## 📦 方式二：Cursor / Claude Code / Codex

### 配置 API Key（必须）

这些智能体不支持配置文件加载，**必须使用环境变量**：

**临时设置（当前终端会话）：**
```bash
# Windows PowerShell
$env:AGNES_API_KEY = "sk-你的key"

# Mac / Linux
export AGNES_API_KEY = "sk-你的key"
```

**永久设置（Windows）：**
1. 右键「此电脑」→ 属性 → 高级系统设置
2. 环境变量 → 系统变量 → 新建
3. 变量名：`AGNES_API_KEY`
4. 变量值：`sk-你的key`
5. 重启智能体

### 安装 Skill

直接在智能体里说：
> "帮我安装这个 Skill：https://github.com/jasonmarkppp/agnes-media-generation"

它会自动搞定。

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
4. 配置 API Key（见方式一或方式二）
5. 重启 WorkBuddy 即可使用

---

## 📝 文件结构

```
agnes-media-generation/
├── SKILL.md              # 技能说明（WorkBuddy 读取）
├── README.md             # 使用文档
├── requirements.txt      # Python 依赖
├── scripts/
│   ├── agnes_media.py    # Python 主脚本
│   └── .env.example      # API Key 配置模板
└── demo/                 # 演示图片
```

---

## 🔧 使用方式

### 在 WorkBuddy 中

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

1. **API Key 必须配置**：所有智能体都需要先设置 `AGNES_API_KEY` 环境变量才能使用
2. **代理绕过**：脚本已处理，自动绕过系统代理
3. **队列限制**：视频生成有队列限制，高峰期可能需要等待
4. **国内直连**：使用 `.cn` 节点，国内访问稳定，无需梯子

---

## 📞 常见问题

### Q: 为什么 Codex 提示缺少 API Key？
A: 在 Codex 所在的终端设置环境变量：
```powershell
$env:AGNES_API_KEY = "sk-你的key"
```

### Q: 我去哪里注册 API Key？
A: [agnes-ai.cn](https://www.agnes-ai.cn) → 注册 → API Key 页面创建，完全免费。

### Q: 安装后提示找不到 Skill？
A: 重启 WorkBuddy，确保文件结构正确（SKILL.md 和 scripts/ 在同级目录）。

### Q: 生成图片/视频失败？
A: 检查 API Key 是否正确，网络是否通畅。

### Q: 可以商用吗？
A: 个人学习和练手可以使用，商业用途请参考 agnes-ai.cn 服务条款。
