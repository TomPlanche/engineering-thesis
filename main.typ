#import "@local/clean-cnam-template:2.0.0": *

#import "typst-custom-outline/outline.typ": tree-outline
#import "assets/content/my-dict.typ": my-dict
#import "assets/content/acronyms.typ": acronyms-abreviations-list
#import "assets/content/glossary.typ": glossary
#import "assets/content/abstract.typ": abstracts
#import "assets/content/websites.typ": websites
#import "assets/content/guide-theme.typ": abstract-limits, guide-theme

// Layout rules: "Guide pour la rédaction du mémoire d'ingénieur" 2026-2027
// (assets/Guide_redaction_memoire_2026-2027_v2.pdf). `guide-theme` applies Times 12 pt,
// line spacing 1.5, the binding margin, table titles above tables, equations
// "(2.3)" / "(A.10)" and the cover of the guide's model (assets/content/cover.typ).

#let main-color = "#0B2630"
#let print = false

#let lang = sys.inputs.at("lang", default: "fr")
// Plain (not contextual) translation, for the headings of the body: their text also
// becomes the PDF bookmarks.
#let tx(key) = my-dict.at(key).at(lang)

#show: clean-cnam-template.with(theme: guide-theme, config: (
    dict: my-dict,
    lang: lang,
    info: (
        title: my-dict.title,
        author: (
            email: "tomplanche@icloud.com",
            name: "Tom Planche",
            orcid: "0009-0005-6032-3201"
        ),
        logo: image("./assets/cnam_logo.svg"),
        start-date: none,
        year: 2027,
        // Read by the cover (assets/content/cover.typ)
        extra: (
            center: "Paris",
            // TODO: check the exact wording of the specialty and the track
            specialty: "Informatique",
            track: "Informatique et systèmes d'information",
            defense-date: none,
            jury: (
                president: none,
                members: (my-dict.jury-tutor, my-dict.jury-supervisor),
            ),
        ),
    ),
    colors: (
        primary: main-color,
    ),
    fonts: (
        // Times everywhere (guide-theme); code keeps a monospaced font
        inline-raw: (name: "Monaspace Krypton", weight: 400),
    ),
    cover: (
        // "(NOM, Prénom)" on the cover; the PDF metadata keeps "Tom Planche"
        author: (text: "PLANCHE Tom"),
    ),
    outline: (
        custom: tree-outline(
            symbol-font: "Monaspace Krypton",
            text-font: "Times New Roman",
            number-font: "Times New Roman",
            text-size: 1.2em,
            max-depth: 2,
            color: main-color,
            exclude-children: ("Glossaire",),
        ),
    ),
    // Order of the guide (section 1.1): cover, acknowledgements, table of contents, list of
    // figures, list of tables, list of acronyms, glossary. The blank page, the repeated
    // cover and the foreword come from the FIP guide.
    front-matter: (pages: (
        "blank",
        "cover-text",
        (title: t("foreword-title"), body: t("foreword"), outlined: false),
        (title: t("acknowledgements-title"), body: [Merki ^^.], outlined: false),
        "outline",
        "figures",
        "tables",
        (title: t("acronyms-title"), body: acronyms-abreviations-list, outlined: false),
        (title: t("glossary-title"), body: glossary, outlined: false),
    )),
    page: (
        numbering-from: "intro",
    ),
    print: print,
))

// --- Body: plan of the guide, section 1.2 ---------------------------------------------
// 100 pages at most. Every figure and table carries a number and is called in the text.

= Introduction <intro>

// The company, the context of the study, the objectives compared with previous work.
// End with the content of the rest of the document, chapter by chapter.

= `P99` ?

= #tx("chapter-problems")

// Bibliographic study: synthesis and critical sense.

= #tx("chapter-solutions")

// The proposed solutions and their implementation, with what it takes to replicate them.

= #tx("chapter-results")

// Concise results, then a discussion in the current scientific context.

= #tx("chapter-conclusion")

// The results in a wider frame (industrial applications, economic estimates), then ideas
// for further work.

// --- Appendices: "désignées par des lettres majuscules" -------------------------------
// The RSE and international dimensions are mandatory (guide annexes 1 and 2). They can
// also go inside the chapters above; the jury reads them in either place.
#show: appendix

= #tx("appendix-rse")

// Guide annexe 1. Ideas: environmental impact of the platform, ISO 26000, UN SDGs,
// data protection and the responsibility of the engineer. Use 3 RSE sources at least.

= #tx("appendix-international")

// Guide annexe 2. Ideas: international standards (OpenAPI, ISO), practices of foreign
// companies (Stripe, Airbnb), technology watch. Use 3 international sources at least.

// --- Bibliography, at the end of the document -------------------------------------
// Numeric style of the guide: "[1]" in the text, entries in order of first citation.
#bibliography("assets/content/refs.bib", style: "assets/styles/cnam-memoire.csl")

#webography(websites)

// --- Fourth cover: abstracts and keywords, French then English ----------------------
#back-cover(
    reference: [#tx("title"). #tx("back-cover-degree"), Paris 2027.],
    abstracts: abstracts,
    ..abstract-limits,
)
