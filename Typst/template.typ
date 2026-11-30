#import "nwu.typ": *

// 修改章节名称后，在各内容页的 section 中引用对应章节。
#let sections = ("研究背景", "研究内容")
#show: deck.with(sections: sections, config-info(title: [学术报告标题]))

#cover-slide(
  [学术报告标题],
  [报告副标题],
  [报告人 / 姓名],
  date: [日期 / 地点],
  photo: image("../Resources/assets/cover.jpg", width: 960pt, height: 540pt, fit: "cover"),
)

#agenda-slide((
  ([研究背景], [介绍研究问题、目标与研究范围]),
  ([研究内容], [呈现主要方法、结果及其含义]),
))

#slide([研究背景], title: [研究问题与目标], section: sections.at(0), {
  let cards = (
    ([研究问题], [在这里说明研究对象、已有认识和仍需回答的问题。], palette.blue-bg, palette.blue),
    ([研究目标], [在这里说明拟检验的假设、研究范围以及预期回答的问题。], palette.green-bg, palette.green),
  )
  for (i, (name, detail, fill, accent)) in cards.enumerate() {
    let x = 48pt + i * 440pt
    at(x, 92pt, panel(424pt, 398pt, fill: fill))
    field(x + 24pt, 145pt, 376pt, 65pt, label(name, size: 30pt, fill: accent))
    note(x + 32pt, 225pt, 360pt, 130pt, detail, size: 22pt)
  }
})

#slide([研究内容], title: [方法与主要发现], section: sections.at(1), {
  at(48pt, 92pt, panel(864pt, 168pt, fill: palette.blue-bg))
  field(80pt, 107pt, 800pt, 55pt, label([研究方法], size: 28pt, fill: palette.blue))
  note(82pt, 166pt, 796pt, 68pt, [在这里填写数据来源、方法和验证方式。], size: 21pt)
  speaker-note[介绍数据来源与验证方案，再进入下一步展示。]
  pause
  at(48pt, 274pt, panel(864pt, 216pt, fill: palette.gold-bg))
  field(80pt, 296pt, 800pt, 62pt, label([主要发现], size: 28pt, fill: palette.gold))
  note(82pt, 363pt, 796pt, 85pt, [在这里概括核心结果，说明它如何回答研究问题。], size: 21pt)
})

#closing-slide(
  [感谢聆听], [欢迎提问与讨论], [联系 / #("your-name@example.edu")],
  photo: image("../Resources/assets/closing.png", width: 450pt, height: 362pt),
)
