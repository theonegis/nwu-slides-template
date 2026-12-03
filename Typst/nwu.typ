// 西北大学 16:9 学术报告模板
#import "@preview/touying:0.8.0": (
  config-common, config-page, config-info, config-store, touying-slides,
  touying-slide, touying-slide-wrapper, pause, meanwhile, only, uncover,
  speaker-note,
)
#import "@preview/touying:0.8.0": utils as touying-utils

#let canvas-width = 960pt
#let canvas-height = 540pt
#let header-height = 38pt
#let footer-height = 28pt
#let body-height = canvas-height - footer-height
#let margin = 48pt
#let content-width = canvas-width - 2 * margin

#let palette = (
  white: rgb("#FFFFFF"),
  ink: rgb("#142A48"),
  muted: rgb("#3E536D"),
  blue: rgb("#144DB6"),
  bright: rgb("#1265D4"),
  dark: rgb("#183861"),
  passed: rgb("#214C85"),
  dot: rgb("#C0D9F4"),
  blue-bg: rgb("#EAF2FC"),
  green-bg: rgb("#E8F3EA"),
  gold-bg: rgb("#FFF2D7"),
  gray-bg: rgb("#F1F4F7"),
  green: rgb("#255F4D"),
  gold: rgb("#815311"),
  rule: rgb("#B9CDE6"),
)
#let default-fonts = (
  (name: "Helvetica", covers: "latin-in-cjk"),
  (name: "Arial", covers: "latin-in-cjk"),
  "PingFang SC", "STHeiti", "Heiti SC", "Noto Sans CJK SC",
)
#let default-body-fonts = (
  (name: "Times New Roman", covers: "latin-in-cjk"),
  (name: "Libertinus Serif", covers: "latin-in-cjk"),
  "Songti SC", "STSong", "SimSun", "Noto Serif CJK SC",
)
#let math-fonts = ("Latin Modern Math", "New Computer Modern Math")
#let prose-fonts = state("nwu-prose-fonts", default-body-fonts)

#let at(x, y, body) = place(top + left, dx: x, dy: y, body)
#let panel(width, height, fill: palette.gray-bg, radius: 14pt, stroke: none) = {
  rect(width: width, height: height, fill: fill, radius: radius, stroke: stroke)
}

#let label(body, size: 20pt, fill: palette.ink, weight: "bold") = {
  text(size: size, fill: fill, weight: weight, body)
}

#let prose(width, serif, body) = context {
  if serif == true or (serif == auto and width != auto and measure(body).width > width) {
    text(font: prose-fonts.get(), body)
  } else {
    body
  }
}

#let sentence(body, size: 19pt, fill: palette.muted, leading: .48em, width: auto, serif: auto) = {
  set text(size: size, fill: fill, weight: "regular")
  set par(justify: true, leading: leading, spacing: .38em)
  show: prose.with(width, serif)
  body
}

#let field(x, y, width, height, body, alignment: center + horizon) = at(
  x, y,
  block(width: width, height: height, align(alignment, body)),
)

#let note(x, y, width, height, body, size: 16pt, fill: palette.muted, serif: auto) = {
  let content = sentence(body, size: size, fill: fill, width: width, serif: serif)
  field(x, y, width, height, content, alignment: left + horizon)
}

#let tile(
  x, y, width, height, body,
  fill: palette.gray-bg, radius: 14pt, inset: 18pt,
  alignment: center + horizon,
) = {
  at(x, y, panel(width, height, fill: fill, radius: radius))
  field(x + inset, y + inset, width - inset * 2, height - inset * 2, body, alignment: alignment)
}

#let graphic(x, y, width, height, body, alignment: center + horizon) = {
  field(x, y, width, height, body, alignment: alignment)
}

#let rule(x, y, width, color: palette.rule, thickness: .85pt) = {
  at(x, y, line(length: width, stroke: thickness + color))
}

#let arrow(x, y, width, height, direction: [→], fill: palette.bright) = {
  field(x, y, width, height, label(direction, fill: fill, size: 21pt))
}

#let count-label(number) = if number < 10 { "0" + str(number) } else { str(number) }

#let university-logo = image("../Resources/assets/logo.png", width: 106pt)

#let chrome(heading, logo, cover: false) = {
  at(0pt, 0pt, panel(canvas-width, header-height, fill: palette.blue, radius: 0pt))
  if cover {
    if logo != none {
      graphic(margin, 4pt, 106pt, 30pt, logo, alignment: left + horizon)
    }
    field(600pt, 0pt, 312pt, header-height,
      label(heading, size: 16pt, fill: white, weight: "regular"),
      alignment: right + horizon)
  } else {
    field(margin, 0pt, 720pt, header-height,
      label(heading, size: 18pt, fill: white), alignment: left + horizon)
    if logo != none {
      graphic(806pt, 4pt, 106pt, 30pt, logo, alignment: right + horizon)
    }
  }
}

// Touying runs this after composing each stage, so the footer counts output pages.
#let slide-canvas(heading, section, title, logo, cover, fill, body) = {
  block(width: canvas-width, height: body-height, {
    [#metadata(section) <nwu-slide-section>]
    at(0pt, 0pt, panel(canvas-width, body-height, fill: fill, radius: 0pt))
    at(0pt, 0pt, block(width: canvas-width, height: body-height, body))
    chrome(heading, logo, cover: cover)
    if title != none {
      field(margin, 40pt, content-width, 45pt, label(title, size: 27pt), alignment: left + horizon)
    }
  })
}

#let slide(
  heading,
  section: none, title: none, logo: university-logo, cover: false, fill: white,
  setting: body => body, ..args,
) = touying-slide-wrapper(self => {
  let frame(body) = slide-canvas(heading, section, title, logo, cover, fill, setting(body))
  touying-slide(self: self, setting: frame, ..args)
})

// Flowing components for use after a slide heading.
#let card(title, body, fill: palette.blue-bg) = block(
  width: 100%, fill: fill, radius: 14pt, inset: (x: 22pt, y: 18pt),
  breakable: false,
  {
    align(center, label(title, size: 25pt, fill: palette.blue))
    v(10pt)
    layout(size => sentence(body, size: 22pt, width: size.width))
  },
)

#let slide-columns(..panels) = {
  let columns = panels.pos()
  grid(columns: columns.map(_ => 1fr), column-gutter: 24pt, ..columns)
}

// Normal Touying heading syntax uses the NWU layout with a flowing body.
#let heading-slide(setting: body => body, ..args) = touying-slide-wrapper(self => {
  let frame(body) = context {
    let chapter = touying-utils.current-heading(level: 1)
    let current = touying-utils.current-heading(level: 2)
    let name = if chapter != none { touying-utils.markup-text(chapter.body) }
    let section = if self.store.nwu-sections == auto or name in self.store.nwu-sections { name }
    let heading = if chapter != none { chapter.body } else { [报告正文] }
    let title = if current != none { current.body }
    let flow = {
      set text(size: 24pt)
      set par(justify: true, leading: .55em, spacing: .65em)
      show par: paragraph => prose(content-width, auto, paragraph)
      pad(x: margin, top: 92pt, block(height: body-height - 112pt, align(horizon, setting(body))))
    }
    slide-canvas(heading, section, title, university-logo, false, white, flow)
  }
  touying-slide(self: self, setting: frame, ..args)
})

#let footer(chapters) = context {
  let page-no = here().page()
  let records = query(<nwu-slide-section>)
  let sections = if chapters == auto {
    records.map(record => record.value).filter(name => name != none).dedup()
  } else { chapters }
  let on-page = records.filter(record => record.location().page() == page-no)
  let active = if on-page.len() == 1 { on-page.first().value } else { none }
  let total = counter(page).final().first()
  if active != none and not sections.contains(active) {
    panic("为幻灯片声明的章节未列入 deck 的 sections：" + active)
  }
  let index-width = 92pt
  let segment-width = if sections.len() > 0 {
    (canvas-width - index-width) / sections.len()
  } else { canvas-width - index-width }
  block(width: canvas-width, height: footer-height, {
    at(0pt, 0pt, panel(canvas-width, footer-height, fill: palette.dark, radius: 0pt))
    for (i, chapter) in sections.enumerate() {
      let chapter-pages = records.filter(record => record.value == chapter)
      let x = i * segment-width
      let is-active = chapter == active
      let is-past = chapter-pages.len() > 0 and chapter-pages.last().location().page() < page-no
      let fill = if is-active { palette.bright } else if is-past { palette.passed } else { palette.dark }
      at(x, 0pt, panel(segment-width, footer-height, fill: fill, radius: 0pt))
      let weight = if is-active { "bold" } else { "regular" }
      let caption-size = 14.5pt
      let normal-width = measure(label(chapter, size: caption-size, weight: weight)).width
      let caption-limit = segment-width * (if chapter-pages.len() == 0 { .90 } else { .60 })
      let size = caption-size * calc.min(1, caption-limit / normal-width)
      let caption = label(chapter, size: size, fill: white, weight: weight)
      let caption-width = measure(caption).width
      let n = chapter-pages.len()
      if n == 0 {
        field(x, 0pt, segment-width, footer-height, caption)
      } else {
        let gap = 6pt
        let available = calc.max(6pt, segment-width - caption-width - gap - 12pt)
        let ideal-columns = calc.max(1, calc.floor(available / 7pt))
        let dot-rows = calc.min(3, calc.ceil(n / ideal-columns))
        let dot-columns = calc.ceil(n / dot-rows)
        let interval = calc.min(8.8pt, available / dot-columns)
        let diameter = calc.min(5.2pt, interval * .7)
        let dots-width = interval * dot-columns
        let dots-height = dot-rows * 7pt
        let start = x + (segment-width - caption-width - gap - dots-width) / 2
        field(start, 0pt, caption-width, footer-height, caption)
        field(start + caption-width + gap, 0pt, dots-width, footer-height,
          box(width: dots-width, height: dots-height, {
            for (j, entry) in chapter-pages.enumerate() {
              let current = entry.location().page() == page-no
              let dx = calc.rem(j, dot-columns) * interval + (interval - diameter) / 2
              let dy = calc.floor(j / dot-columns) * 7pt + (7pt - diameter) / 2
              at(dx, dy,
                circle(
                  radius: diameter / 2,
                  fill: if current { white } else { none },
                  stroke: calc.min(.75pt, diameter * .19) + (if current { white } else { palette.dot }),
                ))
            }
          }))
      }
    }
    field(canvas-width - index-width, 0pt, index-width, footer-height,
      label(count-label(page-no) + " / " + count-label(total), size: 14pt, fill: white, weight: "regular"))
  })
}

#let deck(sections: auto, fonts: default-fonts, body-fonts: default-body-fonts, ..configs, body) = {
  if sections != auto {
    assert(
      sections.all(item => type(item) == str and item.len() > 0),
      message: "章节名称应为非空字符串。",
    )
    assert(sections.dedup().len() == sections.len(), message: "每个章节名称应当唯一。")
  }
  set text(font: fonts, lang: "zh", region: "CN", size: 20pt, fill: palette.ink)
  show math.equation: set text(font: math-fonts)
  set par(spacing: 0pt)
  prose-fonts.update(body-fonts)
  show: touying-slides.with(
    config-page(
      width: canvas-width, height: canvas-height,
      margin: (x: 0pt, top: 0pt, bottom: footer-height),
      footer: footer(sections), footer-descent: 0pt,
    ),
    config-common(
      slide-fn: heading-slide,
      reset-page-counter-to-slide-counter: false,
    ),
    config-store(nwu-sections: sections),
    ..configs,
  )
  body
}

// Shared slide layouts. Each takes editable text and optional media.
#let cover-slide(title, subtitle, byline, date: [], photo: none, logo: university-logo) = slide(
  date,
  cover: true,
  logo: logo,
  fill: palette.dark,
  {
    if photo != none {
      at(0pt, 0pt, photo)
      at(0pt, 0pt, panel(canvas-width, body-height,
        fill: gradient.linear(
          rgb("#132E5694"), rgb("#1B3D68C9"), rgb("#1838613B"),
          angle: 270deg,
        ),
        radius: 0pt,
      ))
    }
    at(680pt, -125pt, ellipse(width: 410pt, height: 332pt, stroke: 1.1pt + rgb("#D1EAFF46")))
    at(705pt, -118pt, ellipse(width: 370pt, height: 292pt, stroke: 1.1pt + rgb("#D1EAFF65")))
    tile(82pt, 154pt, 796pt, 113pt, label(title, size: 65pt, fill: white),
      fill: rgb("#112746AE"), radius: 23pt, inset: 6pt)
    field(margin, 268pt, content-width, 40pt,
      label(subtitle, size: 27pt, fill: rgb("#E6F1FD"), weight: "regular"))
    field(margin, 321pt, content-width, 36pt,
      label(byline, size: 20pt, fill: white, weight: "regular"))
  },
)

#let agenda-slide(items, heading: [报告目录], logo: university-logo) = slide(
  heading,
  logo: logo,
  {
    let gap = 11pt
    let height = (436pt - gap * (items.len() - 1)) / calc.max(1, items.len())
    let fills = (palette.blue-bg, palette.green-bg, palette.gold-bg, palette.gray-bg)
    let inks = (palette.blue, palette.green, palette.gold, palette.muted)
    for (i, (name, description)) in items.enumerate() {
      let y = 57pt + i * (height + gap)
      at(margin, y, panel(content-width, height, fill: fills.at(calc.rem(i, 4))))
      field(58pt, y, 84pt, height,
        label(count-label(i + 1), size: 30pt, fill: inks.at(calc.rem(i, 4))))
      field(135pt, y, 225pt, height, label(name, size: 25pt))
      note(378pt, y, 493pt, height, description, size: 20pt)
    }
  },
)

#let closing-slide(
  title, invitation, contact, heading: [报告结束],
  photo: none, logo: university-logo,
) = slide(
  heading,
  logo: logo,
  {
    if photo != none {
      graphic(48pt, 92pt, 450pt, 362pt, photo)
      field(516pt, 181pt, 384pt, 84pt, label(title, size: 55pt, fill: palette.blue),
        alignment: left + horizon)
      field(519pt, 274pt, 380pt, 49pt, label(invitation, size: 25pt, weight: "regular"),
        alignment: left + horizon)
      note(519pt, 337pt, 371pt, 32pt, contact, size: 18pt)
    } else {
      tile(48pt, 90pt, 864pt, 378pt, [
        #label(title, size: 59pt, fill: palette.blue)
        #v(18pt)
        #label(invitation, size: 26pt, weight: "regular")
        #v(22pt)
        #label(contact, size: 18pt, fill: palette.muted, weight: "regular")
      ], fill: palette.blue-bg)
    }
  },
)
