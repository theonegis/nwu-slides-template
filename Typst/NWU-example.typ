#import "nwu.typ": *

#let sections = ("研究背景", "数据与方法", "结果分析", "结论与展望")
#let presenter = "谭振宇"
#let team = "AquaSenseRS（遥感水环境智能感知课题组）"
#let email = "tanzhenyu@nwu.edu.cn"
#show: deck.with(
  sections: sections,
  config-info(title: [干旱区湖泊水量与盐度], author: presenter),
)

#let (background, methods, results, conclusions) = sections
#let fills = (palette.blue-bg, palette.green-bg, palette.gold-bg, palette.gray-bg)
#let accents = (palette.blue, palette.green, palette.gold, palette.muted)
#let art(name, width, height: auto, fit: "contain") = {
  image("../Resources/assets/" + name, width: width, height: height, fit: fit)
}
#let small-art = ("shoreline.png", "basin.png", "salinity.png")

#cover-slide(
  [干旱区湖泊水量与盐度],
  [多源遥感重建与气候响应],
  [报告人 / #presenter#linebreak()#team],
  date: [2026.11.29 / 西安],
  photo: art("cover.jpg", 960pt, height: 540pt, fit: "cover"),
)

#agenda-slide((
  ([研究背景], [水量与盐度的协同观测]),
  ([数据与方法], [观测约束、重建流程与误差传播]),
  ([结果分析], [水盐协同变化及其气候解释]),
  ([结论与展望], [适用条件、局限与区域推广]),
))

#slide([研究问题], section: background, {
  at(48pt, 57pt, panel(416pt, 436pt, fill: palette.blue-bg))
  field(48pt, 128pt, 416pt, 44pt, label([01 / 研究背景], size: 19pt, fill: palette.blue))
  field(48pt, 186pt, 416pt, 112pt, [
    #label([水量变化如何], size: 42pt)
    #linebreak()
    #label([重塑湖泊盐度？], size: 44pt, fill: palette.blue)
  ])
  field(76pt, 318pt, 360pt, 39pt,
    label([共同解释水量变化与盐分积累。], size: 19pt, weight: "regular", fill: palette.muted))
  graphic(480pt, 57pt, 432pt, 436pt, art("contours.png", 432pt, height: 436pt, fit: "cover"))
})

#slide([研究路线], section: methods, title: [多源遥感联合重建湖泊水量与盐度], {
  let steps = ([历史岸线提取], [湖泊水量重建], [盐度时序反演])
  for (i, step) in steps.enumerate() {
    let y = 92pt + i * 136pt
    at(48pt, y, panel(249pt, 126pt, fill: fills.at(i)))
    graphic(61pt, y, 80pt, 126pt, art(small-art.at(i), 76pt))
    field(145pt, y, 134pt, 126pt, label(step, size: 20pt, fill: accents.at(i)))
  }
  at(313pt, 92pt, panel(599pt, 398pt))
  graphic(337pt, 105pt, 554pt, 346pt, art("layered.png", 532pt, height: 346pt))
  field(580pt, 451pt, 303pt, 30pt,
    label([多源遥感重建示意], size: 16pt, fill: palette.muted, weight: "regular"),
    alignment: right + horizon)
})

#slide([数据来源], section: methods, title: [三类遥感观测分别约束湖泊重建的关键变量], {
  let items = (
    ([光学影像], [约束湖泊边界], [从多时相水体掩膜提取岸线。]),
    ([卫星测高], [约束水位与湖盆几何], [用水位与湖盆地形建立面积–水位关系。]),
    ([地面采样与光谱], [约束盐度反演], [用同步样本拟合光谱与盐度关系，再开展独立验证。]),
  )
  for (i, (name, purpose, detail)) in items.enumerate() {
    let x = 48pt + 293pt * i
    at(x, 92pt, panel(278pt, 398pt, fill: fills.at(i)))
    graphic(x + 16pt, 129pt, 246pt, 142pt, art(small-art.at(i), 235pt))
    field(x, 292pt, 278pt, 46pt, label(name, size: 26pt))
    field(x, 338pt, 278pt, 31pt, label(purpose, size: 18pt, fill: accents.at(i)))
    note(x + 20pt, 374pt, 238pt, 72pt, detail, size: 18pt)
  }
})

#slide([重建框架], section: methods, title: [从观测输入到联合重建的三层结构], {
  let layers = (
    ([观测层], [历史岸线], [测高水位], [盐度样本]),
    ([表征层], [几何关系], [水量序列], [盐度序列]),
    ([输出层], [水盐协同轨迹], [气候敏感性], [不确定性范围]),
  )
  for (i, layer) in layers.enumerate() {
    let y = 92pt + 123pt * i
    tile(48pt, y, 149pt, 90pt, label(layer.first(), size: 25pt, fill: accents.at(i)), fill: fills.at(i))
    for (j, item) in layer.slice(1).enumerate() {
      tile(209pt + 238pt * j, y, 226pt, 90pt, label(item, weight: "regular"))
    }
    if i < 2 { arrow(521pt, y + 89pt, 75pt, 36pt, direction: [↓]) }
  }
  note(48pt, 449pt, 864pt, 52pt, [观测经时空配准后进入统一框架，重建结果随不确定性一并输出。], size: 17pt)
})

#slide([水盐变化类型], section: results, title: [用水量与盐度变化的方向划分协同类型], {
  note(48pt, 88pt, 100pt, 30pt, [盐度变化], size: 16pt)
  let items = (
    ([水量减少 · 盐度升高], [检验蒸发与浓缩作用], 0),
    ([水量增加 · 盐度升高], [检验盐分输入与交换], 2),
    ([水量减少 · 盐度降低], [检验排盐与淡水补给], 1),
    ([水量增加 · 盐度降低], [检验淡水稀释与补给], 3),
  )
  for (i, (type-name, detail, tone)) in items.enumerate() {
    let x = 123pt + 402pt * calc.rem(i, 2)
    let y = 119pt + 155pt * calc.floor(i / 2)
    at(x, y, panel(387pt, 141pt, fill: fills.at(tone)))
    field(x, y + 23pt, 387pt, 52pt, label(type-name, size: 23pt))
    field(x, y + 73pt, 387pt, 37pt, label(detail, size: 18pt, fill: accents.at(tone), weight: "regular"))
  }
  field(48pt, 119pt, 65pt, 141pt, label([升高], size: 18pt, fill: palette.blue))
  field(48pt, 274pt, 65pt, 141pt, label([降低], size: 18pt, fill: palette.blue))
  field(265pt, 415pt, 100pt, 45pt, label([减少], size: 18pt, fill: palette.blue))
  field(459pt, 415pt, 115pt, 45pt, label([水量变化], size: 17pt, fill: palette.muted, weight: "regular"))
  field(668pt, 415pt, 100pt, 45pt, label([增加], size: 18pt, fill: palette.blue))
  note(48pt, 461pt, 864pt, 37pt, [四象限表示变化方向。框内列出各情景可检验的过程。], size: 16pt)
})

#slide([分析流程], section: results, title: [从水盐变化识别到驱动解释], {
  let items = (
    ([提取趋势], [分别估计水量与盐度的变化方向。]),
    ([划分类型], [基于双指标变化方向识别水盐类型。]),
    ([比较驱动], [比较气候、水文与人类活动指标。]),
    ([检验稳健性], [评估时段、阈值和观测误差的影响。]),
  )
  for (i, (name, description)) in items.enumerate() {
    let x = 48pt + i * 222pt
    at(x, 92pt, panel(198pt, 307pt, fill: fills.at(i)))
    field(x, 115pt, 198pt, 74pt, label(count-label(i + 1), size: 32pt, fill: accents.at(i)))
    field(x, 189pt, 198pt, 66pt, label(name, size: 25pt))
    note(x + 17pt, 248pt, 164pt, 72pt, description, size: 18pt)
    if i < 3 { arrow(x + 198pt, 189pt, 24pt, 66pt) }
  }
  tile(48pt, 414pt, 864pt, 76pt,
    label([输出各类湖泊的代表性轨迹、候选驱动及其证据强度。], size: 19pt, fill: palette.blue),
    fill: palette.blue-bg, alignment: left + horizon)
})

#slide([岸线与湖盆], section: results, title: [岸线位置与湖盆坡度共同影响水量变化], {
  graphic(48pt, 92pt, 476pt, 369pt, art("contours-wide.png", 476pt, height: 369pt, fit: "cover"))
  let items = (
    ([岸线位置], [对比实线与虚线，识别湖泊边界变化。]),
    ([湖盆梯度], [由湖盆等深线判断面积变化如何传递到水量。]),
  )
  for (i, (name, description)) in items.enumerate() {
    let y = 92pt + i * 204pt
    at(541pt, y, panel(371pt, 194pt, fill: fills.at(i)))
    field(541pt, y + 22pt, 371pt, 54pt, label(name, size: 24pt, fill: accents.at(i)))
    note(568pt, y + 81pt, 317pt, 69pt, description, size: 20pt)
  }
  note(48pt, 463pt, 476pt, 33pt, [图 1　代表性湖泊岸线与湖盆示意], size: 16pt)
})

#slide([空间变量对照], section: results, title: [同一湖泊的岸线、地形与盐度场], {
  let items = (([(a)], [历史与现状岸线]), ([(b)], [湖盆等深线]), ([(c)], [相对盐度场]))
  for (i, (figure-id, name)) in items.enumerate() {
    let x = 48pt + 293pt * i
    at(x, 92pt, panel(278pt, 372pt, fill: fills.at(i)))
    field(x, 102pt, 278pt, 39pt, label(figure-id, size: 22pt, fill: accents.at(i)))
    graphic(x + 13pt, 147pt, 252pt, 218pt, art(small-art.at(i), 239pt))
    field(x, 369pt, 278pt, 72pt, label(name, size: 24pt))
  }
  note(48pt, 469pt, 864pt, 29pt, [图 2　同一湖泊轮廓下的三类变量示意。正式制图时统一投影、比例尺与子图范围。], size: 16pt)
})

#slide([时间序列], section: results, title: [水量变化轨迹与估计不确定性], {
  at(48pt, 92pt, panel(536pt, 398pt))
  note(69pt, 102pt, 287pt, 36pt, [相对水量], size: 17pt)
  for i in range(5) {
    rule(77pt, 178pt + i * 51pt, 479pt, color: rgb("#BCD0E5"))
  }
  at(77pt, 156pt, line(start: (0pt, 0pt), end: (0pt, 256pt), stroke: .9pt + palette.muted))
  rule(77pt, 412pt, 479pt, color: palette.muted)
  at(82pt, 203pt, curve(
    fill: rgb("#BEDBFA"),
    curve.move((0pt, 125pt)),
    curve.cubic((42pt, 129pt), (64pt, 87pt), (121pt, 103pt)),
    curve.cubic((165pt, 115pt), (196pt, 117pt), (241pt, 84pt)),
    curve.cubic((290pt, 48pt), (314pt, 85pt), (353pt, 39pt)),
    curve.cubic((388pt, 3pt), (425pt, -6pt), (471pt, 17pt)),
    curve.line((471pt, 61pt)),
    curve.cubic((424pt, 38pt), (391pt, 69pt), (353pt, 82pt)),
    curve.cubic((315pt, 122pt), (278pt, 93pt), (241pt, 127pt)),
    curve.cubic((196pt, 156pt), (167pt, 156pt), (121pt, 144pt)),
    curve.cubic((66pt, 126pt), (43pt, 171pt), (0pt, 166pt)),
    curve.line((0pt, 125pt)),
  ))
  at(82pt, 227pt, curve(
    stroke: 3pt + palette.bright,
    curve.move((0pt, 118pt)),
    curve.cubic((42pt, 123pt), (66pt, 81pt), (121pt, 97pt)),
    curve.cubic((166pt, 109pt), (199pt, 111pt), (241pt, 80pt)),
    curve.cubic((285pt, 47pt), (315pt, 80pt), (353pt, 40pt)),
    curve.cubic((389pt, 6pt), (427pt, -4pt), (471pt, 13pt)),
  ))
  note(69pt, 444pt, 360pt, 42pt, [示意曲线，未使用实测数据。], size: 16pt)
  field(491pt, 444pt, 64pt, 42pt, label([时间], size: 16pt, fill: palette.muted, weight: "regular"),
    alignment: right + horizon)
  let notes = (
    ([先看长期趋势], [估计轨迹总体上升，后段增速趋缓。], [实线 · 估计轨迹], 1),
    ([再看不确定性], [短期起伏未必改变长期趋势。阴影越宽，估计越不确定。], [阴影 · 不确定性带], 2),
  )
  for (i, (heading, detail, legend, tone)) in notes.enumerate() {
    let y = 92pt + 205pt * i
    at(600pt, y, panel(312pt, 193pt, fill: fills.at(tone)))
    field(600pt, y + 8pt, 312pt, 47pt, label(heading, size: 25pt, fill: accents.at(tone)))
    note(623pt, y + 55pt, 266pt, 58pt, detail, size: 19pt)
    if i == 0 { rule(623pt, y + 159pt, 28pt, color: palette.bright, thickness: 3pt) }
    else { at(623pt, y + 151pt, panel(28pt, 13pt, fill: rgb("#BEDBFA"), radius: 2pt)) }
    field(663pt, y + 137pt, 223pt, 40pt, label(legend, size: 17pt, fill: accents.at(tone)),
      alignment: left + horizon)
  }
})

#slide([数据与变量], section: results, title: [主要数据来源与重建用途], {
  let cells = (
    ([数据类型], [核心变量], [空间表达], [主要用途]),
    ([多时相光学影像], [水体边界], [影像栅格], [提取历史岸线]),
    ([卫星测高], [水位], [沿轨点或湖泊水位], [约束湖量变化]),
    ([现场采样], [盐度], [站点], [反演与验证]),
    ([再分析资料], [降水与蒸发], [气象栅格], [解释气候响应]),
  )
  for (i, row) in cells.enumerate() {
    let y = 92pt + 74pt * i
    at(48pt, y, panel(864pt, 74pt,
      fill: if i == 0 { palette.blue } else if calc.rem(i, 2) == 0 { palette.blue-bg } else { palette.gray-bg },
      radius: if i == 0 { 12pt } else { 0pt }))
    for (j, item) in row.enumerate() {
      field(48pt + j * 216pt, y, 216pt, 74pt,
        label(item, size: 18pt, fill: if i == 0 { white } else { palette.ink },
          weight: if i == 0 or j == 0 { "bold" } else { "regular" }))
    }
  }
  note(48pt, 466pt, 864pt, 34pt, [表 1　观测变量与重建环节的对应关系。], size: 16pt)
})

#slide([方案比较], section: results, title: [逐变量重建与水盐联合表征], {
  let comparison = (
    ([逐变量重建], 3, (
      [分别使用各变量对应的观测数据。],
      [输出独立的水量或盐度时间序列。],
      [适合单变量趋势分析与质量检查。],
    )),
    ([水盐联合表征], 1, (
      [使用对齐后的水量与盐度序列。],
      [输出联合变化轨迹与变化类型。],
      [适合识别同步变化与水盐错配。],
    )),
  )
  let rows = ([输入], [输出], [适用])
  for (i, (heading, tone, items)) in comparison.enumerate() {
    let x = 48pt + 440pt * i
    at(x, 92pt, panel(424pt, 398pt, fill: fills.at(tone)))
    field(x, 102pt, 424pt, 50pt, label(heading, size: 28pt, fill: accents.at(tone)))
    for (j, detail) in items.enumerate() {
      let y = 174pt + 100pt * j
      rule(x + 22pt, y, 380pt)
      field(x + 19pt, y + 6pt, 67pt, 74pt, label(rows.at(j), size: 19pt, fill: accents.at(tone)))
      note(x + 90pt, y + 6pt, 310pt, 74pt, detail, size: 18pt, fill: palette.ink)
    }
  }
})

#slide([水量估算], section: results, title: [用面积–水位关系估算水量变化], {
  at(48pt, 92pt, panel(513pt, 398pt, fill: palette.blue-bg))
  field(48pt, 108pt, 513pt, 46pt, label([水量变化的积分表达], size: 25pt))
  field(65pt, 179pt, 479pt, 144pt, text(size: 45pt, fill: palette.blue)[
    $ Delta V = integral_(h_1)^(h_2) A(h) dif h $
  ])
  note(73pt, 350pt, 463pt, 105pt,
    [在两个水位之间，对湖泊面积随高程的变化积分。], size: 18pt)
  at(578pt, 92pt, panel(334pt, 398pt))
  field(578pt, 107pt, 334pt, 48pt, label([符号释义], size: 25pt))
  let definitions = (
    ([$Delta V$], [水量变化]),
    ([$h_1$, $h_2$], [两期湖泊水位]),
    ([$A(h)$], [水位为 h 时的湖泊面积]),
  )
  for (i, (symbol, detail)) in definitions.enumerate() {
    let y = 174pt + i * 100pt
    rule(601pt, y, 288pt)
    field(603pt, y + 8pt, 65pt, 76pt, label(symbol, size: 22pt, fill: palette.blue))
    note(687pt, y + 8pt, 191pt, 76pt, detail, size: 17pt)
  }
})

#slide([主要结论], section: conclusions, title: [湖泊水量与盐度变化需要协同解释], {
  at(48pt, 92pt, panel(360pt, 398pt, fill: palette.blue))
  field(74pt, 183pt, 311pt, 123pt, [
    #label([岸线、水位和盐度], size: 32pt, fill: white)
    #linebreak()
    #label([需要协同解释], size: 32pt, fill: white)
  ], alignment: left + horizon)
  note(74pt, 302pt, 307pt, 100pt, [同一湖泊的几何变化与水盐过程相互关联。],
    size: 20pt, fill: rgb("#DAE9FD"))
  let items = (
    ([岸线约束面积变化], [从同一时空基准提取历年水体范围。]),
    ([水位约束水量重建], [结合水位和几何关系估计水量变化。]),
    ([盐度提供水质视角], [用样本检验盐度变化及其与水量的关系。]),
  )
  for (i, (heading, description)) in items.enumerate() {
    let y = 92pt + 136pt * i
    at(424pt, y, panel(488pt, 126pt, fill: fills.at(i)))
    field(438pt, y + 14pt, 55pt, 47pt, label(count-label(i + 1), size: 26pt, fill: accents.at(i)))
    field(505pt, y + 14pt, 390pt, 47pt, label(heading, size: 22pt), alignment: left + horizon)
    note(505pt, y + 63pt, 382pt, 48pt, description, size: 17pt)
  }
})

#slide([局限与展望], section: conclusions, title: [当前局限与下一步工作], {
  tile(48pt, 92pt, 408pt, 63pt, label([当前局限], size: 26pt, fill: palette.gold), fill: palette.gold-bg)
  tile(504pt, 92pt, 408pt, 63pt, label([下一步工作], size: 26pt, fill: white), fill: palette.blue)
  let items = (
    ([盐度样本的季节覆盖不足], [补充枯水期与丰水期同步观测。]),
    ([部分湖泊缺少独立水深数据], [引入测深观测核验湖盆几何。]),
    ([不同湖泊的反演关系可能变化], [检验跨湖泊迁移并报告误差范围。]),
  )
  for (i, (limitation, plan)) in items.enumerate() {
    let y = 166pt + i * 110pt
    tile(48pt, y, 408pt, 103pt, label(limitation, size: 19pt, weight: "regular"))
    arrow(456pt, y, 48pt, 103pt)
    at(504pt, y, panel(408pt, 103pt, fill: palette.green-bg))
    note(526pt, y, 362pt, 103pt, plan, size: 18pt, fill: palette.green)
  }
})

#slide([研究计划], section: conclusions, title: [研究实施计划], {
  let items = (
    ([准备], [数据盘点], [建立研究区#linebreak()与观测目录]),
    ([第一阶段], [序列构建], [整理岸线、水位#linebreak()与盐度]),
    ([第二阶段], [协同分析], [识别类型与候选驱动]),
    ([第三阶段], [验证与发布], [汇总结果与不确定性]),
  )
  rule(150pt, 172pt, 660pt)
  for (i, (stage, name, detail)) in items.enumerate() {
    let x = 48pt + 220pt * i
    field(x, 109pt, 204pt, 44pt, label(stage, size: 22pt, fill: accents.at(i)))
    at(x + 97pt, 167pt, circle(radius: 5pt, fill: accents.at(i)))
    at(x, 194pt, panel(204pt, 296pt, fill: fills.at(i)))
    field(x, 245pt, 204pt, 77pt, label(name, size: 26pt, fill: accents.at(i)))
    field(x + 12pt, 322pt, 180pt, 88pt, label(detail, size: 18pt, fill: palette.muted, weight: "regular"))
  }
})

#slide([参考文献], section: conclusions, title: [数据来源与参考文献], {
  at(48pt, 92pt, panel(310pt, 398pt))
  field(48pt, 109pt, 310pt, 55pt, label([数据与说明], size: 25pt))
  let checklist = (
    [追踪影像与测高产品版本],
    [记录投影、空间分辨率和时段],
    [公开研究区范围和预处理流程],
  )
  for (i, item) in checklist.enumerate() {
    let y = 165pt + 84pt * i
    at(72pt, y + 24pt, circle(radius: 2.4pt, fill: palette.blue))
    note(88pt, y, 246pt, 54pt, item, size: 17.5pt)
  }
  let works = (
    (
      [Pekel, J.-F. et al. (2016). High-resolution mapping of global surface water and its long-term changes. Nature, 540, 418–422.],
      "10.1038/nature20584",
    ),
    (
      [Messager, M. L. et al. (2016). Estimating the volume and age of water stored in global lakes using a geo-statistical approach. Nature Communications, 7, 13603.],
      "10.1038/ncomms13603",
    ),
  )
  for (i, (reference, doi)) in works.enumerate() {
    let y = 92pt + 205pt * i
    at(374pt, y, panel(538pt, 193pt, fill: fills.at(i)))
    note(397pt, y + 9pt, 493pt, 100pt,
      text(lang: "en", reference), size: 17pt, fill: palette.ink)
    note(397pt, y + 132pt, 493pt, 51pt,
      link("https://doi.org/" + doi, [DOI #doi]), size: 17pt, fill: palette.blue)
  }
})

#slide([版式组件], section: conclusions, title: [组件总览：卡片、列表、指标、提示和图例], {
  let components = (
    ([分组卡片], 3), ([指标卡与提示], 2), ([项目列表], 0), ([图例与图注], 1),
  )
  for (i, (heading, tone)) in components.enumerate() {
    let x = 48pt + calc.rem(i, 2) * 439pt
    let y = 92pt + calc.floor(i / 2) * 205pt
    at(x, y, panel(425pt, 193pt, fill: fills.at(tone)))
    field(x, y + 10pt, 425pt, 48pt, label(heading, size: 24pt, fill: accents.at(tone)))
  }
  let phases = ([观测输入], [数据融合], [重建输出])
  for (i, phase) in phases.enumerate() {
    let x = 68pt + 129pt * i
    tile(x, 167pt, 104pt, 42pt, label(phase, size: 17pt, fill: accents.at(i)), fill: fills.at(i), inset: 4pt, radius: 10pt)
    if i < 2 { arrow(x + 104pt, 167pt, 25pt, 42pt) }
  }
  note(68pt, 215pt, 378pt, 44pt, [横向标签、箭头与流程节点。], size: 16.5pt)
  field(505pt, 154pt, 24pt, 52pt, label([3], size: 34pt, fill: palette.gold))
  field(535pt, 154pt, 343pt, 52pt, label([类观测约束], size: 18pt, weight: "regular"), alignment: left + horizon)
  note(506pt, 215pt, 381pt, 44pt, [比较不同湖泊前，先统一时间基准。], size: 16.5pt)
  for (i, item) in ([统一时间窗口], [检查空间对齐], [报告观测不确定性]).enumerate() {
    let y = 354pt + i * 36pt
    at(70pt, y + 16pt, circle(radius: 2.3pt, fill: palette.blue))
    note(85pt, y, 357pt, 36pt, item, size: 17pt)
  }
  rule(507pt, 375pt, 30pt, color: palette.bright, thickness: 2.8pt)
  at(507pt, 416pt, line(length: 30pt, stroke: (paint: palette.green, thickness: 1.6pt, dash: "dashed")))
  note(550pt, 356pt, 332pt, 36pt, [当前岸线], size: 17pt)
  note(550pt, 397pt, 332pt, 36pt, [历史岸线], size: 17pt)
  note(507pt, 438pt, 381pt, 38pt, [图注保持与图幅左侧对齐。], size: 16.5pt)
})

#closing-slide(
  [感谢聆听], [欢迎提问与讨论], [联系 / #link("mailto:" + email)[#email]],
  photo: art("closing.png", 450pt, height: 362pt, fit: "contain"),
)
