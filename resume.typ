#let data = yaml(sys.inputs.at("data", default: "resume.yaml"))

#set page(paper: "us-letter", margin: 0.5in, numbering: none)
#set text(size: 10.5pt)
#set par(spacing: 0.65em, leading: 0.5em)
#set list(marker: [--], spacing: 0.5em + 2pt, indent: 1.2em, body-indent: 0.5em)
#set grid(column-gutter: 1em)

#let section(title, above: 1em) = block(above: above, below: 0.5em, {
  set text(size: 1.44em, weight: "bold")
  underline(offset: 1.8pt, evade: true, title)
})

#let highlight(h) = if type(h) == str { h } else [*#h.label:* #h.text]

#let role(r) = {
  v(0.5em)
  grid(
    columns: (1fr, auto),
    [*#r.title*#if "subtitle" in r [ \ #r.subtitle]],
    text(size: 0.9em, style: "italic")[#r.start -- #r.end],
  )
  v(0.1em)
  list(..r.highlights.map(highlight))
}

#let employer(e) = {
  block(above: 1em, below: 0.4em)[
    #text(size: 1.2em, weight: "bold", e.employer)
    #if "note" in e [#text(size: 0.9em, style: "italic")[(#e.note)]]
  ]
  for r in e.roles { role(r) }
}

#let education(ed) = {
  let rt = (ed.location, "Graduated " + ed.graduated, "GPA: " + ed.gpa)
  grid(
    columns: (1fr, auto),
    row-gutter: 0.4em,
    align: (x, _) => if x == 1 { right } else { left },
    text(size: 1.2em, weight: "bold", ed.school), rt.at(0),
    ..ed.degrees.enumerate().map(((i, d)) => (emph(d), rt.at(i + 1))).flatten(),
  )
}

#let c = data.contact
#text(size: 2.488em)[#data.name]
#v(-0.5em)
#if "phone" in c {
  (
    c.location,
    link("mailto:" + c.email, c.email),
    c.phone,
    link(c.website, c.website),
  ).join(h(1fr) + [|] + h(1fr))
} else {
  // no phone: email is centred on the page; each | sits mid-gap
  grid(
    columns: (1fr, auto, 1fr),
    column-gutter: 0pt,
    c.location + h(1fr) + [|] + h(1fr),
    link("mailto:" + c.email, c.email),
    h(1fr) + [|] + h(1fr) + link(c.website, c.website),
  )
}

#section(above: 1.0em)[Work Experience]
#for e in data.work { employer(e) }

#section[Education]
#for ed in data.education { education(ed) }

#section[Technical Skills]
#for s in data.skills [*#s.label:* #s.text \ ]

#context assert(counter(page).final().first() == 1, message: "resume overflowed to 2 pages")
