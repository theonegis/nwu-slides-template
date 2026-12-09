# 西北大学学术幻灯片模板

用于制作课堂课件、组会报告和学术答辩的 16:9 幻灯片模板。LaTeX 和 Typst 两个版本都包含西北大学校标、封面、正文样式与章节进度条。写好章节、标题和内容即可生成幻灯片。

| 版本 | 起始模板 | 课堂示例源码 | PDF 预览 |
| --- | --- | --- | --- |
| LaTeX / Beamer | [template.tex](LaTex/template.tex) | [example.tex](LaTex/example.tex) | [LaTeX 课堂示例](LaTex/NWU-LaTeX-example.pdf) |
| Typst / Touying | [template.typ](Typst/template.typ) | [NWU-example.typ](Typst/NWU-example.typ) | [Typst 课堂示例](Typst/NWU-example-typst.pdf) |

两套 **29 页《时空大数据与人工智能》课件**使用同一教学案例。从城市地表温度缺测出发，依次介绍数据表征、模型比较、时空验证和上机练习。第 20–28 页演示八种内容与关系版式。课堂示意图使用合成数据。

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

需要分栏时可写 `\NWUTwoColumns{左栏内容}{右栏内容}`。卡片用 `\NWUCard{标题}{正文}`，需要换色时加 `[NWUPaleGreen]` 等颜色选项。两个并列卡片需要等高时，用 `\NWUCardPair{左标题}{左正文}{右标题}{右正文}`，也可以在前面加 `[左底色][右底色]`。卡片按同排较高的内容定高，两侧内容从顶部对齐。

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

`= 章节名` 声明章节，`== 页标题` 开启一页。`slide-columns` 默认将内容顶对齐。两个并列卡片需要等高时，可写 `#slide-columns(card.with([标题一], [正文]), card.with([标题二], [正文]))`。`#pause` 可逐步显示内容，`#speaker-note[...]` 可添加讲者备注。

```sh
typst compile --root . Typst/NWU-example.typ Typst/NWU-example-typst.pdf
typst compile --root . --input export-mode=handout Typst/my-talk.typ Typst/handout.pdf
```

## 内容与关系组件

在普通幻灯片中填写标题和内容即可使用这些组件。组件按当前内容宽度安排卡片、列表、对齐线和箭头，文字可以自动换行。LaTeX 使用 Beamer 与 TikZ，Typst 使用原生排版和绘图元素。

| 版式 | LaTeX | Typst |
| --- | --- | --- |
| 标题与正文 | `\NWUTitleContent` | `title-content` |
| 分组列表 | `\NWUGroupedList` + `\NWUGroup` | `grouped-list` |
| 并列关系 | `\NWUParallel` + `\NWUPeer` | `parallel-cards` |
| 对比关系 | `\NWUCompare` + `\NWUCompareRow` | `side-by-side-comparison` |
| 渐进关系 | `\NWUProcess` + `\NWUStep` | `stepwise-process` |
| 层级关系 | `\NWUHierarchy` + `\NWUBranch` | `hierarchy-tree` |
| 汇聚关系 | `\NWUConverge` + `\NWUSource` | `inputs-to-outcome` |
| 二维矩阵 | `\NWUMatrix` + `\NWUCell` | `two-axis-matrix` |

标题正文组件按标题实际占用的空间计算标题带高度。同一个主标题下，省略副标题和传入空副标题的高度相同，填写副标题后标题带会增高。主标题换行时，标题带也会随行数增高。两份课堂示例的第 28 页并排展示了这三种副标题用法。

```latex
\begin{frame}[t]
  \NWUTitleContent{时空缺测重建}{结合相邻日期和周边像元估计缺测值。}
\end{frame}

\begin{frame}{三类观测数据}
  \NWUParallel{
    \NWUPeer{遥感影像}{提供连续的空间信息。}
    \NWUPeer[NWUPaleGreen]{地面站点}{提供独立验证数据。}
    \NWUPeer{气象序列}{辅助解释温度波动。}
  }
\end{frame}
```

LaTeX 中可用 `\NWUTitleContent[subtitle={课堂概念},aside={旁栏内容}]{标题}{正文}` 增加副标题或旁栏。需要调整布局时，用 `\NWULayoutSetup{gap=16bp,padding=18bp,primary=NWUBlue}` 设置间距、内边距和主色。单个卡片的底色可在子项的可选参数中指定。

```typst
== 时空缺测重建

#title-content([利用邻近观测填补缺测], [结合相邻日期和周边像元估计缺测值。])

== 三类观测数据

#parallel-cards(
  (title: [遥感影像], body: [提供连续的空间信息。]),
  (title: [地面站点], body: [提供独立验证数据。], fill: palette.green-bg),
  (title: [气象序列], body: [辅助解释温度波动。]),
)
```

Typst 中可在 `title-content` 里加 `subtitle: [课堂概念]` 或 `sidebar: [旁栏内容]`。组件可用 `gap` 和 `inset` 调整间距。卡片里的 `fill` 和 `accent` 可分别调整底色和强调色。八种组件的完整调用见 [LaTeX 示例源码](LaTex/example.tex) 和 [Typst 示例源码](Typst/NWU-example.typ)。二维矩阵在两个版本中均按从左到右、从上到下的顺序填写四个格子。

## 主题配色

LaTeX 和 Typst 模板默认采用与课堂示例相同的三色配色。科技蓝（`#144DB6`）是主色，灰青（`#496E70`）用于对照和辅助分组，赭金（`#815311`）用于少量提示或关键词。普通卡片优先使用浅蓝和浅灰底，搭配白、灰、墨色等中性色。卡片浅底和主色的深浅层次会自动派生。

在 LaTeX 中，把下面的设置放在 `\usepackage{nwu}` 之后、`\begin{document}` 之前。

```latex
\definecolor{MyPrimary}{HTML}{274C77}
\definecolor{MySecondary}{HTML}{496E70}
\definecolor{MyAccent}{HTML}{875927}
\NWUThemeColors{MyPrimary}{MySecondary}{MyAccent}
```

在 Typst 中，用这条规则替换 `#show: deck`。

```typst
#show: deck.with(
  primary: rgb("#274C77"),
  secondary: rgb("#496E70"),
  accent: rgb("#875927"),
)
```

Typst 普通卡片可以用 `tone: "secondary"`、`tone: "accent"` 或 `tone: "neutral"` 选用次色、强调色或中性色。显式指定的组件颜色优先采用该值，校标、照片和数据图保留各自的颜色。

## 章节进度条

- LaTeX 从 `\section` 读取章节。Typst 默认从正式页面的章节归属推断章节名称与顺序，也可以给 `deck.with(sections: ...)` 显式传入章节顺序。
- 全稿不超过 6 个章节、且每章不超过 20 页时，圆点数量随各章实际输出页数自动更新。圆点从左到右、从上到下排列，每行最多 5 个，最多 4 行。当前页为实心圆点。动画展开时每张 PDF 页对应一个圆点，Typst 讲义模式每页只保留最终阶段。
- 全稿超过 6 个章节，或任一章超过 20 页时，整份课件的小节区统一显示标题。两种模式下，长标题都按可用宽度加省略号，当前章节保持高亮，右侧保留全稿页码。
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
