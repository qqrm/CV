// Resume template rendered through the `resume` function.
#import "@preview/cmarker:0.1.6"
#import "contact_config.typ": CONTACT_URLS

#let resume(
  lang: "en",
  name: none,
  title: none,
  subtitle: none,
  md_path: none,
  theme: "light",
  github_url: CONTACT_URLS.github,
  email_url: CONTACT_URLS.email,
  telegram_url: CONTACT_URLS.telegram,
  linkedin_url: CONTACT_URLS.linkedin,
  site_path: "",
) = [
  #let themes = (
    light: (
      background: rgb("#f1f2ed"),
      text: rgb("#111318"),
      copy: rgb("#363b44"),
      muted: rgb("#626974"),
      accent: rgb("#315efb"),
      link: rgb("#234dcc"),
      raised: rgb("#e5e7df"),
      border: rgb("#cbd0c7"),
    ),
    dark: (
      background: rgb("#0d0f13"),
      text: rgb("#f0f2ec"),
      copy: rgb("#c6cad2"),
      muted: rgb("#a0a6b0"),
      accent: rgb("#b7c5ff"),
      link: rgb("#b7c5ff"),
      raised: rgb("#20242b"),
      border: rgb("#353a43"),
    ),
  )
  #let palette = themes.at(theme, default: themes.light)
  #let hero_bg = rgb("#090b10")
  #let hero_text = rgb("#f6f7f2")
  #let hero_muted = rgb("#b7bbc5")
  #let lime = rgb("#d8ff3f")
  #let proof_text = rgb("#0b0d10")
  #let proof_muted = rgb("#36400f")

  #set page(fill: palette.background, margin: (x: 1.15cm, y: 1.1cm))
  #set text(font: ("Noto Sans", "Libertinus Serif"), size: 9.3pt, fill: palette.text)
  #set par(leading: if lang == "ru" { 0.72em } else { 0.62em })
  #show link: set text(fill: palette.link)
  #let default_name = if lang == "ru" { "Алексей Беляков" } else { "Alexey Belyakov" }
  #let name = if name == none { default_name } else { name }
  #let default_title = "Head of Engineering — AI-native Software Factory"
  #let default_subtitle = "Agentic SDLC • DevOps • DevSecOps/AppSec • SRE"
  #let title = if title == none { default_title } else { title }
  #let subtitle = if subtitle == none { default_subtitle } else { subtitle }
  #let copy = if lang == "ru" {
    (
      headline: "ИИ-агенты",
      headline_second: "пишут весь код.",
      headline_accent: "Я отвечаю за production.",
      statement: "Генерировать код дёшево. Ценность даёт только бескомпромиссная инженерия: архитектура, верификация, безопасность и ответственность. Именно она превращает ИИ-агентов в production-систему.",
      factory: "Агенты для приложений, платформенной и инфраструктурной инженерии, тестирования, безопасности и надёжности",
      leadership: "Инженерное лидерство: до 45 человек / 5+ команд · путь от задачи до релиза в 2 раза короче.",
      record: "Software factory: доказательства — C++ → Rust",
      loc_label: "Строк в промышленном проекте после миграции — весь код написали агенты",
      time: "4 месяца",
      time_label: "≈1,2 млн строк Rust с учётом переписываний",
      contract: "260 млн ₽",
      contract_label: "End-to-end delivery закупочной системы — команда, инженерия и запуск в production",
    )
  } else {
    (
      headline: "AI agents",
      headline_second: "write all the code.",
      headline_accent: "I own production.",
      statement: "Generating code is cheap. Only uncompromising engineering has value. Architecture, verification, security and accountability turn coding agents into a production system.",
      factory: "Agents for application, platform, infrastructure, test, security and reliability engineering",
      leadership: "Engineering leadership: up to 45 people / 5+ teams · 2× shorter task-to-release lead time.",
      record: "Software factory proof — C++ → Rust",
      loc_label: "Lines in the migrated production project — every line written by agents",
      time: "4 months",
      time_label: "≈1.2M Rust lines written, rewrites included",
      contract: "₽260M",
      contract_label: "End-to-end delivery of an enterprise procurement system — team, engineering and production",
    )
  }
  #let contact_labels = if lang == "ru" {
    (github: "GitHub", email: "Email", telegram: "Telegram", linkedin: "LinkedIn")
  } else {
    (github: "GitHub", email: "Email", telegram: "Telegram", linkedin: "LinkedIn")
  }
  #let proof_item(value, label) = [
    #set text(fill: proof_text, size: 21pt, weight: "bold")
    #value
    #v(4pt)
    #set text(fill: proof_muted, size: 7.1pt, weight: "regular")
    #label
  ]

  #block(width: 100%, radius: 4pt, clip: true)[
    #grid(
      columns: (1.35fr, 0.85fr),
      column-gutter: 0pt,
      grid.cell(fill: hero_bg, inset: 16pt)[
        #set text(fill: hero_text)
        #show link: set text(fill: hero_text)
        #grid(
          columns: (20mm, 1fr),
          column-gutter: 10pt,
          box(width: 20mm, height: 20mm, radius: 2mm, clip: true)[
            #image("../content/avatar.jpg", width: 100%, height: 100%, fit: "cover")
          ],
          [
            #set text(fill: hero_muted, size: 7.8pt, weight: "bold")
            #name
            #v(3pt)
            #set text(fill: lime, size: 9.8pt, weight: "bold")
            #title
            #v(3pt)
            #set text(fill: hero_muted, size: 6.6pt, weight: "regular")
            #subtitle
          ],
        )
        #v(16pt)
        #set text(size: 24pt, weight: "bold")
        #copy.headline\
        #copy.headline_second
        #v(5pt)
        #set text(fill: lime, size: 17pt, weight: "bold")
        #copy.headline_accent
        #v(12pt)
        #set text(fill: hero_text, size: 7.8pt, weight: "regular")
        #copy.statement
        #v(7pt)
        #set text(fill: lime, size: 6.4pt, weight: "bold")
        #copy.factory
        #v(7pt)
        #line(length: 100%, stroke: 0.5pt + rgb("#3a3e48"))
        #v(6pt)
        #set text(fill: hero_muted, size: 6.4pt)
        #copy.leadership
        #v(10pt)
        #set text(fill: hero_text, size: 7.2pt, weight: "bold")
        #link(github_url)[#contact_labels.github] · #link(email_url)[#contact_labels.email] · #link(telegram_url)[#contact_labels.telegram] · #link(linkedin_url)[#contact_labels.linkedin]
      ],
      grid.cell(fill: lime, inset: 15pt)[
        #set text(fill: proof_text, size: 8.2pt, weight: "bold")
        #copy.record
        #v(15pt)
        #proof_item("400K+", copy.loc_label)
        #v(12pt)
        #line(length: 100%, stroke: 0.5pt + rgb("#a9c52f"))
        #v(12pt)
        #proof_item(copy.time, copy.time_label)
        #v(12pt)
        #line(length: 100%, stroke: 0.5pt + rgb("#a9c52f"))
        #v(12pt)
        #proof_item(copy.contract, copy.contract_label)
      ],
    )
  ]
  #v(0.8em)

  #let find_first_section(lines, i: 0) = if i >= lines.len() {
    none
  } else if lines.at(i).starts-with("## ") {
    i
  } else {
    find_first_section(lines, i: i + 1)
  }

  #let cv_path = if md_path == none {
      if lang == "ru" {
        "../profiles/cv/ru/CV_RU.MD"
      } else {
        "../profiles/cv/en/CV.MD"
      }
    } else {
      md_path
    }
  #let raw_md = read(cv_path).replace("\r\n", "\n").replace("\r", "\n")
  #let replaced_md = raw_md.replace("{NAME}", name)
  #let lines = replaced_md.split("\n")
  #let summary_start = find_first_section(lines)
  #let trimmed_lines = if summary_start == none {
    lines
  } else {
    lines.slice(summary_start)
  }
  #let replaced_md = trimmed_lines.join("\n")

  #let section_heading(body, first: false) = block(
    width: 100%,
    sticky: true,
    above: if first { 0em } else { 2.2em },
    below: 1em,
  )[
    #grid(
      columns: (auto, 1fr),
      column-gutter: 12pt,
      align: horizon,
      [#set text(fill: palette.text, size: 15pt, weight: "bold")
       #body],
      [#line(length: 100%, stroke: 0.6pt + palette.border)],
    )
  ]

  #let role_heading(body) = block(
    width: 100%,
    sticky: true,
    above: 1.8em,
    below: 0.65em,
  )[
    #line(length: 100%, stroke: 0.6pt + palette.border)
    #v(0.55em)
    #set text(fill: palette.text, size: 11.5pt, weight: "bold")
    #body
  ]

  #let render_body(md) = [
    #set text(size: 9.3pt, fill: palette.copy, weight: "regular")
    #set par(leading: 0.75em, spacing: 0.95em)
    #set list(
      indent: 0.75em,
      body-indent: 0.5em,
      spacing: 0.55em,
      marker: text(fill: palette.accent, weight: "bold")[•],
    )
    #set enum(indent: 0.75em, body-indent: 0.5em, spacing: 0.55em)
    #show strong: set text(fill: palette.text)
    #show emph: set text(fill: palette.muted)
    #show link: set text(fill: palette.link, weight: "bold")
    #show heading.where(level: 2): it => section_heading(it.body)
    #show heading.where(level: 3): it => role_heading(it.body)
    #cmarker.render(md)
  ]

  #let render_first_page(md) = [
    #let chunks = md.split("\n\n")
    #let opening = chunks.at(0).split("\n")
    #assert(
      chunks.len() >= 3 and opening.len() >= 2 and opening.at(0).starts-with("## "),
      message: "Summary must contain a heading and three paragraphs",
    )
    #set text(size: 9.3pt, fill: palette.copy, weight: "regular")
    #set par(leading: 0.75em, spacing: 0.95em)
    #section_heading(opening.at(0).slice(3), first: true)
    #block(
      width: 100%,
      breakable: true,
      above: 0em,
      below: 1.5em,
      stroke: (left: 2pt + palette.accent),
      inset: (left: 10pt),
    )[
      #set text(fill: palette.text, size: 10.3pt, weight: "regular")
      #set par(leading: 0.72em)
      #cmarker.render(opening.slice(1).join("\n"))
    ]
    #block(width: 100%, above: 0em, below: 1.5em)[
      #cmarker.render(chunks.at(1))
    ]
    #block(
      width: 100%,
      above: 0em,
      below: 1em,
      fill: palette.raised,
      radius: 6pt,
      inset: 9pt,
    )[
      #set text(fill: palette.text, size: 9pt, weight: "bold")
      #cmarker.render(chunks.at(2))
    ]
    #render_body(chunks.slice(3).join("\n\n"))
  ]

  #let render_pages(pages, i: 0) = if i >= pages.len() {
    []
  } else [
    #if i == 0 {
      render_first_page(pages.at(i))
    } else {
      render_body(pages.at(i))
    }
    #if i + 1 < pages.len() [
      #pagebreak()
      #render_pages(pages, i: i + 1)
    ]
  ]
  #render_pages(replaced_md.split("<!-- pdf-pagebreak -->"))
]
