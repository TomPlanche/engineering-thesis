#import "./foreword.typ": foreword-fr, foreword-en
#import "./acronyms.typ": acronyms-title

#let my-dict = (
    // Cover page
    title: (
        fr: "Mémoire d'Ingénieur",
        en: "Engineer's Thesis",
    ),
    subtitle: (
        fr: "Sous-titre",
        en: "Subtitle",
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
    acronyms-title: acronyms-title,
)
