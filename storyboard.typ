#let rows = 5
#let frame-width = 120mm
#let frame-ratio = 8 / 3

#set document(title: "絵コンテ用紙")
#set page(paper: "a4", margin: 10mm)
#set text(font: "BIZ UDPGothic", size: 8pt, lang: "ja")

#align(right, box(
  width: 24mm,
  height: 7mm,
  stroke: (bottom: 0.4pt),
  align(left + bottom, pad(bottom: 1.2mm)[ページ]),
))

#v(3mm, weak: true)

#block(height: 1fr, table(
  columns: (11mm, frame-width + 4mm, 1fr, 11mm),
  rows: (6mm,) + (1fr,) * rows,
  align: center + horizon,
  inset: 0mm,
  stroke: 0.4pt,
  table.header([カット], [画面], [内容・音], [秒数]),
  ..range(rows)
    .map(_ => (
      [],
      rect(width: frame-width, height: frame-width / frame-ratio, stroke: 0.8pt),
      [],
      [],
    ))
    .flatten(),
))
