#import "@local/clean-cnam-template:2.0.0": *

#import "typst-custom-outline/outline.typ": tree-outline

#let main-color = "#0B2630"
#let print = false

#let cover-text = [
    Mémoire d'ingénieur. \
    "Faire passe le p99 de notre service le plus important sous la barre des 100ms." \
    Maître d'apprentissage: Luis Valdez \
    Tuteur enseignant: Faten Atigui
    2026-2027
]

#show: clean-cnam-template.with(config: (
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
            text: "Mémoire d'ingénieur.",

            align: left,
            font: "Monaspace Krypton",
            weight: 700,
        ),
        subtitle: (
            text: "Faire passe le p99 de notre service le plus important sous la barre des 100ms.",

            align: left,
            font: "Monaspace Krypton",
            size: 18pt,
            weight: 700,
        ),
        subsubtitle: (
            text: "Maître d’apprentissage: Luis Valdez\nTuteur Enseignant: Faten Atigui",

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
      "outline",
      "figures",
      "tables",
    )),
    page: (
        numbering-from: 7,
    ),
    print: print,
))

= Zobzobob
