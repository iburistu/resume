#let data = yaml(sys.inputs.at("data", default: "resume.yaml"))
#set document(title: "Linkletter_Resume", author: "Zachary Linkletter")

#set page(paper: "us-letter", margin: 0.5in, numbering: none)
#set text(size: 10.5pt)
#set par(spacing: 0.65em, leading: 0.5em)
#set list(marker: [--], spacing: 0.65em + 2pt, indent: 1.2em, body-indent: 0.5em)
#set grid(column-gutter: 1em)
#show link: underline.with(stroke: 0.5pt + luma(110), offset: 2pt)

#let section(title, above: 1.6em) = block(above: above, below: 0.5em, {
  text(size: 1.55em, weight: "bold", title)
  v(-0.6em)
  line(length: 100%, stroke: 0.5pt + luma(110))
})

#let highlight(h) = if type(h) == str { h } else [*#h.label:* #h.text]

// v(1fr) spacers share the page's leftover height so the page always fills
#let role(r) = {
  v(0.8em)
  // h(1fr) instead of a grid keeps title before date in the PDF text order (ATS parsing)
  [*#r.title* #h(1fr) #text(size: 0.9em, style: "italic")[#r.start -- #r.end]]
  if "subtitle" in r [ \ #emph(r.subtitle)]
  v(0.1em)
  list(..r.highlights.map(highlight))
}

#let employer(e) = {
  block(above: 1em, below: 0.4em)[
    #text(size: 1.25em, weight: "bold", e.employer)
    #if "note" in e [#text(size: 0.9em, style: "italic")[(#e.note)]]
  ]
  for (i, r) in e.roles.enumerate() { if i > 0 { v(1fr) }; role(r) }
}

#let education(ed) = {
  let rt = (ed.location, "Graduated " + ed.graduated, "GPA: " + ed.gpa)
  block[#text(size: 1.2em, weight: "bold", ed.school) #h(1fr) #rt.at(0)]
  for (i, d) in ed.degrees.enumerate() { block(above: 0.4em)[#emph(d) #h(1fr) #rt.at(i + 1)] }
}

#let c = data.contact
#text(size: 2.488em)[#data.name]
#v(-0.5em)
// show URLs without scheme, "www.", or trailing slash
#let url(u) = link(u, u.replace(regex("^https?://(www\.)?|/$"), ""))
#(
  c.location,
  link("mailto:" + c.email, c.email),
  ..if "phone" in c { (c.phone,) },
  url(c.website),
  ..if "linkedin" in c { (url(c.linkedin),) },
).join([~~|~~])

#section(above: 1.2em)[Work Experience]
#for (i, e) in data.work.enumerate() { if i > 0 { v(1.5fr) }; employer(e) }

#v(1.5fr)
#section[Education]
#for ed in data.education { education(ed) }

#v(1.5fr)
#section[Technical Skills]
#for s in data.skills { block(above: 0.8em, below: 0.8em)[*#s.label:* #s.text] }

#context assert(counter(page).final().first() == 1, message: "resume overflowed to 2 pages")
