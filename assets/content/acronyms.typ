#import "@local/clean-cnam-template:2.0.0": t

// Wording of the guide: "Liste de sigles, acronymes et abréviations avec leurs définitions".
// A foreign acronym carries its French translation in the `fr` entry.
#let acronyms-title = (
    fr: "Liste des sigles, acronymes et abréviations",
    en: "List of Initialisms, Acronyms and Abbreviations",
)

#let acronyms = (
    ([API], (
        fr: [Application Programming Interface, interface de programmation applicative],
        en: [Application Programming Interface],
    )),
    ([APM], (
        fr: [Application Performance Monitoring, supervision des performances applicatives],
        en: [Application Performance Monitoring],
    )),
    ([CDN], (
        fr: [Content Delivery Network, réseau de diffusion de contenu],
        en: [Content Delivery Network],
    )),
    ([CI/CD], (
        fr: [Continuous Integration / Continuous Deployment, intégration et déploiement continus],
        en: [Continuous Integration / Continuous Deployment],
    )),
    ([Cnam], (
        fr: [Conservatoire national des arts et métiers],
        en: [Conservatoire national des arts et métiers, French National Conservatory of Arts and Crafts],
    )),
    ([CPU], (
        fr: [Central Processing Unit, processeur],
        en: [Central Processing Unit],
    )),
    ([DNS], (
        fr: [Domain Name System, système de noms de domaine],
        en: [Domain Name System],
    )),
    ([GC], (
        fr: [Garbage Collector, ramasse-miettes],
        en: [Garbage Collector],
    )),
    ([gRPC], (
        fr: [google Remote Procedure Call, protocole d'appel de procédure à distance],
        en: [google Remote Procedure Call],
    )),
    ([HTTP], (
        fr: [HyperText Transfer Protocol, protocole de transfert hypertexte],
        en: [HyperText Transfer Protocol],
    )),
    ([JSON], (
        fr: [JavaScript Object Notation, format d'échange de données],
        en: [JavaScript Object Notation, data interchange format],
    )),
    ([JWT], (
        fr: [JSON Web Token, jeton d'authentification signé],
        en: [JSON Web Token, signed authentication token],
    )),
    ([ORM], (
        fr: [Object-Relational Mapping, correspondance objet-relationnel],
        en: [Object-Relational Mapping],
    )),
    ([p99], (
        fr: [99#super[e] centile de la distribution des latences],
        en: [99#super[th] percentile of the latency distribution],
    )),
    ([REST], (
        fr: [REpresentational State Transfer, style d'architecture d'API],
        en: [REpresentational State Transfer, API architectural style],
    )),
    ([RGPD], (
        fr: [Règlement général sur la protection des données],
        en: [Règlement général sur la protection des données, General Data Protection Regulation (GDPR)],
    )),
    ([RPS], (
        fr: [Requests Per Second, requêtes par seconde],
        en: [Requests Per Second],
    )),
    ([RTT], (
        fr: [Round-Trip Time, temps d'aller-retour réseau],
        en: [Round-Trip Time],
    )),
    ([SLA], (
        fr: [Service Level Agreement, engagement contractuel de niveau de service],
        en: [Service Level Agreement, contractual service level commitment],
    )),
    ([SLI], (
        fr: [Service Level Indicator, indicateur de niveau de service],
        en: [Service Level Indicator],
    )),
    ([SLO], (
        fr: [Service Level Objective, objectif de niveau de service],
        en: [Service Level Objective],
    )),
    ([SQL], (
        fr: [Structured Query Language, langage de requête structuré],
        en: [Structured Query Language],
    )),
    ([TLS], (
        fr: [Transport Layer Security, protocole de chiffrement des échanges],
        en: [Transport Layer Security, encryption protocol for network traffic],
    )),
    ([TTFB], (
        fr: [Time To First Byte, temps jusqu'au premier octet],
        en: [Time To First Byte],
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
