# 西北大学学术幻灯片模板

用于制作组会、开题答辩和学术报告的 16:9 幻灯片。模板包含西北大学校标、校园照片和章节进度条，提供 LaTeX（Beamer）和 Typst（Touying）两个版本。

| 版本 | 开始写自己的报告 | 20 页示例源码 | PDF 预览 |
| --- | --- | --- | --- |
| LaTeX | [template.tex](LaTex/template.tex) | [example.tex](LaTex/example.tex) | [LaTeX PDF](LaTex/NWU-LaTeX-example.pdf) |
| Typst | [template.typ](Typst/template.typ) | [NWU-example.typ](Typst/NWU-example.typ) | [Typst PDF](Typst/NWU-example-typst.pdf) |

## 1. 下载模板

克隆仓库，或从 GitHub 的 **Code → Download ZIP** 下载并解压。保留 [LaTex/](LaTex/)、[Typst/](Typst/) 和 [Resources/](Resources/) 的相对位置，两个版本都需要读取 [Resources/assets/](Resources/assets/) 中的图片。

```sh
git clone https://github.com/theonegis/nwu-slides-template.git
cd nwu-slides-template
```

## 2. 用 LaTeX 制作幻灯片

安装 TeX Live 或 MacTeX，确保包含 XeLaTeX、Beamer、CTeX、TikZ 和 latexmk。从仓库根目录执行：

```sh
cd LaTex
cp template.tex my-talk.tex
latexmk -xelatex -outdir=build my-talk.tex
```

打开 `LaTex/build/my-talk.pdf`。编辑 `LaTex/my-talk.tex` 后，在 `LaTex/` 下重新执行编译命令。项目的 `latexmkrc` 会帮助 XeLaTeX 查找新版 macOS 的系统苹方字体。

下面是一份可保存为 `LaTex/my-talk.tex` 的最小示例。`\NWUCover` 的四个参数依次是日期与地点、标题、副标题和报告人。`NWUSlide` 的两个参数分别是蓝色页眉中的栏目名和正文区的大标题。

```latex
\documentclass[aspectratio=169]{beamer}
\usepackage{nwu}

\begin{document}
\NWUCover{日期 / 西安}{我的学术报告}{研究方向与主要发现}{报告人 / 姓名}

\section{研究背景}
\begin{NWUSlide}{研究背景}{为什么研究这个问题}
  \NWUPanel[NWUPaleBlue]{48}{92}{864}{398}
  \NWULabel{72}{190}{816}{56}{28}{研究问题}
  \NWUParagraph{96}{268}{768}{22}{在这里介绍研究对象、现有证据与尚待解决的问题。}
\end{NWUSlide}

\NWUUnsectioned
\begin{NWUSlide}{报告结束}{}
  \NWULabel{48}{110}{864}{300}{48}{感谢聆听}
\end{NWUSlide}
\end{document}
```

- 用 `\section{章节名}` 开启新章节。每个 `NWUSlide` 定义一页正文。用 `\section[短名]{完整章名}` 可缩短页脚中的章节标签。
- 用 `\NWUPanel` 绘制卡片背景，`\NWULabel` 放置居中的标题或标签，`\NWUParagraph` 排版段落。将自己的图放入 `Resources/assets/` 后，可用 `\NWUImageIn{文件名}{x}{y}{宽}{高}` 按原比例放进指定区域。
- 在 `LaTex/` 下运行 `latexmk -xelatex -outdir=build example.tex` 可生成完整示例 `build/example.pdf`。`latexmk` 会自动运行所需轮次，以更新页码和章节圆点。

## 3. 用 Typst 制作幻灯片

安装 Typst CLI 0.15.0 或更新版本。首次编译会从 Typst Universe 下载 Touying 0.8.0。从仓库根目录执行：

```sh
cp Typst/template.typ Typst/my-talk.typ
typst compile --root . Typst/my-talk.typ Typst/my-talk.pdf
```

打开 `Typst/my-talk.pdf`。编辑 `Typst/my-talk.typ` 后，从仓库根目录重新编译。`--root .` 使 Typst 可以读取同一项目中的 `Resources/`。

下面是一份可保存为 `Typst/my-talk.typ` 的最小示例。`= 章节名` 对应 `sections` 中的名称，`== 幻灯片标题` 开启新页。要精确摆放卡片、图片或表格，可以像最后一张正文页那样使用 `slide`。

```typst
#import "nwu.typ": *

#let sections = ("研究背景", "研究方法")
#show: deck.with(
  sections: sections,
  config-info(title: [我的学术报告], author: [姓名]),
)

#cover-slide([我的学术报告], [研究方向与主要发现], [报告人 / 姓名], date: [日期 / 西安])

= 研究背景
== 为什么研究这个问题

先介绍研究对象和已有证据。

#pause

再提出本报告要回答的问题。

#speaker-note[用一两句话说明这项研究的应用场景。]

#slide([研究方法], section: "研究方法", title: [如何回答研究问题], {
  at(48pt, 92pt, panel(864pt, 398pt, fill: palette.blue-bg))
  field(72pt, 190pt, 816pt, 56pt, label([数据与方法], size: 28pt))
  note(96pt, 268pt, 768pt, 86pt, [在这里介绍数据、实验设计和验证方法。], size: 22pt)
})

#closing-slide([感谢聆听], [欢迎提问与讨论], [邮箱 / #link("mailto:name@example.com")[#("name@example.com")]])
```

- `cover-slide` 和 `closing-slide` 支持用 `photo:` 传入照片。按起始模板里的写法替换 `cover.jpg` 或 `closing.png`。`agenda-slide` 接收由章节名和简短说明组成的条目。
- `slide` 的第一个参数用于页眉。`title:` 用于正文区大标题，`section:` 指明该页计入哪个章节。自定义排版可使用 `panel`、`field`、`note` 和 `graphic`。
- 从仓库根目录编译完整示例或导出自己的讲义：

```sh
typst compile --root . Typst/NWU-example.typ Typst/NWU-example-typst.pdf
typst compile --root . --input export-mode=handout Typst/my-talk.typ Typst/handout.pdf
```

## 4. 复用示例版式

在任一版本的 20 页示例中找到需要的布局，把对应的页面代码复制到自己的文档。LaTeX 中有些页面使用了定义在 `example.tex` 开头的辅助命令。Typst 中有些页面使用了 `NWU-example.typ` 顶部的配色和图件函数，复制时一并带上对应定义。

| 示例页 | 可以复用的版式 |
| --- | --- |
| 1–3 页 | 封面、目录、双栏研究问题 |
| 4–8 页 | 流程图、三列数据卡片、分层框架、四象限 |
| 9–14 页 | 图文对照、三联图、时间序列、表格、方案比较、公式 |
| 15–20 页 | 结论、局限、时间线、参考文献、组件总览、致谢 |

### 章节进度、尺寸和字体

- 进度条在每个章节下按实际 PDF 页数绘制圆点，当前页对应实心圆点。封面、目录、致谢页计入总页码。LaTeX 中用 `\NWUUnsectioned` 将后续页面排除出章节圆点统计，Typst 的专用封面、目录、致谢组件会自动处理。
- Beamer 逐步显示和 Touying 的 `#pause` 会产生多张 PDF 页，每张占一个圆点。Typst 讲义只输出每张幻灯片的最终阶段。
- 画布为 960 × 540，坐标从左上角开始。LaTeX 组件接受无单位数值，按 `bp` 解释。Typst 写成 `48pt` 这样的长度。
- 标题、标签及短说明优先使用 Helvetica 和苹方简体，缺失时优先回退至 Arial 和华文黑体。多行段落优先使用 Times New Roman 和宋体。LaTeX 公式使用 Computer Modern，Typst 公式优先使用 Latin Modern Math。

版式设计参考 [NWU-slide-layout-gallery.pdf](Resources/NWU-slide-layout-gallery.pdf)。示例中的湖泊图件和曲线用于演示版式。
