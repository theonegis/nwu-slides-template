#import "nwu.typ": *
#show: deck.with(config-info(title: [时空大数据与人工智能], author: [谭振宇]))

#cover-slide(
  [时空大数据与人工智能],
  [课堂案例 · 城市地表温度缺测重建],
  [授课教师 / 谭振宇#linebreak()AquaSenseRS（遥感水环境智能感知课题组）],
  date: [课程示例 / 西安],
  photo: image("../Resources/assets/cover.jpg", width: 960pt, height: 540pt, fit: "cover"),
)

#agenda-slide((
  ([课程导入], [从城市地表温度缺测提出问题。]),
  ([数据表征], [区分数据表示，建立时空样本。]),
  ([建模与检验], [比较模型，检验对新街区的表现。]),
  ([课堂实践], [复现重建实验并讨论局限。]),
  ([内容组织], [组织概念、处理清单与并列观测。]),
  ([关系表达], [呈现对比、流程、层级、汇聚与方法选择。]),
), heading: [课程提纲])

= 课程导入

== 如何填补城市地表温度缺测？

#slide-columns(
  card.with([读图], [#image("../Resources/assets/class-heat.png", width: 100%)#parbreak()合成地表温度栅格示意]),
  [#card([讨论], [一景夏季卫星影像受云遮挡，怎样利用同日的植被、地形与气象信息，估计城市中看不见的地表温度？], tone: "secondary")
   #card([提示], [相邻像元的温度往往相近。把它们随机分到训练集和测试集中，得到的误差能代表模型在新街区的表现吗？], tone: "neutral")],
)

== 这节课结束后，你能做什么？

+ 区分点、栅格、轨迹与网络所表达的时空信息。
+ 把不同空间范围和时间频率的观测组织成建模样本。
+ 比较均值基线与随机森林，并用独立街区评估结果。

#card([贯穿案例], [在一张城市夏季地表温度图中，人工遮盖一部分有效像元，再检验模型能否把它们重建出来。], tone: "secondary")

= 数据表征

== 同一个城市，可以怎样表示？

#slide-columns(
  card.with([点数据], [气象站有固定位置，每次观测附带时间与气温。]),
  card.with([栅格数据], [遥感影像按像元记录地表状态，多期影像可构成时间序列。], tone: "secondary"),
)

#slide-columns(
  card.with([轨迹数据], [连续位置和时间组成路径，可用来描述车辆或人的移动。], tone: "neutral"),
  card.with([网络数据], [道路交叉口是节点，道路连接是边，能表达可达关系。], tone: "neutral"),
)


== 把数据组织成可训练的样本

#card([案例数据表], context {
  let header-fill = theme-color("primary-bg")
  table(
    columns: (1.05fr, 1fr, 1.2fr), inset: 12pt,
    fill: (_, row) => if row == 0 { header-fill } else { white },
    table.header([*数据来源*], [*变量*], [*在模型中的作用*]),
    [Landsat 地表温度], [有效像元温度], [训练与检验标签],
    [气象站], [近地面气温], [表征当天的天气条件],
    [地表与地形资料], [植被覆盖、高程], [提供空间特征],
    [影像质量波段], [云与无效像元], [建立有效观测掩膜],
  )
})

#card([一行样本代表什么？], [一个网格、一个观测时刻，以及匹配到这个位置和时刻的特征与标签。], tone: "neutral")

== 空间和时间都对齐了吗？

#slide-columns(
  card.with([空间匹配], [统一坐标系、范围和网格。重采样方式应符合变量类型，例如类别数据可用最近邻。]),
  card.with([时间匹配], [以影像过境时刻为参考匹配气象观测，记录允许的时间差。], tone: "secondary"),
)

#slide-columns(
  card.with([标签构建], [只从质量合格的卫星像元提取地表温度标签。气象站气温可作辅助输入。], tone: "neutral"),
  card.with([课堂提问], [气象站每小时观测一次，卫星在 10:37 过境，你会怎样匹配？], tone: "neutral"),
)


// 精确布局示例。此页位置可指定，页脚仍自动计数。
#slide([数据表征], title: [这是分类、重建还是预测？], section: "数据表征", context {
  tile(48pt, 105pt, 424pt, 177pt, [#label([当前类别], size: 26pt)#v(10pt)#sentence([识别影像中的地物类别。], size: 20pt)], fill: theme-color("primary-bg"))
  tile(488pt, 105pt, 424pt, 177pt, [#label([未来类别], size: 26pt)#v(10pt)#sentence([预警明天是否出现高温。], size: 20pt)], fill: theme-color("secondary-bg"))
  tile(48pt, 297pt, 424pt, 177pt, [#label([当前数值], size: 26pt)#v(10pt)#sentence([填补当天缺测的温度像元。], size: 20pt)], fill: theme-color("neutral-bg"))
  tile(488pt, 297pt, 424pt, 177pt, [#label([未来数值], size: 26pt)#v(10pt)#sentence([预测未来某天的地表温度。], size: 20pt)])
})

= 建模与检验

== 先建立基线，再比较 AI 模型

+ 确定待填补的日期、范围和目标变量。
+ 从有效像元中模拟缺测，先划分训练和测试，再拟合模型。
+ 用同一测试集比较同日均值与随机森林。

#card([同一把尺子], [两个模型使用同一批测试像元和同一误差指标。测试标签只用于最后的评估。], tone: "secondary")

== 为什么要整块留出一个街区？

#slide-columns(
  card.with([读图], [#image("../Resources/assets/class-split.png", width: 100%)#parbreak()合成示意。黄框标出留出的空间测试区。]),
  [#card([讨论], [把黄框内的像元留作测试。若周围像元高度相似，还可以留出缓冲带，拉开训练区和测试区。], tone: "secondary")
   #card([提示], [如果目的是迁移到新日期，就要整天留出，并按日期划分训练与测试。], tone: "neutral")],
)

== 两个模型各自学到了什么？

#slide-columns(
  card.with([同日均值基线], [仅计算当天训练区有效像元的平均地表温度，并用它填补测试像元。]),
  card.with([随机森林], [用植被、地形和匹配后的气象特征估计各像元的地表温度。], tone: "secondary"),
)

#slide-columns(
  card.with([可用性检查], [用于预测的变量，在云遮挡区域也应该能取得。可考虑其他日期或来源的植被信息。], tone: "neutral"),
  card.with([先问再算], [如果模型只有当天的气温作为输入，同一天内部哪些空间差异仍然难以预测？], tone: "neutral"),
)


== 用 MAE 衡量重建偏差

#card([平均绝对误差], [
  $ upright("MAE") = 1/n sum_(i=1)^n abs(y_i - hat(y)_i) $
  $y_i$ 是测试像元的观测温度，$hat(y)_i$ 是其估计值，$n$ 是测试像元数。
])

#card([算一算], [三个测试像元的绝对误差为 1、2、3 °C。它们的 MAE 为 2 °C。], tone: "secondary")

== 一个平均误差够用吗？

#slide-columns(
  card.with([总体误差], [报告 MAE 和测试样本数。若关心少量大误差，可同时报告 RMSE。]),
  card.with([空间异质性], [用相同色标绘制估计图和参考图，在误差图上寻找成片高估或低估。], tone: "secondary"),
)

#slide-columns(
  card.with([分组比较], [按建成区、绿地等地表类型分别计算误差，核对各组样本数。], tone: "neutral"),
  card.with([课堂问题], [当两个模型的 MAE 相近，哪一种更适合识别局地高温？需要查看什么证据？], tone: "neutral"),
)


== 把误差结论和验证设计放在一起读

#slide-columns(
  card.with([随机划分], [适合观察与已有样本相似的位置。相邻像元同时进入训练和测试，可能得到偏乐观的结果。]),
  card.with([空间留出], [检验对未见街区的迁移能力。留出区域越不同，任务越接近跨区域应用。], tone: "secondary"),
)

#slide-columns(
  card.with([时间留出], [检验模型能否应用到未见日期。预处理与调参也只能使用训练日期的数据。], tone: "neutral"),
  card.with([讨论], [你的实际任务是哪一种？先选验证方案，再解释分数。], tone: "neutral"),
)


== 如何识别数据泄漏？

+ 训练与测试应先划分，标准化、筛选特征和调参使用训练数据。
+ 检查输入是否直接或间接含有被遮盖的真实温度。
+ 按应用场景选择空间或时间划分，并记录样本分组。

#card([自检], [如果随机划分的误差远低于空间留出，你能区分模型能力与样本相似性的贡献吗？], tone: "secondary")

= 课堂实践

== 课堂讨论 | 模型何时失效？

#slide-columns(
  card.with([遮挡范围变大], [训练只见过零散缺测，测试却是连续云区。你会怎样设计模拟遮挡实验？]),
  card.with([应用区域改变], [新城区的建筑密度和绿地比例与训练区不同，你需要怎样的证据来判断模型是否可用？], tone: "secondary"),
)

#slide-columns(
  card.with([小组任务], [选一个情景，提出合理的测试划分和与应用有关的误差指标。], tone: "neutral"),
  card.with([汇报], [说明你最想查看哪张图，以及这张图怎样帮助你作判断。], tone: "neutral"),
)


== 上机练习 | 完成一次缺测重建

+ 读取地表温度产品，依据质量波段筛选有效像元。
+ 选一个连续街区，将其中的有效像元暂作缺测值。
+ 使用同日训练区均值和随机森林分别重建，再用留出观测计算 MAE。
+ 绘制参考、重建和误差图，解释误差较大的区域。

#card([提交], [一份可运行的脚本、一张误差图和一段对实验划分及结果的说明。], tone: "secondary")

== 课后阅读 | 产品与验证

#card([USGS · Landsat Collection 2 地表温度产品], [查看波段、比例因子和质量信息。#parbreak()#link("https://www.usgs.gov/landsat-missions/landsat-collection-2-surface-temperature")[阅读原文]])

#card([Roberts 等 · 时空相关数据的交叉验证], [阅读空间与时间分组验证的适用场景。#parbreak()#link("https://doi.org/10.1111/ecog.02881")[阅读原文]], tone: "secondary")


== 带走三条原则

+ 定义好预测对象及其空间、时间范围，再整理数据。
+ 简单基线先行，保持划分和误差指标一致。
+ 按真实应用情景留出数据，检查平均误差与空间分布。

#card([课后思考], [如果只有有云观测，无法知道真正缺测区域的温度，你会怎样界定能够验证的结论？], tone: "secondary")

// 以下版式使用原生 Typst 图元和可编辑文本。
#let demo-icon(kind, color: "primary") = context {
  let color = if color == white { white } else { theme-color(color) }
  let stroke = 1.65pt + color
  box(width: 25pt, height: 25pt, {
    if kind == "pixels" {
      place(top + left, rect(width: 24pt, height: 24pt, stroke: stroke))
      for offset in (8pt, 16pt) {
        at(0pt, offset, line(length: 24pt, stroke: stroke))
        at(offset, 0pt, line(end: (0pt, 24pt), stroke: stroke))
      }
    } else if kind == "clock" {
      at(0pt, 0pt, circle(radius: 12pt, stroke: stroke))
      at(12pt, 4pt, line(end: (0pt, 8pt), stroke: stroke))
      at(12pt, 12pt, line(end: (5pt, 3pt), stroke: stroke))
    } else if kind == "station" {
      at(2pt, 1pt, curve(
        stroke: stroke, curve.move((10pt, 22pt)),
        curve.cubic((5pt, 15pt), (0pt, 12pt), (0pt, 8pt)),
        curve.cubic((0pt, -3pt), (20pt, -3pt), (20pt, 8pt)),
        curve.cubic((20pt, 12pt), (15pt, 16pt), (10pt, 22pt)),
      ))
      at(9pt, 6pt, circle(radius: 3pt, stroke: stroke))
    } else {
      at(2pt, 3pt, line(end: (0pt, 20pt), stroke: stroke))
      at(2pt, 23pt, line(length: 21pt, stroke: stroke))
      at(5pt, 5pt, curve(
        stroke: stroke, curve.move((0pt, 15pt)),
        curve.line((5pt, 8pt)), curve.line((10pt, 11pt)), curve.line((17pt, 1pt)),
      ))
    }
  })
}

#let demo-temperatures(missing) = context {
  let blue = theme-color("primary")
  let colors = (blue.lighten(76%), blue.lighten(55%), blue.lighten(40%))
  let values = (0, 0, 0, 1, 0, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2)
  grid(columns: (19pt,) * 4, gutter: 2pt, ..values.enumerate().map(((i, value)) => {
    let unobserved = missing and i in (5, 6, 9)
    if unobserved {
      box(width: 19pt, height: 19pt, {
        at(0pt, 0pt, rect(width: 19pt, height: 19pt, radius: 2.5pt, fill: white, stroke: .8pt + theme-color("rule")))
        at(4pt, 4pt, line(end: (11pt, 11pt), stroke: .8pt + theme-color("rule")))
        at(4pt, 15pt, line(end: (11pt, -11pt), stroke: .8pt + theme-color("rule")))
      })
    } else {
      rect(width: 19pt, height: 19pt, radius: 2.5pt, fill: colors.at(value), stroke: none)
    }
  }))
}

#let reconstruction-diagram = {
  grid(
    columns: (93pt, 51pt, 93pt), align: center + horizon,
    demo-temperatures(true),
    label([→], size: 26pt),
    demo-temperatures(false),
    label([有缺测], size: 15pt, weight: "regular"),
    [],
    label([重建后], size: 15pt, weight: "regular"),
    row-gutter: 12pt,
  )
}

= 内容组织

== 缺测重建的定义

#title-content(
  [从有限观测推断缺测值],
  [云覆盖会使热红外影像出现连续空缺。可以结合相邻日期和周边像元的观测，估计缺测位置在卫星过境时刻的地表温度。],
  subtitle: [时空缺测重建],
  sidebar: reconstruction-diagram,
  highlights: [*课堂任务*  在有观测的区域模拟缺测，再用留出的观测检验重建结果。],
  inset: 28pt,
)

== 数据预处理清单

#grouped-list(
  (title: [空间与时间对齐], body: [把各数据源匹配到待重建的网格与过境时刻。],
    items: ([坐标参考系与像元大小], [观测日期与时间间隔])),
  (title: [质量筛选与标记], body: [保留符合质量要求的观测，并单独标注缺测位置。],
    items: ([云和无效像元掩膜], [缺测比例与空间分布])),
  (title: [训练与测试划分], body: [划分验证数据后再拟合模型和调参。],
    items: ([按连续时段留出], [按完整街区留出])),
  gap: 15pt,
  inset: 19pt,
)

== 三类观测怎样互补？

#parallel-cards(
  (title: [遥感影像], icon: demo-icon("pixels"),
    body: [热红外影像提供无云像元的地表温度，多光谱影像补充植被和地表覆盖信息。]),
  (title: [地面站点], icon: demo-icon("station", color: "secondary"),
    body: [气象站提供固定地点的近地面气温与天气背景。能否作为验证依据取决于观测量是否与待验证变量一致。]),
  (title: [气象序列], icon: demo-icon("clock", color: "dark"),
    body: [逐日天气资料描述相邻时段的气象变化，辅助解释地表温度随时间的波动。]),
  gap: 17pt,
  inset: 28pt,
)

= 关系表达

== 随机留出与空间留出

#side-by-side-comparison(
  ([划分单位], [检验问题], [适用任务]),
  (title: [随机留出], items: (
    [从研究区已有观测中随机抽取像元。],
    [模型能否补全与训练位置相近的缺测？],
    [补全同一区域的零散空缺。],
  )),
  (title: [空间留出], items: (
    [留出完整街区或空间块作为测试区。],
    [模型能否推广到训练阶段未见的区域？],
    [评估区域迁移表现，识别地表类型差异。],
  )),
  inset: 25pt,
)

== 缺测重建工作流程

#stepwise-process(
  (title: [整理观测], icon: demo-icon("station"),
    body: [统一时空尺度，利用质量波段标记无效像元。]),
  (title: [构建特征], icon: demo-icon("pixels"),
    body: [汇总邻域信息、地表覆盖和邻近日期观测。]),
  (title: [训练模型], icon: demo-icon("chart"),
    body: [只用训练区拟合输入特征与地表温度的关系。]),
  (title: [评估结果], icon: demo-icon("clock"),
    body: [用独立留出的样本计算误差并绘制误差图。]),
  gap: 12pt,
  inset: 26pt,
)

== 训练输入如何组织？

#hierarchy-tree(
  [训练输入],
  (title: [遥感观测], children: ([热红外亮温], [多光谱反射率])),
  (title: [辅助数据], children: ([土地覆盖], [气象再分析])),
  gap: 27pt,
  inset: 34pt,
)

== 怎样汇聚时空信息？

#inputs-to-outcome(
  (
    (title: [空间信息], icon: demo-icon("pixels"),
      body: [用邻域温度和地表覆盖特征刻画街区内部的热环境差异。]),
    (title: [时间信息], icon: demo-icon("clock", color: "secondary"),
      body: [用相邻日期的可用影像和天气记录刻画温度变化。]),
  ),
  (title: [地表温度重建], icon: demo-icon("chart", color: white),
    body: [把时空特征输入同一模型，估计目标日期的缺测像元。]),
  gap: 23pt,
  inset: 29pt,
)

== 按缺测特征选择方法

#two-axis-matrix(
  ([短时缺测], [长时缺测]),
  ([零散缺测], [连续缺测]),
  (
    (title: [局部插值], body: [利用缺测像元周围的同日有效观测估计温度。]),
    (title: [多源融合], body: [引入邻近日期的影像或同期其他传感器的观测。]),
    (title: [时序建模], body: [利用长期观测序列刻画季节变化与趋势。]),
    (title: [联合约束], body: [同时引入空间地表特征和时间先验，并报告重建不确定性。], fill: palette.gray-bg),
  ),
  inset: 26pt,
)

== 标题带高度对照

#let heading-example = [时空缺测重建]
#let body-example = [用同样的主标题和正文，观察标题带的高度。]
#grid(
  columns: (1fr, 1fr, 1fr), column-gutter: 15pt, align: center + top,
  [#label[省略副标题] #v(15pt) #title-content(heading-example, body-example, inset: 18pt)],
  [#label[传入空副标题] #v(15pt) #title-content(heading-example, body-example, subtitle: [], inset: 18pt)],
  [#label[填写副标题] #v(15pt) #title-content(heading-example, body-example, subtitle: [核心概念], inset: 18pt)],
)

#closing-slide(
  [感谢参与], [欢迎提问与讨论],
  [联系 / #link("mailto:tanzhenyu@nwu.edu.cn")[#("tanzhenyu@nwu.edu.cn")]],
  photo: image("../Resources/assets/closing.png", width: 450pt, height: 362pt),
)
