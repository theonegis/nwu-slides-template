# 西北大学学术幻灯片模板

两个版本都采用 16:9 画布，并提供同一份 20 页报告《干旱区湖泊水量与盐度》。版式参照项目中的 `Resources/NWU-slide-layout-gallery.pdf`。示例用于演示汇报结构和版式，所用湖泊图件与时序曲线为示意。

## 章节进度条

- 每组显示章节名称及该章节的页数，每页对应一个圆点。
- 当前页用亮蓝色背景突出所属章节，并填充当前页对应的圆点。其余圆点均为空心。
- 封面、目录和致谢页计入右侧总页码。它们属于章节之外，因此没有当前页实心圆点。
- 增删或调整页面后重新编译即可更新。LaTeX 通过辅助文件统计实际输出页，建议使用 `latexmk` 让它自动运行至收敛。
- Beamer 和 Touying 的逐步显示会生成多张 PDF 页。每个实际输出页占一个圆点。Typst 讲义模式每张幻灯片只输出最终显示阶段，圆点随讲义页数更新。

## 版式与对齐

正文页共用蓝色页眉、校标、标题栏和章节页脚。示例包含目录、研究问题、流程与框架、四象限、三联图、时间序列、表格、公式、结论、计划和参考文献等版式。使用相同尺寸的卡片容纳同一层级内容，卡片内标题、符号、序号及短标签居中，说明段落自动两端对齐，学术图注置于图幅下方。

`Resources/assets/` 中的校标、校园照片和湖泊示意图来自所提供的设计参考。复制整个项目目录可保留资源的相对路径。

## 字体

| 内容 | 英文、数字 | 中文 |
| --- | --- | --- |
| 标题、副标题、标签、短说明 | Helvetica → Arial | 苹方简体 → 华文黑体 |
| 需要换行的正文段落 | Times New Roman | 宋体（Songti SC、STSong 或 SimSun） |

段落组件按当前字号和栏宽判断是否换行。LaTeX 的 `\NWUParagraph[样式][serif]` 或 `[sans]` 和 Typst 的 `note(..., serif: true)` 或 `false` 可明确指定字形。Typst 的标题式正文也会自动区分短句和多行段落。

LaTeX 公式使用默认 Computer Modern 数学字体。Typst 优先使用 Latin Modern Math，缺少时使用内置的 New Computer Modern Math。

## LaTeX / Beamer

进入 `LaTex/` 后运行以下命令。需要带有 XeLaTeX、Beamer、CTeX、TikZ 和 latexmk 的 TeX Live 或 MacTeX。`latexmkrc` 帮助 XeLaTeX 查找新版 macOS 的系统苹方字体。

```sh
latexmk -xelatex -outdir=build template.tex
latexmk -xelatex -outdir=build example.tex
```

复制 `template.tex` 开始新报告，保留同目录的 `nwu.sty`，并通过 `\usepackage{nwu}` 加载。用 `\section{章节名}` 分章，用 `NWUSlide` 生成正文页，用 `\NWUUnsectioned` 将后续页面移出章节。

## Typst

从项目根目录运行以下命令。`nwu.typ` 是基于 Touying 0.8.0 的自定义主题，需要 Typst CLI 0.15.0 或更新版本。首次编译会从 Typst Universe 下载 Touying。可通过 `deck.with(fonts: ..., body-fonts: ...)` 指定其他已安装的无衬线和衬线字体。

```sh
typst compile --root . Typst/template.typ Typst/template.pdf
typst compile --root . Typst/NWU-example.typ Typst/NWU-example-typst.pdf
typst compile --root . --input export-mode=handout Typst/template.typ Typst/handout.pdf
```

复制 `Typst/template.typ` 开始新报告，保留同目录的 `nwu.typ`。在 `deck.with(sections: ...)` 中定义章节顺序。在 `slide(..., section: ...)` 中指定页面所属章节可复用自定义版式。省略 `section` 时，该页只计入总页码。封面、目录和结束页可分别调用 `cover-slide`、`agenda-slide` 和 `closing-slide`。

正文也可用 Touying 的标题语法。一级标题名称与 `sections` 中的名称一致时，正文页自动计入该章。二级标题创建一张新的幻灯片。起始模板演示了逐步显示和讲者备注。

```typst
#import "nwu.typ": *
#show: deck.with(sections: ("研究背景",))

= 研究背景
== 关键问题
先说明研究对象和现有证据。

#pause

再提出本报告要回答的问题。

#speaker-note[在这里补充口头说明。]
```

两个模板均使用从页面左上角量起的 960 × 540 逻辑坐标。替换文案或图件后，可按页面内容调整卡片宽高和文字区域。示例源文件提供每个版式的坐标和组件调用。
