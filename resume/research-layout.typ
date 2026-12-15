// Shared by the two extended CVs. The one-page editions are self-contained.
#let site = "https://www.raymondzylei.me"
#let github = "https://github.com/RaymondzyLei"
#let email = "raymond.zy.lei@outlook.com"
#let latin = (name: "New Computer Modern", covers: "latin-in-cjk")

#let cv(name, lang, body) = {
  let zh = lang == "zh"
  set document(author: name, title: name + if zh { " — 科研简历" } else { " — Curriculum Vitae" })
  set text(lang: lang, font: "New Computer Modern", size: 11pt)
  set text(region: "CN", font: (latin, "Noto Serif SC")) if zh
  set page(
    paper: "us-letter",
    margin: (x: 0.75in, top: 0.65in, bottom: 0.8in),
    footer: context [
      #set text(size: 9pt, fill: luma(80))
      #name #h(1fr) #counter(page).display("1 / 1", both: true)
    ],
  )
  let gap = if zh { 10pt } else { 7pt }
  set par(justify: false, leading: if zh { 0.8em } else { 0.55em }, spacing: gap)
  set list(body-indent: 9pt, spacing: gap)
  set grid(row-gutter: gap)
  show link: underline.with(offset: 1.5pt, stroke: 0.35pt)
  show heading: set block(
    above: 19pt, below: 10pt, width: 100%,
    inset: (bottom: 3pt), stroke: (bottom: 0.5pt),
  )
  show heading: set text(size: 11pt, weight: "regular")
  show heading: set text(font: "Noto Sans SC", weight: 600, tracking: 0.06em) if zh
  show strong: set text(weight: 600) if zh
  show emph: set text(font: (latin, "KaiTi", "Noto Serif SC")) if zh

  align(center)[
    #text(size: 22pt, weight: if zh { 650 } else { 400 }, tracking: if zh { 0.12em } else { 0em }, name)
    #v(7pt)
    #text(size: 10pt)[
      (86) 159 1853 0509 #h(5pt)·#h(5pt)
      #link("mailto:" + email, email) #h(5pt)·#h(5pt)
      #link(site + "/")[raymondzylei.me] #h(5pt)·#h(5pt)
      #link(github)[GitHub: RaymondzyLei]
    ]
  ]
  body
}

#let entry(title, date, body) = block(above: 15pt, breakable: false)[
  #grid(
    columns: (1fr, auto), column-gutter: 9pt,
    strong(title), text(size: 10pt, style: "italic", date),
  )
  #body
]

#let certificate(id, label) = link(site + "/files/" + id + "-certificate.pdf", label)

#let rows(..cells) = grid(
  columns: (auto, 1fr), column-gutter: 14pt,
  ..cells.pos(),
)
