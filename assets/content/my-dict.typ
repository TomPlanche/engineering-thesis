#import "./foreword.typ": foreword-fr, foreword-en
#import "./acronyms.typ": acronyms-title

#let my-dict = (
    // Cover page
    title: (
        fr: "Mémoire d'Ingénieur",
        en: "Engineer's Thesis",
    ),
    subtitle: (
        fr: "Faire passer le p99 de notre service le plus important sous la barre des 100ms.",
        en: "Bringing the p99 of our most important service below 100ms.",
    ),
    subsubtitle: (
        fr: "Maître d’apprentissage: Luis Valdez\nTuteur Enseignant: Faten Atigui",
        en: "Apprenticeship supervisor: Luis Valdez\nTutor: Faten Atigui",
    ),


    // Before content
    foreword-title: (
        fr: "Avant-propos",
        en: "Foreword",
    ),
    foreword: (
        fr: foreword-fr,
        en: foreword-en,
    ),
    acknowledgements-title: (
        fr: "Remerciements",
        en: "Acknowledgements",
    ),
    figure-list: (
        fr: "Liste des figures",
        en: "List of figures"
    ),
    table-list: (
        fr: "Liste des tableaux",
        en: "List of tables"
    ),
    acronym: (
        fr: "Acronyme",
        en: "Acronym",
    ),
    meaning: (
        fr: "Signification",
        en: "Meaning",
    ),
    acronyms-title: acronyms-title,
)
