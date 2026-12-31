// Content from JSON. See data.typ and inline.typ for the other two ways to write it.
#import "@preview/pepe-resume:0.1.0": cv, sde

#sde( // one page; use `cv` for the full version
  json("resume.json"),
  link-style: "labels", // or "icons"
  hide: (), // e.g. ("achievements", "highlights.title", "projects.tech")
  accent: rgb("#000080"),
  text-size: 9.6pt,
  margin: (x: 1cm, y: 0.3cm),
)
