<p align="center">
  <img src="https://img.shields.io/badge/价格-完全免费-brightgreen" alt="免费">
  <img src="https://img.shields.io/badge/图片+视频+大模型-一站式-blue" alt="一站式">
  <img src="https://img.shields.io/badge/跨平台-任意智能体都能用-orange" alt="跨平台">
</p>

# 🎨 AGNES 媒体生成 Skill

**一句话，免费生成图片、视频。不用下载 App，不用充会员。**

别人家的 AI 画图、AI 做视频，一个月几十块甚至上百块。这个工具，**完全免费**，图片、视频、大模型三种能力全都有。

---

## ✨ 能干什么？

| 你说一句话 | 它给你 |
|-----------|--------|
| "画一张赛博朋克城市的夜景" | 🖼️ 一张图片 |
| "生成一个猫咪在沙滩散步的视频" | 🎬 一段视频 |
| "把这张图改成国风插画" | 🖼️ 编辑后的图片 |

**就这么简单。** 你负责想创意，它负责干活。

---

## 🚀 开始使用

### 第 1 步：注册并获取 API Key（1 分钟）

1. 打开 [agnes-ai.cn](https://www.agnes-ai.cn)
2. 注册账号（支持手机号，**完全免费**）
3. 进入「API Key」页面，创建一个新的 Key
4. 复制 Key（格式 `sk-xxx`）

### 第 2 步：配置 API Key

**方式 A：环境变量（推荐）**

```bash
# Windows PowerShell
$env:AGNES_API_KEY = "sk-你的key"

# Mac / Linux (bash/zsh)
export AGNES_API_KEY="sk-你的key"
```

**方式 B：本地文件**

```bash
# Windows
copy scripts\.env.example scripts\.env
# Mac / Linux
cp scripts/.env.example scripts/.env
```

然后编辑 `scripts/.env`，填入你的 Key：
```
AGNES_API_KEY=sk-你的key
```

---

### 方式一：在 WorkBuddy 里用

```bash
git clone https://github.com/jasonmarkppp/agnes-media-generation.git \
  ~/.workbuddy/skills/agnes-media-generation
```

重启 WorkBuddy，然后直接对话：
> "帮我生成一张夕阳下的雪山图片"
> "生成一个猫咪在沙滩散步的视频"

搞定 🎉

---

### 方式二：Cursor / Claude Code / Codex

直接在对话里说：
> "帮我安装这个 Skill：https://github.com/jasonmarkppp/agnes-media-generation"

智能体会自动完成安装和配置。**前提：已经设置好 API Key 环境变量。**

如果智能体提示缺少 Key，按上面的方式设置即可。

---

## 🎬 效果演示

下面这张图就是**用这个 Skill 免费生成的**（提示词：*赛博朋克雨夜城市夜景，霓虹灯闪烁，潮湿街道倒影，电影感构图*）：

<p align="center">
  <img src="demo/agnes_image_1.png" alt="AGNES 免费生成的赛博朋克雨夜城市" width="420">
</p>

> 想自己生成一条？去 [agnes-ai.cn](https://www.agnes-ai.cn) 注册个账号，装上 Skill，对你的智能体说「画一张赛博朋克雨夜城市」，几秒钟就能得到一张类似的。

---

## 💡 为什么选它？

- **💰 真免费** —— 图片 $0/张，视频 $0/秒，大模型也免费。不用充钱，随便玩。
- **🧩 一站式** —— 图片、视频、大模型，一个工具全包了，不用东装一个西装一个。
- **🔌 哪儿都能用** —— 不只是 WorkBuddy，Claude Code、Cursor、任何 AI 智能体都能装。
- **🇨🇳 国内直连** —— 使用 `.cn` 节点，国内访问稳定流畅，无需梯子。
- **🔒 你的 Key 你做主** —— 用你自己的账号，数据不外泄，安心。

---

## ⚠️ 说点实在的

- **画质一般** —— 够用，但不是电影级，别拿它做商业大片。
- **高峰期要排队** —— 视频生成有时会限流，多等一会儿就好。
- **免费可能随时变** —— 现在免费，以后说不准，且用且珍惜。

**适合谁？** 想体验 AI 创作的学生、想给内容配图的自媒体、想快速出 Demo 的开发者。
**不适合谁？** 追求顶级画质的专业团队。

---

## 🙋 常见问题

**Q：真的完全免费吗？**
A：对，图片和视频现在都是 $0，注册就能用。

**Q：我在 WorkBuddy 里需要配 Key 吗？**
A：需要。先设置环境变量 `AGNES_API_KEY`，Skill 才能调用 API。

**Q：Codex 提示找不到 API Key 怎么办？**
A：在 Codex 所在的终端设置环境变量：
```powershell
$env:AGNES_API_KEY = "sk-你的key"
```

**Q：我去哪里注册？**
A：[agnes-ai.cn](https://www.agnes-ai.cn) → 注册 → API Key 页面复制 Key。

**Q：生成的图/视频能商用吗？**
A：个人学习可以使用，商业用途请参考 agnes-ai.cn 服务条款。

**Q：报错了怎么办？**
A：90% 是 Key 问题，检查 Key 是否正确、前后是否有空格。

---

## 📄 License

[MIT License](LICENSE) —— 随便用，随便改，随便分享，署名即可。

> 版权归 `jasonmarkppp`（2026），详见仓库里的 [`LICENSE`](LICENSE) 文件。

---

*如果这个工具帮到了你，点个 ⭐ 让更多人看到它。*
