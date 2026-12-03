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
), heading: [课程提纲])

= 课程导入

== 如何填补城市地表温度缺测？

#slide-columns(
  card([读图], [#image("../Resources/assets/class-heat.png", width: 100%)#parbreak()合成地表温度栅格示意]),
  [#card([讨论], [一景夏季卫星影像受云遮挡，怎样利用同日的植被、地形与气象信息，估计城市中看不见的地表温度？], fill: palette.green-bg)
   #card([提示], [相邻像元的温度往往相近。把它们随机分到训练集和测试集中，得到的误差能代表模型在新街区的表现吗？], fill: palette.gold-bg)],
)

== 这节课结束后，你能做什么？

+ 区分点、栅格、轨迹与网络所表达的时空信息。
+ 把不同空间范围和时间频率的观测组织成建模样本。
+ 比较均值基线与随机森林，并用独立街区评估结果。

#card([贯穿案例], [在一张城市夏季地表温度图中，人工遮盖一部分有效像元，再检验模型能否把它们重建出来。], fill: palette.green-bg)

= 数据表征

== 同一个城市，可以怎样表示？

#slide-columns(
  card([点数据], [气象站有固定位置，每次观测附带时间与气温。]),
  card([栅格数据], [遥感影像按像元记录地表状态，多期影像可构成时间序列。], fill: palette.green-bg),
)

#slide-columns(
  card([轨迹数据], [连续位置和时间组成路径，可用来描述车辆或人的移动。], fill: palette.gold-bg),
  card([网络数据], [道路交叉口是节点，道路连接是边，能表达可达关系。], fill: palette.gray-bg),
)


== 把数据组织成可训练的样本

#card([案例数据表], [
  #table(
    columns: (1.05fr, 1fr, 1.2fr), inset: 12pt,
    fill: (_, row) => if row == 0 { palette.blue-bg } else { white },
    table.header([*数据来源*], [*变量*], [*在模型中的作用*]),
    [Landsat 地表温度], [有效像元温度], [训练与检验标签],
    [气象站], [近地面气温], [表征当天的天气条件],
    [地表与地形资料], [植被覆盖、高程], [提供空间特征],
    [影像质量波段], [云与无效像元], [建立有效观测掩膜],
  )
])

#card([一行样本代表什么？], [一个网格、一个观测时刻，以及匹配到这个位置和时刻的特征与标签。], fill: palette.gold-bg)

== 空间和时间都对齐了吗？

#slide-columns(
  card([空间匹配], [统一坐标系、范围和网格。重采样方式应符合变量类型，例如类别数据可用最近邻。]),
  card([时间匹配], [以影像过境时刻为参考匹配气象观测，记录允许的时间差。], fill: palette.green-bg),
)

#slide-columns(
  card([标签构建], [只从质量合格的卫星像元提取地表温度标签。气象站气温可作辅助输入。], fill: palette.gold-bg),
  card([课堂提问], [气象站每小时观测一次，卫星在 10:37 过境，你会怎样匹配？], fill: palette.gray-bg),
)


// 精确布局示例。此页位置可指定，页脚仍自动计数。
#slide([数据表征], title: [这是分类、重建还是预测？], section: "数据表征", {
  tile(48pt, 105pt, 424pt, 177pt, [#label([当前类别], size: 26pt)#v(10pt)#sentence([识别影像中的地物类别。], size: 20pt)], fill: palette.blue-bg)
  tile(488pt, 105pt, 424pt, 177pt, [#label([未来类别], size: 26pt)#v(10pt)#sentence([预警明天是否出现高温。], size: 20pt)], fill: palette.green-bg)
  tile(48pt, 297pt, 424pt, 177pt, [#label([当前数值], size: 26pt)#v(10pt)#sentence([填补当天缺测的温度像元。], size: 20pt)], fill: palette.gold-bg)
  tile(488pt, 297pt, 424pt, 177pt, [#label([未来数值], size: 26pt)#v(10pt)#sentence([预测未来某天的地表温度。], size: 20pt)])
})

= 建模与检验

== 先建立基线，再比较 AI 模型

+ 确定待填补的日期、范围和目标变量。
+ 从有效像元中模拟缺测，先划分训练和测试，再拟合模型。
+ 用同一测试集比较同日均值与随机森林。

#card([同一把尺子], [两个模型使用同一批测试像元和同一误差指标。测试标签只用于最后的评估。], fill: palette.green-bg)

== 为什么要整块留出一个街区？

#slide-columns(
  card([读图], [#image("../Resources/assets/class-split.png", width: 100%)#parbreak()合成示意。黄框标出留出的空间测试区。]),
  [#card([讨论], [把黄框内的像元留作测试。若周围像元高度相似，还可以留出缓冲带，拉开训练区和测试区。], fill: palette.green-bg)
   #card([提示], [如果目的是迁移到新日期，就要整天留出，并按日期划分训练与测试。], fill: palette.gold-bg)],
)

== 两个模型各自学到了什么？

#slide-columns(
  card([同日均值基线], [仅计算当天训练区有效像元的平均地表温度，并用它填补测试像元。]),
  card([随机森林], [用植被、地形和匹配后的气象特征估计各像元的地表温度。], fill: palette.green-bg),
)

#slide-columns(
  card([可用性检查], [用于预测的变量，在云遮挡区域也应该能取得。可考虑其他日期或来源的植被信息。], fill: palette.gold-bg),
  card([先问再算], [如果模型只有当天的气温作为输入，同一天内部哪些空间差异仍然难以预测？], fill: palette.gray-bg),
)


== 用 MAE 衡量重建偏差

#card([平均绝对误差], [
  $ upright("MAE") = 1/n sum_(i=1)^n abs(y_i - hat(y)_i) $
  $y_i$ 是测试像元的观测温度，$hat(y)_i$ 是其估计值，$n$ 是测试像元数。
])

#card([算一算], [三个测试像元的绝对误差为 1、2、3 °C。它们的 MAE 为 2 °C。], fill: palette.green-bg)

== 一个平均误差够用吗？

#slide-columns(
  card([总体误差], [报告 MAE 和测试样本数。若关心少量大误差，可同时报告 RMSE。]),
  card([空间异质性], [用相同色标绘制估计图和参考图，在误差图上寻找成片高估或低估。], fill: palette.green-bg),
)

#slide-columns(
  card([分组比较], [按建成区、绿地等地表类型分别计算误差，核对各组样本数。], fill: palette.gold-bg),
  card([课堂问题], [当两个模型的 MAE 相近，哪一种更适合识别局地高温？需要查看什么证据？], fill: palette.gray-bg),
)


== 把误差结论和验证设计放在一起读

#slide-columns(
  card([随机划分], [适合观察与已有样本相似的位置。相邻像元同时进入训练和测试，可能得到偏乐观的结果。]),
  card([空间留出], [检验对未见街区的迁移能力。留出区域越不同，任务越接近跨区域应用。], fill: palette.green-bg),
)

#slide-columns(
  card([时间留出], [检验模型能否应用到未见日期。预处理与调参也只能使用训练日期的数据。], fill: palette.gold-bg),
  card([讨论], [你的实际任务是哪一种？先选验证方案，再解释分数。], fill: palette.gray-bg),
)


== 如何识别数据泄漏？

+ 训练与测试应先划分，标准化、筛选特征和调参使用训练数据。
+ 检查输入是否直接或间接含有被遮盖的真实温度。
+ 按应用场景选择空间或时间划分，并记录样本分组。

#card([自检], [如果随机划分的误差远低于空间留出，你能区分模型能力与样本相似性的贡献吗？], fill: palette.green-bg)

= 课堂实践

== 课堂讨论 | 模型何时失效？

#slide-columns(
  card([遮挡范围变大], [训练只见过零散缺测，测试却是连续云区。你会怎样设计模拟遮挡实验？]),
  card([应用区域改变], [新城区的建筑密度和绿地比例与训练区不同，你需要怎样的证据来判断模型是否可用？], fill: palette.green-bg),
)

#slide-columns(
  card([小组任务], [选一个情景，提出合理的测试划分和与应用有关的误差指标。], fill: palette.gold-bg),
  card([汇报], [说明你最想查看哪张图，以及这张图怎样帮助你作判断。], fill: palette.gray-bg),
)


== 上机练习 | 完成一次缺测重建

+ 读取地表温度产品，依据质量波段筛选有效像元。
+ 选一个连续街区，将其中的有效像元暂作缺测值。
+ 使用同日训练区均值和随机森林分别重建，再用留出观测计算 MAE。
+ 绘制参考、重建和误差图，解释误差较大的区域。

#card([提交], [一份可运行的脚本、一张误差图和一段对实验划分及结果的说明。], fill: palette.green-bg)

== 课后阅读 | 产品与验证

#card([USGS · Landsat Collection 2 地表温度产品], [查看波段、比例因子和质量信息。#parbreak()#link("https://www.usgs.gov/landsat-missions/landsat-collection-2-surface-temperature")[阅读原文]])

#card([Roberts 等 · 时空相关数据的交叉验证], [阅读空间与时间分组验证的适用场景。#parbreak()#link("https://doi.org/10.1111/ecog.02881")[阅读原文]], fill: palette.green-bg)


== 带走三条原则

+ 定义好预测对象及其空间、时间范围，再整理数据。
+ 简单基线先行，保持划分和误差指标一致。
+ 按真实应用情景留出数据，检查平均误差与空间分布。

#card([课后思考], [如果只有有云观测，无法知道真正缺测区域的温度，你会怎样界定能够验证的结论？], fill: palette.green-bg)

#closing-slide(
  [感谢参与], [欢迎提问与讨论],
  [联系 / #link("mailto:tanzhenyu@nwu.edu.cn")[#("tanzhenyu@nwu.edu.cn")]],
  photo: image("../Resources/assets/closing.png", width: 450pt, height: 362pt),
)
