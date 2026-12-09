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

#let nwu-neutrals = (
  white: rgb("#FFFFFF"),
  ink: rgb("#142A48"),
  muted: rgb("#3E536D"),
  gray-bg: rgb("#F1F4F7"),
)

#let nwu-theme(primary, secondary, accent) = nwu-neutrals + (
  primary: primary, secondary: secondary, accent: accent,
  primary-bg: primary.lighten(91%),
  secondary-bg: secondary.lighten(89%),
  accent-bg: accent.lighten(87%),
  neutral-bg: nwu-neutrals.gray-bg,
  blue: primary, green: secondary, gold: accent,
  blue-bg: primary.lighten(91%), green-bg: secondary.lighten(89%), gold-bg: accent.lighten(87%),
  bright: color.mix((primary, 82%), (white, 18%)),
  dark: color.mix((nwu-neutrals.ink, 67%), (primary, 33%)),
  passed: color.mix((nwu-neutrals.ink, 47%), (primary, 53%)),
  dot: primary.lighten(76%),
  rule: primary.lighten(71%),
)
#let palette = nwu-theme(rgb("#144DB6"), rgb("#496E70"), rgb("#815311"))
#let nwu-colors = state("nwu-colors", palette)

// Call inside a context block when using theme colors in custom drawing code.
#let theme-color(role) = nwu-colors.get().at(role)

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

#let rule(x, y, width, color: auto, thickness: .85pt) = context {
  let color = if color == auto { theme-color("rule") } else { color }
  at(x, y, line(length: width, stroke: thickness + color))
}

#let arrow(x, y, width, height, direction: [→], fill: auto) = context {
  let fill = if fill == auto { theme-color("bright") } else { fill }
  field(x, y, width, height, label(direction, fill: fill, size: 21pt))
}

#let count-label(number) = if number < 10 { "0" + str(number) } else { str(number) }

#let university-logo = image("../Resources/assets/logo.png", width: 106pt)

#let chrome(heading, logo, cover: false) = context {
  at(0pt, 0pt, panel(canvas-width, header-height, fill: theme-color("primary"), radius: 0pt))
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
#let card(title, body, fill: auto, tone: "primary", ink: auto, height: auto) = context {
  let colors = nwu-colors.get()
  let background = if fill == auto { colors.at(tone + "-bg") } else { fill }
  let title-ink = if ink != auto { ink } else if tone == "neutral" { colors.dark } else { colors.at(tone) }
  block(
    width: 100%, height: height, fill: background, radius: 14pt, inset: (x: 22pt, y: 18pt),
    breakable: false,
    {
      align(center, label(title, size: 25pt, fill: title-ink))
      v(10pt)
      layout(size => sentence(body, size: 22pt, width: size.width))
    },
  )
}

#let slide-columns(..panels) = {
  let panels = panels.pos()
  let gap = 24pt
  let render(columns) = grid(
    columns: panels.map(_ => 1fr), column-gutter: gap, align: left + top, ..columns,
  )
  // Pass card.with(...) to match the height of the tallest panel in this row.
  if panels.any(panel => type(panel) == function) {
    layout(area => {
      let width = (area.width - gap * (panels.len() - 1)) / panels.len()
      let natural = panels.map(panel => if type(panel) == function { panel() } else { panel })
      let height = calc.max(..natural.map(panel => measure(panel, width: width).height))
      render(panels.zip(natural).map(((panel, body)) =>
        if type(panel) == function { panel(height: height) } else { body }))
    })
  } else {
    render(panels)
  }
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

// Measure both weights so a chapter title and its progress stay put on every page.
#let nwu-footer-caption(chapter, limit, size) = {
  let width(value) = calc.max(
    measure(label(value, size: size, weight: "regular")).width,
    measure(label(value, size: size, weight: "bold")).width,
  )
  let full-width = width(chapter)
  if full-width <= limit {
    (chapter, full-width)
  } else if width("…") > limit {
    ("", 0pt)
  } else {
    let clusters = chapter.clusters()
    let candidate(count) = clusters.slice(0, count).join("").trim() + "…"
    let lower = 0
    let upper = clusters.len()
    while lower < upper {
      let middle = calc.ceil((lower + upper) / 2)
      if width(candidate(middle)) <= limit { lower = middle }
      else { upper = middle - 1 }
    }
    let result = candidate(lower)
    (result, width(result))
  }
}

#let footer(chapters) = context {
  let colors = nwu-colors.get()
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
  let pages-by-section = sections.map(chapter => records.filter(record => record.value == chapter))
  let show-dots = sections.len() <= 6 and pages-by-section.all(pages => pages.len() <= 20)
  let index-width = 96pt
  let segment-width = (canvas-width - index-width) / calc.max(1, sections.len())
  let caption-size = 14.5pt
  let padding = 7pt
  let gap = 6pt
  let per-row = 5
  let horizontal-step = 8pt
  let vertical-step = 6pt
  let diameter = 4.4pt
  block(width: canvas-width, height: footer-height, {
    at(0pt, 0pt, panel(canvas-width, footer-height, fill: colors.dark, radius: 0pt))
    for (i, (chapter, chapter-pages)) in sections.zip(pages-by-section).enumerate() {
      let x = i * segment-width
      let is-active = chapter == active
      let is-past = chapter-pages.len() > 0 and chapter-pages.last().location().page() < page-no
      let fill = if is-active { colors.bright } else if is-past { colors.passed } else { colors.dark }
      at(x, 0pt, panel(segment-width, footer-height, fill: fill, radius: 0pt))

      let n = if show-dots { chapter-pages.len() } else { 0 }
      let mark-width = if n == 0 {
        0pt
      } else {
        (calc.min(per-row, n) - 1) * horizontal-step + diameter
      }
      let mark-gap = if n == 0 { 0pt } else { gap }
      let available = segment-width - 2 * padding - mark-width - mark-gap
      let (caption, caption-width) = nwu-footer-caption(chapter, available, caption-size)
      let actual-gap = if caption-width == 0pt { 0pt } else { mark-gap }
      let start = x + (segment-width - caption-width - actual-gap - mark-width) / 2
      let mark-start = start + caption-width + actual-gap

      if caption-width > 0pt {
        let weight = if is-active { "bold" } else { "regular" }
        field(start, 0pt, caption-width, footer-height,
          label(caption, size: caption-size, fill: white, weight: weight), alignment: left + horizon)
      }
      if n > 0 {
        let rows = calc.ceil(n / per-row)
        let marks-height = (rows - 1) * vertical-step + diameter
        field(mark-start, 0pt, mark-width, footer-height, box(width: mark-width, height: marks-height, {
          for (j, entry) in chapter-pages.enumerate() {
            let current = entry.location().page() == page-no
            at(calc.rem(j, per-row) * horizontal-step, calc.floor(j / per-row) * vertical-step,
              circle(radius: diameter / 2, fill: if current { white } else { none },
                stroke: .7pt + (if current { white } else { colors.dot })))
          }
        }))
      }
    }
    field(canvas-width - index-width, 0pt, index-width, footer-height,
      label(count-label(page-no) + " / " + count-label(total), size: 14pt, fill: white, weight: "regular"))
  })
}

#let deck(
  sections: auto, fonts: default-fonts, body-fonts: default-body-fonts,
  primary: palette.blue, secondary: palette.green, accent: palette.gold, ..configs, body,
) = {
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
  nwu-colors.update(nwu-theme(primary, secondary, accent))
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
  context {
    let colors = nwu-colors.get()
    at(0pt, 0pt, panel(canvas-width, body-height, fill: colors.dark, radius: 0pt))
    if photo != none {
      at(0pt, 0pt, photo)
      at(0pt, 0pt, panel(canvas-width, body-height,
        fill: gradient.linear(
          colors.dark.transparentize(41%), colors.passed.transparentize(21%), colors.dark.transparentize(77%),
          angle: 270deg,
        ),
        radius: 0pt,
      ))
    }
    at(680pt, -125pt, ellipse(width: 410pt, height: 332pt, stroke: 1.1pt + colors.primary.lighten(82%).transparentize(72%)))
    at(705pt, -118pt, ellipse(width: 370pt, height: 292pt, stroke: 1.1pt + colors.primary.lighten(82%).transparentize(60%)))
    tile(82pt, 154pt, 796pt, 113pt, label(title, size: 65pt, fill: white),
      fill: colors.dark.darken(22%).transparentize(26%), radius: 23pt, inset: 6pt)
    field(margin, 268pt, content-width, 40pt,
      label(subtitle, size: 27pt, fill: colors.primary.lighten(94%), weight: "regular"))
    field(margin, 321pt, content-width, 36pt,
      label(byline, size: 20pt, fill: white, weight: "regular"))
  },
)

#let agenda-slide(items, heading: [报告目录], logo: university-logo) = slide(
  heading,
  logo: logo,
  context {
    let colors = nwu-colors.get()
    let gap = 11pt
    let height = (436pt - gap * (items.len() - 1)) / calc.max(1, items.len())
    let fills = (colors.primary-bg, colors.secondary-bg, colors.neutral-bg, colors.primary-bg)
    let inks = (colors.primary, colors.secondary, colors.muted, colors.primary)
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
  context {
    let colors = nwu-colors.get()
    if photo != none {
      graphic(48pt, 92pt, 450pt, 362pt, photo)
      field(516pt, 181pt, 384pt, 84pt, label(title, size: 55pt, fill: colors.primary),
        alignment: left + horizon)
      field(519pt, 274pt, 380pt, 49pt, label(invitation, size: 25pt, weight: "regular"),
        alignment: left + horizon)
      note(519pt, 337pt, 371pt, 32pt, contact, size: 18pt)
    } else {
      tile(48pt, 90pt, 864pt, 378pt, [
        #label(title, size: 59pt, fill: colors.primary)
        #v(18pt)
        #label(invitation, size: 26pt, weight: "regular")
        #v(22pt)
        #label(contact, size: 18pt, fill: palette.muted, weight: "regular")
      ], fill: colors.primary-bg)
    }
  },
)

// Native components for the content and relationship layouts. Tracks follow the
// available line width, while each card or row reserves its measured content.
#let nwu-tone(colors, index, fill: false) = {
  let roles = if fill { ("primary-bg", "secondary-bg", "neutral-bg") }
    else { ("primary", "secondary", "dark") }
  colors.at(roles.at(calc.rem(index, roles.len())))
}

#let nwu-present(body) = {
  if type(body) == str { body.trim() != "" }
  else { body != none and body != [] }
}

#let nwu-box(
  body, width: 100%, height: auto, fill: none, inset: 0pt,
  radius: 12pt, stroke: none, alignment: left + top,
) = block(
  width: width, height: height, fill: fill, inset: inset, radius: radius,
  stroke: stroke, above: 0pt, below: 0pt, breakable: false,
  align(alignment, body),
)

#let nwu-heading(body, size: 24pt, fill: palette.ink) = {
  set par(justify: false, leading: .30em, spacing: 0pt)
  label(body, size: size, fill: fill)
}

#let nwu-prose(body, size: 18pt, fill: palette.ink) = {
  layout(area => sentence(body, size: size, fill: fill, width: area.width, leading: .34em))
}

#let nwu-separator(color: palette.rule) = {
  line(length: 100%, stroke: .9pt + color)
}

#let nwu-badge(body, diameter: 49pt, fill: white, ink: palette.blue) = {
  nwu-box(
    nwu-heading(body, size: 22pt, fill: ink),
    width: diameter, height: diameter, fill: fill, radius: diameter / 2,
    alignment: center + horizon,
  )
}

#let title-content(
  title, body, subtitle: none, sidebar: none, highlights: none,
  fill: white, sidebar-fill: auto, accent: auto, gap: 22pt, inset: 20pt,
) = context {
  let colors = nwu-colors.get()
  let accent = if accent == auto { colors.primary } else { accent }
  let sidebar-fill = if sidebar-fill == auto { colors.neutral-bg } else { sidebar-fill }
  set block(above: 0pt, below: 0pt)
  nwu-box({
    nwu-box({
      if nwu-present(subtitle) {
        block(nwu-heading(subtitle, size: 17pt, fill: colors.primary-bg))
        v(4pt)
      }
      block(nwu-heading(title, size: 35pt, fill: white))
    }, fill: accent, inset: inset, radius: (top-left: 13pt, top-right: 13pt))
    let prose-column = {
      nwu-prose(body, size: 21pt)
      if nwu-present(highlights) {
        v(18pt)
        nwu-box({
          show strong: set text(fill: colors.accent)
          nwu-prose(highlights, size: 18pt)
        }, fill: colors.accent-bg, inset: 12pt, radius: 8pt)
      }
    }
    nwu-box({
      if nwu-present(sidebar) {
        grid(
          columns: (1.35fr, 1fr), column-gutter: gap, align: left + horizon,
          prose-column,
          nwu-box(sidebar, fill: sidebar-fill, stroke: .8pt + colors.rule, inset: 15pt, alignment: center + horizon),
        )
      } else { prose-column }
    }, inset: inset)
  }, fill: fill, stroke: .9pt + colors.rule, radius: 13pt)
}

#let grouped-list(..groups, gap: 12pt, inset: 16pt) = context {
  let colors = nwu-colors.get()
  set block(above: 0pt, below: 0pt)
  set par(spacing: 0pt)
  let groups = groups.pos()
  for (i, group) in groups.enumerate() {
    let detail = group.at("body", default: none)
    let items = group.at("items", default: ())
    let accent = group.at("accent", default: if i == 0 { colors.primary } else { colors.dark })
    let fill = group.at("fill", default: if i == 0 { colors.primary-bg } else { colors.neutral-bg })
    let tag = nwu-box(
      nwu-heading(count-label(i + 1), size: 19pt, fill: accent),
      width: 47pt, height: 47pt, fill: white, stroke: .8pt + colors.rule,
      radius: 8pt, alignment: center + horizon,
    )
    let description = {
      block(nwu-heading(group.title, size: 23pt))
      if nwu-present(detail) {
        v(5pt)
        nwu-prose(detail, size: 17.5pt, fill: palette.muted)
      }
    }
    nwu-box({
      if items.len() == 0 {
        grid(columns: (47pt, 1fr), column-gutter: 17pt, align: left + horizon, tag, description)
      } else {
        let checks = {
          set text(size: 17.5pt)
          set par(justify: true, leading: .30em)
          list(marker: label([•], size: 15pt, fill: accent), indent: 0pt, body-indent: 7pt,
            spacing: 3pt, ..items)
        }
        grid(
          columns: (47pt, 1.52fr, 1fr), column-gutter: 18pt, align: left + horizon,
          grid.vline(x: 2, stroke: .9pt + colors.rule), tag, description, pad(left: 11pt, checks),
        )
      }
    }, fill: fill, inset: inset, stroke: .8pt + colors.rule)
    if i + 1 < groups.len() { v(gap) }
  }
}

#let nwu-card-content(
  spec, accent, icon-size: 62pt, body-size: 20pt, reserve-icon: false, title-height: auto,
) = {
  set block(above: 0pt, below: 0pt)
  let icon = spec.at("icon", default: none)
  let detail = spec.at("body", default: none)
  if nwu-present(icon) {
    align(center, nwu-badge(icon, diameter: icon-size, ink: accent))
    v(10pt)
  } else if reserve-icon {
    v(icon-size + 10pt)
  }
  nwu-box(nwu-heading(spec.title, fill: accent), height: title-height, alignment: center + horizon)
  if nwu-present(detail) {
    v(12pt)
    nwu-separator(color: accent.lighten(48%))
    v(12pt)
    nwu-prose(detail, size: body-size)
  }
}

#let parallel-cards(..cards, gap: 16pt, inset: 19pt, min-height: 280pt) = layout(area => {
  let colors = nwu-colors.get()
  let cards = cards.pos()
  assert(cards.len() > 0, message: "并列版式至少需要一张卡片。")
  let width = (area.width - gap * (cards.len() - 1)) / cards.len()
  let text-width = width - 2 * inset
  let reserve-icon = cards.any(spec => nwu-present(spec.at("icon", default: none)))
  let title-height = calc.max(..cards.map(spec => measure(nwu-heading(spec.title), width: text-width).height))
  let children = cards.enumerate().map(((i, spec)) => (
    body: nwu-card-content(spec, spec.at("accent", default: nwu-tone(colors, i)),
      reserve-icon: reserve-icon, title-height: title-height),
    fill: spec.at("fill", default: nwu-tone(colors, i, fill: true)),
  ))
  let content-height = calc.max(..children.map(child => measure(child.body, width: text-width).height))
  let height = calc.max(min-height, content-height + 2 * inset)
  grid(
    columns: cards.map(_ => 1fr), column-gutter: gap,
    ..children.map(child => nwu-box(
      nwu-box(child.body, height: content-height),
      height: height, fill: child.fill, inset: inset, alignment: left + horizon,
    )),
  )
})

#let side-by-side-comparison(rows, left-column, right-column, gap: 14pt, inset: 15pt) = layout(area => {
  let colors = nwu-colors.get()
  let specs = (left-column, right-column)
  assert(rows.len() > 0 and specs.all(col => col.items.len() == rows.len()),
    message: "对比版式的左右条目数量应与行标签数量一致。")
  let usable = area.width - 2 * gap
  let axis-width = usable * .158
  let value-width = (usable - axis-width) / 2
  let headers = specs.enumerate().map(((i, spec)) =>
    block(nwu-heading(spec.title, size: 23pt, fill: spec.at("title-ink", default: white))))
  let head-height = calc.max(..headers.map(head => measure(head, width: value-width - 2 * inset).height)) + 2 * inset
  let heights = rows.enumerate().map(((i, name)) => {
    let title-height = measure(nwu-heading(name, size: 17pt), width: axis-width - 14pt).height + 14pt
    let item-heights = specs.map(spec =>
      measure(nwu-prose(spec.items.at(i)), width: value-width - 2 * inset).height + 2 * inset)
    calc.max(title-height, ..item-heights)
  })
  let axes = {
    v(head-height)
    for (i, name) in rows.enumerate() {
      nwu-box(
        nwu-box(nwu-heading(name, size: 17pt), fill: colors.neutral-bg, inset: 7pt, radius: 8pt,
          alignment: center + horizon),
        height: heights.at(i), alignment: center + horizon,
      )
    }
  }
  let columns = specs.enumerate().map(((i, spec)) => {
    let accent = spec.at("accent", default: nwu-tone(colors, i))
    let fill = spec.at("fill", default: nwu-tone(colors, i, fill: true))
    nwu-box({
      nwu-box(headers.at(i), height: head-height, inset: inset, fill: accent,
        alignment: center + horizon)
      for (j, value) in spec.items.enumerate() {
        nwu-box({
          if j > 0 { place(top + left, nwu-separator(color: accent.lighten(72%))) }
          pad(top: inset, nwu-box(nwu-prose(value), height: heights.at(j) - 2 * inset, alignment: left + horizon))
        }, height: heights.at(j), inset: (x: inset, y: 0pt))
      }
    }, fill: fill)
  })
  grid(columns: (axis-width, value-width, value-width), column-gutter: gap, axes, ..columns)
})

#let nwu-horizontal-arrow(width, color: palette.bright) = {
  let head = 6pt
  nwu-box({
    at(0pt, head, line(length: width, stroke: 1.5pt + color))
    at(width - head, 0pt, curve(
      stroke: 1.5pt + color,
      curve.move((0pt, 0pt)), curve.line((head, head)),
      curve.line((0pt, 2 * head)),
    ))
  }, width: width, height: 2 * head)
}

#let stepwise-process(..steps, gap: 11pt, inset: 16pt, min-height: 260pt, accent: auto) = layout(area => {
  let colors = nwu-colors.get()
  let accent = if accent == auto { colors.primary } else { accent }
  let steps = steps.pos()
  assert(steps.len() > 0, message: "渐进版式至少需要一个步骤。")
  let connector-width = 19pt + gap
  let width = (area.width - connector-width * (steps.len() - 1)) / steps.len()
  let text-width = width - 2 * inset
  let reserve-icon = steps.any(spec => nwu-present(spec.at("icon", default: none)))
  let title-height = calc.max(..steps.map(spec => measure(nwu-heading(spec.title), width: text-width).height))
  let cards = steps.enumerate().map(((i, spec)) => {
    let ink = spec.at("accent", default: accent)
    let fill = spec.at("fill", default: if calc.odd(i) { colors.neutral-bg } else { colors.primary-bg })
    let content = nwu-card-content(spec, ink, icon-size: 49pt, body-size: 19pt,
      reserve-icon: reserve-icon, title-height: title-height)
    (body: content, fill: fill, ink: ink)
  })
  let card-inset = (x: inset, top: 28pt, bottom: inset)
  let content-height = calc.max(..cards.map(spec => measure(spec.body, width: text-width).height))
  let height = calc.max(min-height, content-height + 28pt + inset)
  let tracks = ()
  let elements = ()
  for (i, spec) in cards.enumerate() {
    if i > 0 {
      tracks.push(connector-width)
      elements.push(align(center, nwu-horizontal-arrow(19pt, color: accent)))
    }
    tracks.push(1fr)
    elements.push(nwu-box({
      v(16pt)
      nwu-box(nwu-box(spec.body, height: content-height),
        height: height, fill: spec.fill, inset: card-inset, stroke: .8pt + colors.rule,
        alignment: left + horizon)
      place(top + center, nwu-badge(str(i + 1), diameter: 34pt, fill: spec.ink, ink: white))
    }))
  }
  grid(columns: tracks, align: center + horizon, ..elements)
})

#let nwu-fork(width, centers, height: 25pt, color: palette.rule) = {
  nwu-box({
    let middle = width / 2
    let start = calc.min(middle, centers.first())
    let finish = calc.max(middle, centers.last())
    at(middle, 0pt, line(end: (0pt, height / 2), stroke: 1.2pt + color))
    if finish > start { at(start, height / 2, line(length: finish - start, stroke: 1.2pt + color)) }
    for center in centers {
      at(center, height / 2, line(end: (0pt, height / 2), stroke: 1.2pt + color))
    }
  }, width: width, height: height)
}

#let hierarchy-tree(
  root, ..branches, gap: 18pt, inset: 17pt,
  root-fill: auto, root-ink: white, connector: auto,
) = layout(area => {
  let colors = nwu-colors.get()
  let root-fill = if root-fill == auto { colors.primary } else { root-fill }
  let connector = if connector == auto { colors.rule } else { connector }
  let branches = branches.pos()
  assert(branches.len() > 0, message: "层级版式至少需要一条分支。")
  let width = (area.width - gap * (branches.len() - 1)) / branches.len()
  let centers = branches.enumerate().map(((i, _)) => i * (width + gap) + width / 2)
  let inner-width = width - 2 * inset
  let separation = 10pt
  let title-height = calc.max(..branches.map(branch =>
    measure(nwu-heading(branch.title), width: inner-width).height))
  let leaves-by-branch = branches.map(branch => {
    let leaves = branch.at("children", default: ())
    let leaf-width = (inner-width - separation * (leaves.len() - 1)) / calc.max(1, leaves.len())
    let centers = leaves.enumerate().map(((i, _)) => i * (leaf-width + separation) + leaf-width / 2)
    let boxes = leaves.map(leaf => nwu-box.with(nwu-heading(leaf, size: 18pt),
      inset: (x: 10pt, y: 14pt), fill: white, radius: 8pt, alignment: center + horizon))
    (centers: centers, boxes: boxes, width: leaf-width)
  })
  let leaf-height = calc.max(0pt, ..leaves-by-branch.map(nodes =>
    nodes.boxes.map(node => measure(node(), width: nodes.width).height)).flatten())
  let panels = branches.zip(leaves-by-branch).enumerate().map(((i, (spec, nodes))) => {
    let fill = spec.at("fill", default: nwu-tone(colors, i, fill: true))
    let ink = spec.at("accent", default: nwu-tone(colors, i))
    let body = {
      set block(above: 0pt, below: 0pt)
      nwu-box(nwu-heading(spec.title, fill: ink), height: title-height, alignment: center + horizon)
      if nodes.boxes.len() > 0 {
        v(7pt)
        nwu-fork(inner-width, nodes.centers, height: 19pt, color: ink)
        grid(columns: nodes.boxes.map(_ => 1fr), column-gutter: separation,
          ..nodes.boxes.map(node => node(height: leaf-height)))
      }
    }
    nwu-box.with(body, fill: fill, inset: inset)
  })
  let height = calc.max(..panels.map(panel => measure(panel(), width: width).height))
  align(center, nwu-box(nwu-heading(root, size: 25pt, fill: root-ink),
    width: area.width * .37, fill: root-fill, inset: inset, alignment: center + horizon))
  nwu-fork(area.width, centers, height: 39pt, color: connector)
  grid(columns: branches.map(_ => 1fr), column-gutter: gap,
    ..panels.map(panel => panel(height: height)))
})

#let inputs-to-outcome(inputs, outcome, gap: 15pt, inset: 18pt, connector: auto) = layout(area => {
  let colors = nwu-colors.get()
  let connector = if connector == auto { colors.primary } else { connector }
  assert(inputs.len() > 0, message: "汇聚版式至少需要一项输入。")
  let bridge-width = calc.min(148pt, area.width * .20)
  let input-width = (area.width - bridge-width) * .47
  let output-width = area.width - bridge-width - input-width
  let reserve-icon = inputs.any(spec => nwu-present(spec.at("icon", default: none)))
  let sources = inputs.enumerate().map(((i, spec)) => {
    let accent = spec.at("accent", default: nwu-tone(colors, i))
    let icon = spec.at("icon", default: none)
    let detail = spec.at("body", default: none)
    let labels = {
      set block(above: 0pt, below: 0pt)
      nwu-box(nwu-heading(spec.title, size: 23pt, fill: accent), alignment: center + horizon)
      if nwu-present(detail) {
        v(8pt)
        nwu-prose(detail, size: 19pt)
      }
    }
    let body = if reserve-icon {
      let badge = if nwu-present(icon) { nwu-badge(icon, diameter: 45pt, ink: accent) } else { [] }
      grid(columns: (45pt, 1fr), column-gutter: 12pt, align: left + horizon, badge, labels)
    } else { labels }
    nwu-box(body, fill: spec.at("fill", default: nwu-tone(colors, i, fill: true)), inset: inset)
  })
  let heights = sources.map(card => measure(card, width: input-width).height)
  let total-height = heights.sum() + gap * (sources.len() - 1)
  let center-y = total-height / 2
  let join = bridge-width * .47
  let source-centers = heights.enumerate().map(((i, height)) =>
    heights.slice(0, i).sum(default: 0pt) + i * gap + height / 2)
  let merge = nwu-box({
    for y in source-centers {
      at(0pt, y, line(length: join, stroke: 1.5pt + connector))
    }
    let y0 = calc.min(source-centers.first(), center-y)
    let y1 = calc.max(source-centers.last(), center-y)
    if y1 > y0 { at(join, y0, line(end: (0pt, y1 - y0), stroke: 1.5pt + connector)) }
    at(join, center-y - 6pt, nwu-horizontal-arrow(bridge-width - join, color: connector))
    at(join - 3pt, center-y - 3pt, circle(radius: 3pt, fill: connector))
  }, width: bridge-width, height: total-height)
  let output = nwu-box({
    set block(above: 0pt, below: 0pt)
    let icon = outcome.at("icon", default: none)
    let ink = outcome.at("accent", default: white)
    let detail = outcome.at("body", default: none)
    if nwu-present(icon) {
      align(center, nwu-badge(icon, diameter: 52pt, fill: outcome.at("icon-fill", default: colors.passed), ink: ink))
      v(12pt)
    }
    nwu-box(nwu-heading(outcome.title, size: 27pt, fill: ink), alignment: center + horizon)
    if nwu-present(detail) {
      v(12pt)
      nwu-prose(detail, size: 20pt, fill: ink)
    }
  }, fill: outcome.at("fill", default: colors.dark), inset: inset)
  grid(
    columns: (input-width, bridge-width, output-width), align: left + horizon,
    stack(dir: ttb, spacing: gap, ..sources), merge, output,
  )
})

#let two-axis-matrix(rows, columns, cells, gap: 12pt, inset: 17pt) = layout(area => {
  let colors = nwu-colors.get()
  assert(rows.len() == 2 and columns.len() == 2 and cells.len() == 4,
    message: "二维矩阵需要两行、两列和四张卡片。")
  let usable = area.width - 2 * gap
  let axis-width = usable * .168
  let cell-width = (usable - axis-width) / 2
  let tones = ("primary", "secondary", "neutral", "accent")
  let title-heights = range(2).map(i => calc.max(..cells.slice(i * 2, i * 2 + 2).map(spec =>
    measure(nwu-heading(spec.title), width: cell-width - 2 * inset).height)))
  let panels = cells.enumerate().map(((i, spec)) => {
    let tone = tones.at(i)
    let accent = spec.at("accent", default: if tone == "neutral" { colors.dark } else { colors.at(tone) })
    let detail = spec.at("body", default: none)
    nwu-box.with({
      set block(above: 0pt, below: 0pt)
      nwu-box(nwu-heading(spec.title, fill: accent), height: title-heights.at(calc.floor(i / 2)),
        alignment: center + horizon)
      if nwu-present(detail) {
        v(9pt)
        nwu-prose(detail)
      }
    }, fill: spec.at("fill", default: colors.at(tone + "-bg")), inset: inset)
  })
  let heights = range(2).map(i => calc.max(..panels.slice(i * 2, i * 2 + 2).map(content =>
    measure(content(), width: cell-width).height)))
  let column-labels = columns.map(column => nwu-heading(column, size: 19pt, fill: colors.dark))
  let column-height = calc.max(..column-labels.map(column => measure(column, width: cell-width).height))
  let headers = column-labels.map(column => nwu-box({
    nwu-box(column, height: column-height, alignment: center + horizon)
    v(8pt)
    nwu-separator(color: colors.rule)
  }))
  let cells = ()
  for (i, name) in rows.enumerate() {
    cells.push(nwu-box(nwu-heading(name, size: 17pt), fill: colors.neutral-bg, inset: 8pt,
      radius: 8pt, alignment: center + horizon))
    for cell in panels.slice(i * 2, i * 2 + 2) {
      cells.push(cell(height: heights.at(i)))
    }
  }
  grid(columns: (axis-width, cell-width, cell-width), gutter: gap, align: left + horizon,
    [], ..headers, ..cells)
})
