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

## 🚀 三步开始（2 分钟搞定）

### 第 1 步：下载

把整个文件夹放到你的智能体 skills 目录（以 WorkBuddy 为例）：

```bash
git clone https://github.com/jasonmarkppp/agnes-media-generation.git \
  ~/.workbuddy/skills/agnes-media-generation
```

### 第 2 步：一键安装

```bash
cd ~/.workbuddy/skills/agnes-media-generation

# Windows 用户
powershell -ExecutionPolicy Bypass -File install.ps1

# Mac 用户
bash install.sh
```

### 第 3 步：填一个 Key

打开 `scripts/.env` 文件，把里面那行改成你自己的：

```
AGNES_API_KEY=sk-你的key
```

> Key 去哪领？去 [agnes-ai.com](https://www.agnes-ai.com) 注册，进「API Key」页面复制一个就行，**免费**。

搞定！现在对你的智能体说「画一张夕阳下的雪山」，它就会开始工作了。

---

## 🎬 效果演示

下面这张图就是**用这个 Skill 免费生成的**（提示词：*赛博朋克雨夜城市夜景，霓虹灯闪烁，潮湿街道倒影，电影感构图*）：

<p align="center">
  <img src="demo/agnes_image_1.png" alt="AGNES 免费生成的赛博朋克雨夜城市" width="420">
</p>

> 想自己生成一条？照着上面三步装好，对你的智能体说「画一张赛博朋克雨夜城市」，几秒钟就能得到一张类似的。

---

## 💡 为什么选它？

- **💰 真免费** —— 图片 $0/张，视频 $0/秒，大模型也免费。不用充钱，随便玩。
- **🧩 一站式** —— 图片、视频、大模型，一个工具全包了，不用东装一个西装一个。
- **🔌 哪儿都能用** —— 不只是 WorkBuddy，Claude Code、Cursor、任何 AI 智能体都能装。
- **🔒 你的 Key 你做主** —— 用你自己的账号，数据不外泄，安心。

---

## ⚠️ 说点实在的

天下没有完美的免费午餐，这个工具也一样：

- **画质一般** —— 够用，但不是电影级，别拿它做商业大片。
- **高峰期要排队** —— 视频生成有时会限流，多等一会儿就好。
- **免费可能随时变** —— 现在免费，以后说不准，且用且珍惜。

**适合谁？** 想体验 AI 创作的学生、想给内容配图的自媒体、想快速出 Demo 的开发者。**不适合谁？** 追求顶级画质的专业团队。

---

## 🙋 常见问题

**Q：真的完全免费吗？**
A：对，图片和视频现在都是 $0，注册就能用。

**Q：我不会代码，能用吗？**
A：照着上面三步做就行，就是复制粘贴，不用写代码。

**Q：生成的图/视频能商用吗？**
A：建议去 agnes-ai.com 看下他们的服务条款再决定。

**Q：报错了怎么办？**
A：90% 是 Key 没填对，检查一下 `scripts/.env` 里的 Key 有没有多空格、少字符。

---

## 📄 License

[MIT License](LICENSE) —— 随便用，随便改，随便分享，署名即可。

> 版权归 `jasonmarkppp`（2026），详见仓库里的 [`LICENSE`](LICENSE) 文件。

---

*如果这个工具帮到了你，点个 ⭐ 让更多人看到它。*
