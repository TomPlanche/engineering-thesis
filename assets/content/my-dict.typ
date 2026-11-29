#import "./foreword.typ": foreword-fr, foreword-en
#import "./acronyms.typ": acronyms-title

#let my-dict = (
    // Cover page ("Modèle de couverture" of the guide). The cover itself comes from
    // `memoire-cover` in the template: only the title of the thesis is written here.
    title: (
        fr: "Reprise et modernisation de la plateforme Lineberty dans la stack technique d'Affluences",
        en: "Takeover and modernisation of the Lineberty platform within the Affluences technical stack",
    ),
    // Jury. The FIP guide: "Font partie du jury un représentant du CFA, le tuteur
    // enseignant et le maître d'apprentissage". The president is not known yet.
    jury-tutor: (
        fr: "Faten Atigui, tuteur enseignant",
        en: "Faten Atigui, academic tutor",
    ),
    jury-supervisor: (
        fr: "Luis Valdez, maître d'apprentissage",
        en: "Luis Valdez, apprenticeship supervisor",
    ),

    // Labels of the cover (assets/content/cover.typ), worded after the guide's model.
    // Text that is the same in every language is written in cover.typ directly.
    cover-memoire: (
        fr: "MÉMOIRE",
        en: "THESIS",
    ),
    cover-presented-for: (
        fr: "présenté en vue d'obtenir",
        en: "submitted to obtain",
    ),
    cover-degree: (
        fr: "le DIPLÔME D'INGÉNIEUR",
        en: "the ENGINEERING DEGREE",
    ),
    cover-specialty: (
        fr: "SPÉCIALITÉ",
        en: "SPECIALTY",
    ),
    cover-track: (
        fr: "PARCOURS",
        en: "TRACK",
    ),
    cover-by: (
        fr: "par",
        en: "by",
    ),
    cover-defended-on: (
        fr: "Soutenu le",
        en: "Defended on",
    ),
    cover-president: (
        fr: "PRÉSIDENT",
        en: "CHAIR",
    ),
    cover-members: (
        fr: "MEMBRES",
        en: "MEMBERS",
    ),

    // Fourth cover (template `back-cover`): the reference line follows the guide's model
    back-cover-degree: (
        fr: "Mémoire d'Ingénieur C.N.A.M.",
        en: "C.N.A.M. Engineering Thesis",
    ),
    // Overrides of the template wording, after the guide
    abstract: (
        fr: "RÉSUMÉ",
        en: "ABSTRACT",
    ),
    websites: (
        fr: "Sites Internet consultés",
        en: "Websites consulted",
    ),
    accessed: (
        fr: "site consulté le",
        en: "accessed on",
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
    // Overrides the template wording ("Table des figures") with the guide's
    figures: (
        fr: "Liste des figures",
        en: "List of figures",
    ),
    tables: (
        fr: "Liste des tableaux",
        en: "List of tables",
    ),
    acronym: (
        fr: "Sigle / acronyme",
        en: "Acronym",
    ),
    meaning: (
        fr: "Signification",
        en: "Meaning",
    ),
    acronyms-title: acronyms-title,
    glossary-title: (
        fr: "Glossaire",
        en: "Glossary",
    ),

    // Body, after the plan of the guide (section 1.2 "Le corps du texte")
    chapter-problems: (
        fr: "Problèmes posés et travaux antérieurs",
        en: "Problem statement and previous work",
    ),
    chapter-solutions: (
        fr: "Solutions proposées",
        en: "Proposed solutions",
    ),
    chapter-results: (
        fr: "Résultats et discussion",
        en: "Results and discussion",
    ),
    chapter-conclusion: (
        fr: "Conclusion et perspectives",
        en: "Conclusion and outlook",
    ),
    appendix-rse: (
        fr: "Dimension RSE",
        en: "Corporate social responsibility",
    ),
    appendix-international: (
        fr: "Dimension internationale",
        en: "International dimension",
    ),
)
