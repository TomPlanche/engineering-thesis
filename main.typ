#import "@local/clean-cnam-template:2.0.0": *

#import "typst-custom-outline/outline.typ": tree-outline
#import "assets/content/my-dict.typ": my-dict
#import "assets/content/acronyms.typ": acronyms-abreviations-list

#let main-color = "#0B2630"
#let print = false

#let cover-text = [
    #t("title") \
    "#t("subtitle")" \
    #t("subsubtitle") \
    2026-2027
]

#show: clean-cnam-template.with(config: (
    dict: my-dict,
    lang: sys.inputs.at("lang", default: "fr"),
    info: (
        author: (
            email: "tomplanche@icloud.com",
            name: "Tom Planche",
            orcid: "0009-0005-6032-3201"
        ),
        logo: image("./assets/cnam_logo.svg"),
        start-date: none,
        year: 2026,
    ),
    colors: (
        primary: main-color,
    ),
    fonts: (
        default: (name: "Zed Plex Sans", weight: 400),
        inline-raw: (name: "Monaspace Krypton", weight: 400),
        title: (name: "Monaspace Krypton", weight: 700),
    ),
    cover: (
        title: (
            text: my-dict.title,

            align: left,
            font: "Monaspace Krypton",
            weight: 700,
        ),
        subtitle: (
            text: my-dict.subtitle,

            align: left,
            font: "Monaspace Krypton",
            size: 18pt,
            weight: 700,
        ),
        subsubtitle: (
            text: my-dict.subsubtitle,

            align: right,
            font: "Monaspace Krypton",
            size: 12pt,
            weight: 400,
        ),
        second-logo: (
            dx: 5pt,
            image: image("./assets/affluences_logo.png"),
            scale: .8,
        ),
    ),
    outline: (
        custom: tree-outline(
            symbol-font: "Monaspace Krypton",
            text-font: "Monaspace Krypton",
            number-font: "Monaspace Krypton",
            text-size: 1.35em,
            max-depth: 2,
            color: main-color,
            exclude-children: ("Glossaire",),
        ),
    ),
    front-matter: (pages: (
        "blank",
        (title: "", body: cover-text, outlined: false),
        (title: t("foreword-title"), body: [Blabla.], outlined: false),
        (title: t("acknowledgements-title"), body: [Merki ^^.], outlined: false),
        "outline",
        "figures",
        "tables",
        (title: t("acronyms-title"), body: acronyms-abreviations-list, outlined: false),
    )),
    page: (
        numbering-from: "intro",
    ),
    print: print,
))

= Introduction <intro>

= `P99` ?
