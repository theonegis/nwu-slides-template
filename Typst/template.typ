#import "nwu.typ": *
#show: deck

#cover-slide(
  [报告题目], [报告副标题], [报告人 / 姓名],
  date: [日期 / 地点],
  photo: image("../Resources/assets/cover.jpg", width: 960pt, height: 540pt, fit: "cover"),
)

= 研究背景
== 为什么研究这个问题？

- 介绍研究对象和已有认识。
- 提出本报告要回答的问题。

#card([本页要点], [用一句话写出你希望听众记住的内容。])

= 研究方法
== 数据与方法

#slide-columns(
  card.with([数据来源], [说明所使用的资料、研究区或样本范围。]),
  card.with([分析方法], [说明处理步骤和结果验证方法。], fill: palette.green-bg),
)

#card([课堂提问], [如果数据覆盖不全，哪些结论需要重新检验？], fill: palette.gold-bg)

#closing-slide([感谢聆听], [欢迎提问与讨论], [联系 / #("name@example.com")])
