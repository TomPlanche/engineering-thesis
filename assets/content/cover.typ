// Cover of the guide's "Modèle de couverture"
// (assets/Guide_redaction_memoire_2026-2027_v2.pdf, page 7).
//
// Used as the `render.cover` hook of the template, so the "cover-text" front-matter page
// repeats it. The data comes from `info.extra` (see main.typ), the language-dependent
// labels from my-dict.typ.

#import "@local/clean-cnam-template:2.0.0": author-names, long-date, translate

#let memoire-cover(cfg) = {
    let info = cfg.info
    let extra = info.extra
    let cover = cfg.cover
    let tr(key) = translate(key, dict: cfg.dict, lang: cfg.lang)
    // A field that is not known yet prints a dotted line to fill in
    let blank = box(width: 6cm, repeat[.])
    let or-blank(value) = if value in (none, "") { blank } else { value }

    let author = if cover.author.text != auto { cover.author.text } else { author-names(info.author).join(", ") }

    // Label and value on each side of the colon, as in the model
    let fields(..rows) = grid(
        columns: (1fr, 1fr),
        column-gutter: 0.4em,
        row-gutter: 0.6em,
        ..rows.pos().map(((name, value)) => (align(right, strong(name + " :")), align(left, value))).flatten(),
    )

    set align(center)
    set par(justify: false, leading: 0.65em, spacing: 0.65em, first-line-indent: 0pt)
    set text(font: cover.author.font, fill: cover.author.color)

    if info.logo != none {
        set image(height: 2.2cm)
        info.logo
        v(0.6cm)
    }

    text(weight: "bold", size: 1.15em)[CONSERVATOIRE NATIONAL DES ARTS ET MÉTIERS]
    linebreak()
    upper(extra.center)

    v(1fr)

    text(weight: "bold", size: 1.6em, tr("cover-memoire"))
    v(0.4cm)
    tr("cover-presented-for")
    v(0.2cm)
    text(weight: "bold", tr("cover-degree"))
    v(0.5cm)
    fields(
        (tr("cover-specialty"), extra.specialty),
        (tr("cover-track"), extra.track),
    )

    v(1fr)

    tr("cover-by")
    v(0.2cm)
    text(weight: cover.author.weight, size: cover.author.size, author)

    v(1fr)

    text(font: cover.title.font, weight: cover.title.weight, size: cover.title.size, fill: cover.title.color, cover.title.text)
    if cover.subtitle.text not in (none, "") {
        v(cover.spacing)
        text(font: cover.subtitle.font, weight: cover.subtitle.weight, size: cover.subtitle.size, fill: cover.subtitle.color, cover.subtitle.text)
    }

    v(1fr)

    [#tr("cover-defended-on") #if extra.defense-date == none { blank } else { long-date(extra.defense-date, lang: cfg.lang) }]

    v(1fr)

    text(weight: "bold")[JURY]
    v(0.3cm)
    // A member is a name, or `(name, role)`: "Faten Atigui, tuteur enseignant"
    let members = extra.jury.members
        .filter(m => m not in (none, ""))
        .map(m => if type(m) == dictionary { m.name + ", " + m.role } else { m })

    fields(
        (tr("cover-president"), or-blank(extra.jury.president)),
        (tr("cover-members"), if members.len() == 0 { blank } else { members.join(linebreak()) }),
    )

    v(0.5fr)
}
