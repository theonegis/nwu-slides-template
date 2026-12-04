# 西北大学学术幻灯片模板

用于制作课堂课件、组会报告和学术答辩的 16:9 幻灯片模板。LaTeX 和 Typst 两个版本都包含西北大学校标、封面、正文样式与章节进度条。写好章节、标题和内容即可生成幻灯片。

| 版本 | 起始模板 | 课堂示例源码 | PDF 预览 |
| --- | --- | --- | --- |
| LaTeX / Beamer | [template.tex](LaTex/template.tex) | [example.tex](LaTex/example.tex) | [LaTeX 课堂示例](LaTex/NWU-LaTeX-example.pdf) |
| Typst / Touying | [template.typ](Typst/template.typ) | [NWU-example.typ](Typst/NWU-example.typ) | [Typst 课堂示例](Typst/NWU-example-typst.pdf) |

两套 **20 页《时空大数据与人工智能》课件**使用同一教学案例。从城市地表温度缺测出发，依次介绍数据表征、模型比较、时空验证和上机练习。课堂示意图使用合成数据。

## 下载

```sh
git clone https://github.com/AquaSenseRS/nwu-slides-template.git
cd nwu-slides-template
```

也可以从 GitHub 的 **Code → Download ZIP** 下载。解压后，保留 `LaTex/`、`Typst/` 和 `Resources/` 的相对位置，编译时会用到 `Resources/assets/` 中的校标、照片和示意图。

## LaTeX 快速开始

安装 TeX Live 或 MacTeX，确保包含 XeLaTeX、Beamer、CTeX、TikZ 和 latexmk。从仓库根目录运行：

```sh
cd LaTex
cp template.tex my-talk.tex
latexmk -xelatex -outdir=build my-talk.tex
```

打开 `LaTex/build/my-talk.pdf`。改好源文件后，在同一目录重新编译。运行 `latexmk -xelatex -outdir=build example.tex` 可生成完整示例。`latexmkrc` 可帮助 XeLaTeX 找到新版 macOS 的苹方字体。

用 `\section` 分章，用普通 `frame` 写每页。模板会处理页边距、标题、列表和字号。下面的代码可以直接存为 `LaTex/my-talk.tex`。

```latex
\documentclass[aspectratio=169]{beamer}
\usepackage{nwu}
\begin{document}

\NWUCover{日期 / 西安}{时空大数据与人工智能}{课堂案例}{授课教师 / 姓名}

\section{课程导入}
\begin{frame}{为什么要整块留出一个街区？}
  \begin{itemize}
    \item 相邻像元的温度往往相近。
    \item 把一个街区留给测试，检验模型能否用于新区域。
  \end{itemize}
  \NWUCard{想一想}{如果要应用到未见日期，应该怎样划分训练和测试？}
\end{frame}

\end{document}
```

需要分栏时可写 `\NWUTwoColumns{左栏内容}{右栏内容}`。卡片用 `\NWUCard{标题}{正文}`，需要换色时加 `[NWUPaleGreen]` 等颜色选项。

## Typst 快速开始

安装 Typst CLI 0.15.0 或更新版本。首次编译会从 Typst Universe 下载 Touying 0.8.0。从仓库根目录运行：

```sh
cp Typst/template.typ Typst/my-talk.typ
typst compile --root . Typst/my-talk.typ Typst/my-talk.pdf
```

打开 `Typst/my-talk.pdf`。`--root .` 允许模板读取项目中的 `Resources/`。下面的代码可以直接存为 `Typst/my-talk.typ`。

```typst
#import "nwu.typ": *
#show: deck

#cover-slide([时空大数据与人工智能], [课堂案例], [授课教师 / 姓名])

= 课程导入
== 为什么要整块留出一个街区？

- 相邻像元的温度往往相近。
- 把一个街区留给测试，检验模型能否用于新区域。

#card([想一想], [如果要应用到未见日期，应该怎样划分训练和测试？])
```

`= 章节名` 声明章节，`== 页标题` 开启一页。并排布局可写 `#slide-columns(card([标题一], [正文]), card([标题二], [正文]))`。`#pause` 可逐步显示内容，`#speaker-note[...]` 可添加讲者备注。

```sh
typst compile --root . Typst/NWU-example.typ Typst/NWU-example-typst.pdf
typst compile --root . --input export-mode=handout Typst/my-talk.typ Typst/handout.pdf
```

## 章节进度条

- LaTeX 从 `\section` 读取章节。Typst 默认从正式页面的章节归属推断章节名称与顺序，也可以给 `deck.with(sections: ...)` 显式传入章节顺序。
- 圆点数量随各章实际输出页数自动更新。当前页为实心圆点，当前章节以亮蓝突出。动画展开时每张 PDF 页对应一个圆点，Typst 讲义模式每页只保留最终阶段。
- 封面、目录和致谢可放在章节之外。LaTeX 在第一条 `\section` 之前写封面和目录。用 `\NWUUnsectioned` 让后续页面脱离当前章节。Typst 的 `cover-slide`、`agenda-slide` 和 `closing-slide` 会自动处理。

## 需要精确定位时

课堂示例的第 8 页演示了四象限手动布局。其余正文页可参考第 3 页的图文分栏、第 6 页的表格、第 12 页的公式和第 17 页的课堂练习。

| 版本 | 自动排版 | 精确排版 |
| --- | --- | --- |
| LaTeX | 普通 `frame`、`\NWUCard`、`\NWUTwoColumns` | `NWUSlide` 配合 `\NWUPanel`、`\NWULabel`、`\NWUParagraph`、`\NWUImageIn` |
| Typst | `== 页标题`、`card`、`slide-columns` | `slide(..., section: ...)` 配合 `tile`、`field`、`note`、`graphic` |

精确排版的坐标从 960 × 540 画布的左上角起算。`\NWULabel{72}{190}{816}{56}{28}{研究问题}` 的数字依次是左边距、顶边距、文字区宽度、高度和字号，单位为 bp。Typst 的长度写作 `72pt` 等。位置参数只控制页面内容，章节圆点仍按实际输出页数计算。

标题、短说明和标签优先使用 Helvetica 与苹方简体，缺失时可回退到 Arial、黑体或其他可用字体。段落组件支持 Times New Roman 与宋体。LaTeX 数学公式使用 Computer Modern，Typst 优先使用 Latin Modern Math。

版式设计参考 [NWU-slide-layout-gallery.pdf](Resources/NWU-slide-layout-gallery.pdf)。
