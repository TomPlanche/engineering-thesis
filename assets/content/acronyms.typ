#import "@local/clean-cnam-template:2.0.0": t

// Wording of the guide: "Liste de sigles, acronymes et abréviations avec leurs définitions".
// A foreign acronym carries its French translation in the `fr` entry.
#let acronyms-title = (
    fr: "Liste des sigles, acronymes et abréviations",
    en: "List of Initialisms, Acronyms and Abbreviations",
)

// Terms of the Lineberty subject (topic-proposition/main.typ), in alphabetical order.
#let acronyms = (
    ([ADR], (
        fr: [Architecture Decision Record, enregistrement de décision d'architecture],
        en: [Architecture Decision Record],
    )),
    ([API], (
        fr: [Application Programming Interface, interface de programmation applicative],
        en: [Application Programming Interface],
    )),
    ([CI/CD], (
        fr: [Continuous Integration / Continuous Deployment, intégration et déploiement continus],
        en: [Continuous Integration / Continuous Deployment],
    )),
    ([Cnam], (
        fr: [Conservatoire national des arts et métiers],
        en: [Conservatoire national des arts et métiers, French National Conservatory of Arts and Crafts],
    )),
    ([DORA], (
        fr: [DevOps Research and Assessment, programme de recherche sur la performance de livraison logicielle],
        en: [DevOps Research and Assessment],
    )),
    ([FIP], (
        fr: [Formation d'ingénieurs en partenariat],
        en: [Formation d'ingénieurs en partenariat, engineering degree through apprenticeship],
    )),
    ([GCP], (
        fr: [Google Cloud Platform, plateforme d'informatique en nuage de Google],
        en: [Google Cloud Platform],
    )),
    ([GKE], (
        fr: [Google Kubernetes Engine, service Kubernetes géré de Google],
        en: [Google Kubernetes Engine],
    )),
    ([HTTP], (
        fr: [HyperText Transfer Protocol, protocole de transfert hypertexte],
        en: [HyperText Transfer Protocol],
    )),
    ([ISO/IEC], (
        fr: [Organisation internationale de normalisation / Commission électrotechnique internationale],
        en: [International Organization for Standardization / International Electrotechnical Commission],
    )),
    ([JSON], (
        fr: [JavaScript Object Notation, format d'échange de données],
        en: [JavaScript Object Notation, data interchange format],
    )),
    ([LTS], (
        fr: [Long-Term Support, version à support étendu],
        en: [Long-Term Support],
    )),
    ([MR], (
        fr: [Merge Request, demande de fusion],
        en: [Merge Request],
    )),
    ([REST], (
        fr: [REpresentational State Transfer, style d'architecture d'API],
        en: [REpresentational State Transfer, API architectural style],
    )),
    ([RGPD], (
        fr: [Règlement général sur la protection des données],
        en: [Règlement général sur la protection des données, General Data Protection Regulation (GDPR)],
    )),
    ([RSE], (
        fr: [Responsabilité sociétale des entreprises],
        en: [Responsabilité sociétale des entreprises, Corporate Social Responsibility (CSR)],
    )),
    ([SDK], (
        fr: [Software Development Kit, kit de développement logiciel],
        en: [Software Development Kit],
    )),
    ([VM], (
        fr: [Virtual Machine, machine virtuelle],
        en: [Virtual Machine],
    )),
)

#let acronyms-abreviations-list = table(
    columns: (auto, 1fr),
    stroke: 0.5pt,
    inset: (x: 8pt, y: 6pt),
    align: (center + horizon, left + horizon),
    table.header([*#t("acronym")*], [*#t("meaning")*]),
    ..acronyms.map(((acronym, meaning)) => (acronym, t(meaning))).flatten(),
)
