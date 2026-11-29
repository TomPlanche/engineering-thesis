// Layout rules of the "Guide pour la rédaction du mémoire d'ingénieur" 2026-2027
// (assets/Guide_redaction_memoire_2026-2027_v2.pdf), as a theme of the template:
// a partial configuration, applied under the `config` of main.typ.

#import "./cover.typ": memoire-cover

#let guide-theme = (
    // "Police Times caractère de taille 12". Code keeps a monospaced font.
    fonts: (
        default: (name: ("Times New Roman", "Times"), weight: 400),
        title: (weight: 700),
        size: 12pt,
    ),
    // "Interligne 1,5": 1.5 times the single line height of Times (1.15 em), so 1.72 em
    // from one baseline to the next. Typst measures `leading` from the cap height
    // (0.66 em) of a line to the baseline of the next, hence 1.06 em.
    par: (leading: 1.06em, spacing: 1.6em, justify: true),
    // "Les marges [...] assez larges pour que 2 cm de marge blanche au moins soient
    // visibles quand le document est relié": glued binding takes up to 1 cm.
    page: (margin: (top: 2.5cm, right: 2.5cm, bottom: 2.5cm, left: 3cm)),
    // "Le titre de chaque tableau sera porté au-dessus ; les titres et les légendes de
    // chaque figure seront placés au-dessous."
    figures: (figure-caption: bottom, table-caption: top),
    // "(2.3) (troisième équation du chapitre 2)", "(A.10) (dixième équation de l'annexe A)"
    equations: (level: 1, numbering: "(1.1)", appendix-numbering: "(A.1)"),
    outline: (depth: 2),
    // "Couverture conforme au modèle"
    cover: (decorations: false, title: (size: 1.6em), subtitle: (size: 1.25em, weight: 400)),
    render: (cover: memoire-cover),
)

// Section 4 "RESUME": 200 words at most per abstract, 8 keywords at most.
#let abstract-limits = (max-words: 200, max-keywords: 8)
