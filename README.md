# 高中语文课前演讲 PPT 模板

**Fork 一份，改一页 JSON，出一套能上大屏的课前演讲——全篇最小字号 24pt，写超了会直接报错。**

内容与版式彻底分开：你只写「说什么」，字号、间距、断行、留白全部由模板算出来。

[![CI](https://github.com/NecoArc-Chaos/yuwen-deck/actions/workflows/ci.yml/badge.svg)](https://github.com/NecoArc-Chaos/yuwen-deck/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-0F6E5C.svg)](LICENSE)
[![Python](https://img.shields.io/badge/python-3.10%2B-3776AB.svg)](https://www.python.org/)
[![Min font](https://img.shields.io/badge/min%20font-24pt-9E2B25.svg)](#为什么钉死-24pt)

![封面](docs/assets/s0-cover.png)

---

## 为什么钉死 24pt

教室大屏的观看距离常在 8–12 米。24pt 在 16:9 页面上约 0.33 英寸字高，
投影后在最后一排大约还有 10 角分视角——这是「能看清」的下限。

所以本模板设了三道闸，任何一道都能拦住你：

1. 字号只有五档（24 / 26 / 28 / 40 / 64），`theme._text()` 会把传入值夹到 ≥24；
2. `add_text(autofit=True, min_size=24)`——自动缩字号的下限就是 24，不会偷偷缩到 22；
3. 生成后 `qa(min_pt=24)` 逐 run 复核（**表格单元格里的字也查**），低了直接报错退出。

放不下只有一条路：**删字、拆页**。

---

## 快速开始

```bash
# 1. 拿到模板（GitHub 上点 Use this template，或直接 clone）
git clone https://github.com/NecoArc-Chaos/yuwen-deck.git 我的演讲 && cd 我的演讲

# 2. 装依赖
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt

# 3. 从模板复制一份内容
bin/new-deck 赤壁赋            # → content/赤壁赋.json

# 4. 改 JSON（占位文字全换成你的讲稿）

# 5. 生成 + 自检 + 出图
python build.py content/赤壁赋.json --render
open out/preview/             # 逐页 PNG，投屏前先自己看一遍
```

渲染需要 LibreOffice 与 poppler：

```bash
sudo apt install libreoffice-impress poppler-utils fonts-noto-cjk fonts-liberation
```

`bin/ppt-doctor` 会体检整条链路（依赖 / 字体 / 渲染 / 端到端出图），四项全绿再开工。

---

## 发布预览版

`make pack` 会把 `out/` 凑成一次可交付的发布：模板 pptx + PDF、示例 pptx + PDF、
缩略总览 `preview-sheet*.png`、逐页图 `preview-pages.zip`，外加自动生成的 `release-notes.md`
（页数、单页字数、每页版式与标题都列在里面）。

`make release` = 打包 + 上传，同 tag 反复覆盖，下载地址恒定：

**https://github.com/NecoArc-Chaos/yuwen-deck/releases/tag/preview**

CI 里每次推 `main` 自动跑这一套（PR 只跑测试，不发版；Actions 页面手动 Run workflow 也会发）。
Fork 之后如果也想发，去仓库 Settings → Actions → General 把
**Workflow permissions** 设成 “Read and write permissions” 即可，不需要额外 token。

---

## 九种页面版式

| type | 用途 | 必填字段 |
| --- | --- | --- |
| `cover` | 封面：课题 / 作者·出处 / 单元 | `title` |
| `original` | **教材原文 + 朱砂下划线标画 + ①②③ 图例** | `title` `text` |
| `table` | 写作背景 / 关键词（可带一句 lead） | `title` `header` `rows` |
| `chain` | **行文逻辑**：横排箭头链或竖排编号行 | `title` `nodes` |
| `read` | **选句精读**：原句 + 三条批注 | `title` `text` `gloss` |
| `columns` | 三栏并列 + 一句归纳 | `title` `columns` |
| `hints` | 学习提示三条（`point` 自拟 / `quote` 引原句） | `title` `items` |
| `rows` | 编号行：问题 + 答案 / 三句话回顾 | `title` `items` |
| `ask` | 讨论题（**记得自己备好答案**） | `title` `questions` |

全量字段说明见 [docs/内容格式.md](docs/内容格式.md)，版式常数见 [docs/版式规范.md](docs/版式规范.md)。

### original：把课本原话摆出来

整段原文照录，指定词组自动加朱砂下划线与编号，页底三列图例。
`marks[].phrase` 必须是原文子串，**抄错一个字会直接报错**，防止手打时悄悄改了课本用词。

![教材原文](docs/assets/s1-original.png)

### table：背景要具体到「谁、什么处境、写给谁」

行高按每个单元格的实测文字高度自动计算，不写死；`lead` 可以加一句总纲。

![写作背景](docs/assets/s2-background.png)

### chain：讲清作者怎么一步步推下来

`layout: "list"` 竖排（左标签右说明），`"row"` 横排（箭头相连）。
页底 `anchor` 放一句结论，与节点用朱砂横线隔开。

![行文逻辑](docs/assets/s3-chain.png)

### read：一句原文，三个词

原句用 30pt，遇到分号自动断成对偶两行；下面每条批注左边是词、右边是解释。

![选句精读](docs/assets/s4-read.png)

### columns：三栏 + 一句归纳

`summary` 一定要写，否则下半页会空。

![三栏](docs/assets/s5-columns.png)

---

## 推荐的十二页骨架（约 8 分钟）

| # | 版式 | 内容 |
| --- | --- | --- |
| 1 | `cover` | 封面 |
| 2 | `original` | 教材《学习提示》原文 + 标画 ← **全场纲领** |
| 3 | `table` | 写作背景：时代 + 处境 + 为谁写 |
| 4 | `table` | 关键词 + 原文（每行都要有原文） |
| 5 | `table` | 核心概念拆解（三纲／四端／论点） |
| 6 | `chain` | 行文逻辑 ← **最见功力的一页** |
| 7 | `chain` | 论证方法与步骤 |
| 8 | `read` | 选句精读：一句原文 + 三个词 |
| 9 | `columns` | 三句原文合成一条路 |
| 10 | `hints` | 回到学习提示，三条要求一一交卷 |
| 11 | `rows` | 三个问题 **+ 答案**（不留疑问） |
| 12 | `ask` | 可选：留给同学 |

要压到 5–6 分钟，砍第 5 页和第 7 页，主线（2→3→4→6→8→9→10→11）完整。

讲稿怎么写见 [docs/讲稿结构.md](docs/讲稿结构.md)，其中三条硬规矩：

- **不留疑问**：页面上出现的问题，必须给出答案；
- **背景具体化**：不写「影响深远」，写「谁、什么处境、写给谁」；
- **关键词配原文**：不写空词。

---

## 内容 JSON 长这样

```json
{
  "palette": "paper",
  "meta": {
    "title": "劝学", "presenter": "李明", "class_name": "高二(3)班",
    "date": "2026-12-08",
    "textbook": "统编版 选择性必修上册 · 第二单元 · 第5课"
  },
  "slides": [
    {"type": "cover", "title": "三篇儒学，一条路", "subtitle": "《论语》十二章 ·《大学之道》"},
    {"type": "original", "title": "先看课本怎么要求",
     "text": "研习中，注意这些经典篇章在论述道理方面的巧妙之处……",
     "marks": [{"phrase": "注意这些经典篇章在论述道理方面的巧妙之处", "label": "论述之巧"}]},
    {"type": "chain", "layout": "list", "title": "倒推八次问到底",
     "nodes": [{"label": "格物 · 致知", "detail": "推究事理，认识推到极处。"}],
     "anchor": "倒推找根，顺推给路。"}
  ]
}
```

坐标不用写——全由版式决定。

---

## 自检规则（`build.py` 每次自动跑）

| 检查 | 含义 |
| --- | --- |
| 越界 | 元素超出画布或压到边距外 |
| 文字溢出 | 按真实字形度量算出的高度超过文本框 |
| **压页脚** | 正文块下沿伸进页脚带（6.80 英寸以下），投影时会叠字 |
| **表格溢出** | 单元格文字放不下该行行高 |
| 字号过小 | 任何一处低于 24pt（表格里也查） |
| 文字过密 | 单页超过 220 字 |

排版不是手写坐标：每块内容的框高由真实字形量出（`_block_h`），
剩余空间再由 `_distribute()` 平分做间距。**改文案不会撑破版面——撑破会报错。**

---

## 配色

| palette | 场景 | 底色 | 强调 |
| --- | --- | --- | --- |
| `paper` | 明亮教室（默认） | 宣纸 `FDFCF7` | 朱砂 `9E2B25` |
| `ink` | 暗室 / 礼堂 | 墨 `17181B` | 赭 `E08573` |

顶层写 `"palette": "paper"` 整份切换，表格正文底色会跟着走。
白底在亮教室最稳，投影偏黄也不发灰；只有拉严窗帘的礼堂才换 `ink`。

---

## 目录

```
.
├── theme.py              # 版式：九种页面、字号阶梯、配色、排版引擎
├── deckkit.py            # 度量 / 生成 / 质检核心库
├── build.py              # JSON → PPTX，含字段校验与自检
├── bin/
│   ├── new-deck          # 从模板复制一份内容
│   ├── ppt2png           # PPTX → 逐页 PNG（预热 + 重试 + 锁）
│   ├── ppt2pdf           # PPTX → PDF
│   ├── preview-sheet     # 逐页 PNG → 一张缩略总览（可顺手打 zip）
│   ├── release-notes     # out/*.report.json → Release 说明
│   ├── publish-preview   # 发 / 更新 GitHub Release（滚动 tag）
│   ├── ppt-doctor        # 环境体检
│   └── _render.sh        # 公共渲染函数
├── content/
│   ├── _template.json    # 九种版式的占位骨架
│   └── quanxue.json      # 《劝学》完整示例
├── docs/                 # 内容格式 / 版式规范 / 讲稿结构
├── tests/                # 23 项回归测试（不依赖 LibreOffice）
└── AGENTS.md             # 给 AI 的交接说明
```

---

## 已知的坑（都已在代码里绕过）

1. **必须调 `soffice.bin`，不要调 `soffice`**。容器 / proot 下包装脚本会因 `/proc` 探测失败直接退出，`bin/` 已按 `soffice.bin` 优先查找。
2. **首次转换要预热**。全新 profile 第一次可能返回非零且不出文件，脚本自动 `--terminate_after_init` 并重试三次，仍失败看 `/tmp/lo-convert.log`。
3. **中文必须写 `ea` / `cs` 字体**。`run.font.name` 只写 `<a:latin>`，中文会掉回宋体；`dk.set_font()` 三个都写了。
4. **渲染比测量高约 6%**。LibreOffice 的表格行高会膨胀，内容区下界因此收到 6.34 in——**别把这个数字调回 6.8**。
5. **竖排链节点标签超过 6 字会压住分隔线**，宁可拆成两个节点。
6. **一次只跑一个转换**，脚本用 `flock` 串行化。
7. **不要用 `--convert-to png`**，Impress 只导第一页；正确姿势是 PPTX→PDF→`pdftoppm`。

---

## 给 AI 的接手说明

Fork 之后让 AI 干活，一句话就够：

> 读 README、AGENTS.md 和 docs/内容格式.md，按 content/_template.json 的结构，
> 把《XX》写成 content/xx.json，跑 `python build.py content/xx.json --render`，
> 自检全绿后把预览图给我看。

规矩只有三条：**只改 `content/` 下的 JSON**、**不许改 `theme.py` 里的 24pt**、**自检不过就改内容不要改字号**。

---

## License

MIT。讲稿内容与排版可随意取用。
