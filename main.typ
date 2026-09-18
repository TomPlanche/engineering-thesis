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

#let acronyms = (
    ([API], [Application Programming Interface, interface de programmation applicative]),
    ([APM], [Application Performance Monitoring, supervision des performances applicatives]),
    ([CDN], [Content Delivery Network, réseau de diffusion de contenu]),
    ([CI/CD], [Continuous Integration / Continuous Deployment, intégration et déploiement continus]),
    ([Cnam], [Conservatoire national des arts et métiers]),
    ([CPU], [Central Processing Unit, processeur]),
    ([DNS], [Domain Name System, système de noms de domaine]),
    ([GC], [Garbage Collector, ramasse-miettes]),
    ([gRPC], [google Remote Procedure Call, protocole d'appel de procédure à distance]),
    ([HTTP], [HyperText Transfer Protocol, protocole de transfert hypertexte]),
    ([JSON], [JavaScript Object Notation, format d'échange de données]),
    ([JWT], [JSON Web Token, jeton d'authentification signé]),
    ([ORM], [Object-Relational Mapping, correspondance objet-relationnel]),
    ([p99], [99#super[e] centile de la distribution des latences]),
    ([REST], [REpresentational State Transfer, style d'architecture d'API]),
    ([RGPD], [Règlement général sur la protection des données]),
    ([RPS], [Requests Per Second, requêtes par seconde]),
    ([RTT], [Round-Trip Time, temps d'aller-retour réseau]),
    ([SLA], [Service Level Agreement, engagement contractuel de niveau de service]),
    ([SLI], [Service Level Indicator, indicateur de niveau de service]),
    ([SLO], [Service Level Objective, objectif de niveau de service]),
    ([SQL], [Structured Query Language, langage de requête structuré]),
    ([TLS], [Transport Layer Security, protocole de chiffrement des échanges]),
    ([TTFB], [Time To First Byte, temps jusqu'au premier octet]),
)

#let acronyms-abreviations-list = table(
    columns: (auto, 1fr),
    stroke: 0.5pt,
    inset: (x: 8pt, y: 6pt),
    align: (center + horizon, left + horizon),
    table.header([*Acronyme*], [*Signification*]),
    ..acronyms.flatten(),
)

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
        (title: "Avant-propos", body: [Blabla.], outlined: false),
        (title: "Remerciements", body: [Merki ^^.], outlined: false),
        "outline",
        "figures",
        "tables",
        (title: "Liste des acronymes et abréviations", body: acronyms-abreviations-list, outlined: false),
    )),
    page: (
        numbering-from: "intro",
    ),
    print: print,
))

= Introduction <intro>
