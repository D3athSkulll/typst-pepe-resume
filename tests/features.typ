// Compiles only if every check holds:  typst compile --root . tests/features.typ
#import "/lib.typ": cv, kit, resume, sde
#import "/src/data.typ": rich, show-date, show-range, to-length, to-url, shown

// — Text —
#let plain(it) = if type(it) == str { it } else if it.has("text") { it.text } else if it.has("children") {
  it.children.map(plain).join()
} else if it.has("body") { plain(it.body) } else if it.func() == smartquote { "'" } else { " " }
#let r = rich.with(link-to: (url, label) => [«#to-url(url)|#label»])
#assert.eq(plain(r("C# costs $5 @ x86_64 <b> ~1 // [x] a_b")), "C# costs $5 @ x86_64 <b> ~1 // [x] a_b")
#assert.eq(plain(r("5* hotel")), "5* hotel")
#assert.eq(plain(r("mAP\\@50")), "mAP@50")
#assert.eq(plain(r("- not a list")), "- not a list")
#assert.eq(plain(r("2024. Not a list")), "2024. Not a list")
#assert.eq(r("*b*"), [*b*])
#assert.eq(r("`a_[b](c)`"), [`a_[b](c)`])
#assert.eq(plain(r("see [the *repo*](github.com/x_y) now")), "see «https://github.com/x_y|the repo» now")
#assert.eq(plain(r("#link(\"https://a.b/?q=1&z=_2\")[here].")), "«https://a.b/?q=1&z=_2|here».")

// — Values —
#assert.eq(to-url("a@b.com"), "mailto:a@b.com")
#assert.eq(to-url("+91 839-05"), "tel:+9183905")
#assert.eq(to-url("medium.com/@me"), "https://medium.com/@me")
#assert.eq(to-length("-9.5pt"), -9.5pt)
#assert.eq(show-date("2024", ""), "2024")
#assert.eq(show-date((3, 2024), "[month]/[year]"), "03/2024")
#assert.eq(show-range((from: "2024-03", to: "2024-03"), "[month]", "Now"), "03")
#assert.eq(show-range((from: "2024-03", to: none), "[month]", "Now"), "03 – Now")
#assert.eq(shown(("a", "", " ", (text: "b", visible: false))), ("a",))

// — Whole documents —
#let data = json("/template/resume.json")
#let blank = data + (highlights: data.highlights + ("",))
#sde(blank)
#cv(data, link-style: "icons", project-order: ("Backend",), ..json("settings.json"))
#cv(data, hide: ("contact", "summary", "highlights.title", "projects.links", "projects.tech", "experience.subtitle", "education.score"))
#cv(json("standard.json"))
#sde((name: "Only A Name"))

// — Highlights too long for one line, icons and hiding in the inline style —
#let (section, entry, highlights, links, to) = kit(link-style: "icons")
#section("Highlights")[#highlights(..range(9).map(i => "A longer highlight " + str(i)))]
#section("No heading", heading: false)[Text with #to("github.com/x")[words] and #to("github.com/x") alone.]
#section("Hidden", visible: false)[HIDDEN]
#section("Entries")[
  #entry("Kept")[- One#links(("youtu.be/x", "Video"))]
  #entry("Hidden", visible: false)[- HIDDEN]
]
