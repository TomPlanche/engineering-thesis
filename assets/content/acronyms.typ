#let acronyms-title = (
    fr: "Liste des acronymes et abréviations",
    en: "Acronyms and Abbreviations List",
)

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
