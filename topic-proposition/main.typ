#import "@local/clean-cnam-template:2.0.0": *

#import "../assets/content/variables.typ": *

#import "../typst-custom-outline/outline.typ": tree-outline
#import "./my-dict.typ": my-dict
#import "./gantt.typ": gantt

#let main-color = "#0B2630"
#let print = false

#show: clean-cnam-template.with(
    theme: presets.article,
    config: (
        lang: sys.inputs.at("lang", default: "fr"),
        info: (
            author: (
                email: "tomplanche@icloud.com",
                name: "Tom Planche",
                orcid: "0009-0005-6032-3201"
            ),
            logo: image("../assets/cnam_logo.svg"),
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
                image: image("../assets/affluences_logo.png"),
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
        print: print,
    ),
)

#set terms(separator: [~:#h(0.4em)], tight: true)
#set table(
    stroke: 0.4pt + luma(180),
    inset: 6pt,
    align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
)
#show table: set text(size: 0.88em)
#show table: set par(justify: false)
#show table.cell.where(y: 0): strong
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: table): set block(breakable: true)

= Coordonnées

== Candidat

/ Nom: #link("https://tomplanche.com/", "Tom Planche")
/ Adresse: 21 rue Saint-Clément, 93200 Saint-Denis
/ Téléphone: 06 50 76 35 76
/ Courriel: #link("mailto:tomplanche@icloud.com", "tomplanche@icloud.com")
/ Entreprise: #affluences-link, équipe Internal Services
/ Fonction: apprenti ingénieur, développeur backend

== Maître d'apprentissage

/ Nom: Luis Valdez
/ Courriel: #link("mailto:luis.valdez@affluences.com", "luis.valdez@affluences.com")

Luis Valdez est l'interlocuteur du tuteur enseignant et le responsable du sujet dans l'entreprise. Il porte aussi l'epic RD-1573, qui encadre le cœur du sujet. Aucun changement de maître d'apprentissage, de service ou d'entreprise n'est à signaler.

== Tuteur enseignant

/ Nom: Faten Atigui

= Titre du sujet

#my-block(width: 100%)[
    *Reprise et modernisation de la plateforme Lineberty dans la stack technique d'Affluences~: migration progressive des services backend vers TypeScript*
]

= Description du sujet

== Thématique

Le sujet relève du génie logiciel. Il porte sur la modernisation d'un système existant en production~: réduction de la dette technique @kruchten2012, typage statique et contrats d'API. Il s'inscrit dans un projet plus vaste, l'intégration de la plateforme Lineberty dans la stack technique d'Affluences.

== Contexte

#affluences-link édite des solutions de mesure de fréquentation et de réservation pour les lieux qui reçoivent du public. Début 2026, Affluences a racheté Lineberty, une plateforme de file d'attente virtuelle et de prise de tickets. Les clients de Lineberty incluent Disney, La Poste, Keolis, Transdev et Chanel. Certains clients, comme Disney, appellent directement les API de la plateforme.

Depuis le rachat, l'équipe intègre Lineberty dans la stack technique d'Affluences. Le premier semestre 2026 a porté sur le produit, avec la refonte de l'interface d'administration (Admin V4.0). Depuis juillet 2026, l'équipe industrialise la plateforme~: migration de GitHub vers GitLab, déploiement automatisé avec Argo CD, passage des machines virtuelles vers Kubernetes (GKE), optimisation des logs et fiabilisation des mises à jour à chaud. Ces chantiers portent sur l'infrastructure. Le code applicatif, lui, n'est pas encore modernisé.

Le 4 novembre 2026, j'ai mesuré la branche par défaut (`master` ou `main`) de chaque dépôt avec un script d'inventaire en lecture seule. Cet état des lieux sert de référence au projet. Les chiffres de lignes comptent les lignes non vides~:

- 46 projets~: 15 services backend, 10 bibliothèques, 19 outils, 1 interface web et 1 projet archivé~;
- 13 des 15 services backend sont en JavaScript (CommonJS et Express), soit environ 102 000 lignes~; seuls 2 services sont en TypeScript~;
- 14 des 15 services backend tournent sur une version de Node.js hors support @node-release~: `appBooking`, le service central, sur Node.js 16 (fin de support en 2023), et 13 services sur Node.js 20 (fin de support en avril 2026)~;
- la bibliothèque interne `lb-internal-sdk` existe en 8 versions différentes chez ses 17 consommateurs, et 3 d'entre eux la chargent encore depuis l'ancien dépôt GitHub~;
- des bibliothèques obsolètes restent très présentes~: `moment` dans 10 projets, `bluebird` dans 7 et `request` dans 2~;
- aucune mesure de la couverture de tests n'est disponible.

Cet état pose trois problèmes. D'abord, les contrats d'API entre les services, et avec les clients, sont implicites~: une erreur de type n'apparaît qu'à l'exécution, donc souvent en production. Une étude estime qu'un typage statique détecte environ 15~% des bogues de projets JavaScript publics @gao2017. Ensuite, les versions de Node.js hors support exposent la plateforme à des failles sans correctif. Enfin, l'écart entre les stacks de Lineberty et d'Affluences freine le partage d'outils, de bibliothèques et de compétences. L'epic RD-1573 «~Consolidation technique des projets Lineberty~» vise justement à uniformiser ces stacks et à typer toutes les API.

== Problématique

Comment migrer vers TypeScript des services Node.js en production, sans interruption de service ni régression pour des clients critiques, et mesurer le gain de qualité obtenu~?

== Objectifs

Le tableau suivant résume le cahier des charges. Chaque objectif a un livrable et une mesure de réussite.

#figure(
    table(
        columns: (auto, 1fr, 1fr),
        table.header[Objectif][Livrable][Mesure de réussite],
        [O1. État des lieux], [Inventaire figé, couverture de tests mesurée, criticité de chaque service], [Valeurs de référence pour tous les indicateurs],
        [O2. Stratégie], [Stratégie de migration, décisions d'architecture (ADR), configuration TypeScript et ESLint commune], [Stratégie validée par le maître d'apprentissage],
        [O3. `lb-internal-sdk`], [Bibliothèque typée, publiée en une seule version], [Versions en usage~: de 8 à 1],
        [O4. `appBooking`], [Service en TypeScript, sur une version LTS de Node.js], [100~% des fichiers en TypeScript, mode strict sur le cœur de la réservation],
        [O5. Contrats d'API], [Un schéma par route~: type, validation des entrées, documentation OpenAPI], [Part des routes couvertes par un schéma],
        [O6. Intégration continue], [Vérification des types et du lint dans GitLab CI], [Aucune merge request fusionnée avec une erreur de type],
        [O7. Mise en production], [Déploiements progressifs des lots migrés], [Aucune interruption de service due à la migration, couverture de tests supérieure à 60~% sur le périmètre (RD-1660)],
    ),
    caption: [Objectifs, livrables et mesures de réussite],
)

Environ 129 000 lignes de JavaScript, hors tests, restent à migrer. Ce volume dépasse ce qu'une personne peut migrer en quatre mois. Le choix du périmètre est donc une décision d'ingénierie, que le mémoire justifiera. Le périmètre commence par `lb-internal-sdk`~: 17 projets l'utilisent, donc son typage profite à tous. Il continue avec `appBooking`, environ 31 700 lignes~: c'est le service le plus central, il tourne encore sur Node.js 16 et il a une bonne base de tests (0,82 ligne de test par ligne de code). Si le calendrier le permet, `appAuth` complète le périmètre~: avec environ 18 900 lignes, c'est le deuxième service en volume, et 26 projets le citent.

== Contribution personnelle

Le rachat et la décision d'intégrer Lineberty ne relèvent pas de mon rôle. Ils forment le contexte du mémoire. Ma contribution comporte deux phases.

*Phase de stabilisation (réalisée).* Lors des mises à jour progressives (rolling upgrades), les services renvoyaient des erreurs 503. Ces erreurs touchaient les clients branchés aux API, dont Disney. Dans l'epic RD-1678, j'ai traité 25 des 28 tickets, de juillet à septembre 2026~: analyse du problème (INT-4501), conception des sondes Kubernetes @k8s-probes dans `lb-internal-sdk` et `lb-nestjs-sdk`, déploiement sur une vingtaine de services, puis traitement d'un incident après déploiement (INT-4629). J'ai aussi amélioré les logs de 4 services (RD-1615) et migré 6 projets vers GitLab (RD-1533).

*Phase de modernisation (à conduire).* Je porte la migration de bout en bout~: audit, stratégie, développement, qualification, mise en production et suivi des indicateurs. Le maître d'apprentissage valide la stratégie et arbitre les priorités. L'équipe relit les merge requests et gère l'infrastructure.

Les deux phases sont liées. Les sondes rendent les rolling upgrades fiables @sre2016. Cette fiabilité permet de mettre en production souvent et par petits lots, ce que la migration exige.

== Modalités de réalisation

+ *Audit.* Je complète l'inventaire de référence du 4 novembre 2026. Je mesure la couverture de tests réelle des projets prioritaires. Je qualifie la criticité métier de chaque service avec l'équipe.
+ *Conception.* Je rédige la stratégie de migration et les décisions d'architecture (ADR). L'ordre de migration suit le graphe des dépendances internes, la criticité et la couverture de tests. La migration reste incrémentale, sur le principe du «~figuier étrangleur~» @fowler-strangler~: JavaScript et TypeScript coexistent (option `allowJs`), puis le mode strict s'active option par option @ts-migrating.
+ *Outillage.* J'ajoute à GitLab CI la vérification des types et une configuration ESLint commune. Un outil de conversion automatique comme ts-migrate @ts-migrate peut produire une première passe, comme dans d'autres migrations à grande échelle @stripe-ts.
+ *Migration.* Chaque merge request convertit un petit lot de fichiers, sans changement fonctionnel @fowler2018. Avant de migrer un module peu testé, j'écris des tests de caractérisation @feathers2004.
+ *Contrats d'API.* Je définis un schéma unique par route. Ce schéma donne le type statique, la validation des entrées et la documentation OpenAPI @openapi. Le choix de l'outil de schéma fait partie de la conception.
+ *Qualification et mise en production.* Chaque lot passe en recette, puis en production par rolling update avec Argo CD. Un retour arrière reste possible à chaque étape.
+ *Mesure.* Je compare les indicateurs avant et après la migration. Je les relie au modèle de qualité ISO/IEC 25010 @iso25010 et aux indicateurs de livraison DORA @accelerate2018. Je confronte aussi mes résultats aux études sur la qualité des projets TypeScript @bogner2022.

La plateforme traite des données de visiteurs. Le RGPD @rgpd est donc une contrainte de conception (articles 25 et 32), et non un livrable~: les tests et l'environnement de développement n'utilisent pas de données de production non anonymisées, et les logs ne contiennent pas de données personnelles.

== Environnement technique

/ Langages: JavaScript (CommonJS), TypeScript
/ Exécution: Node.js 16 à 24~; cible~: la version LTS courante (RD-1684)
/ Frameworks: Express, NestJS
/ Données: MongoDB, messagerie Pub/Sub
/ Infrastructure: Google Cloud Platform, Kubernetes (GKE), Argo CD
/ Outils: GitLab et GitLab CI, Jira, ESLint, Docker
/ Bibliothèques internes: `lb-internal-sdk`, `lb-nestjs-sdk`, `@affluences/commons`

== Risques et remédiations

#figure(
    table(
        columns: (1fr, 1.6fr),
        table.header[Risque][Remédiation],
        [Régression en production chez un client critique], [Petits lots sans changement fonctionnel, tests, recette, déploiement progressif avec sondes, retour arrière avec Argo CD],
        [Couverture de tests insuffisante], [Mesure de la couverture avant la migration, tests de caractérisation sur les modules peu testés],
        [Changement des priorités de l'entreprise], [Migration inscrite à la roadmap (epic RD), périmètre minimal défini, sujet alternatif prévu],
        [Volume de code trop grand pour le calendrier], [Périmètre ordonné (`lb-internal-sdk`, puis `appBooking`, puis `appAuth`), première passe automatique],
        [Bibliothèques obsolètes ou sans types (`moment`, `bluebird`)], [Fichiers de déclaration de types~; remplacement seulement si la bibliothèque bloque la migration],
        [Conflits avec les développements en cours], [Lots courts, coordination dans Jira, fusions fréquentes],
    ),
    caption: [Principaux risques du projet],
)

== Calendrier prévisionnel

La phase de modernisation s'étend de novembre 2026 à mai 2027. Avec la phase de stabilisation déjà réalisée, le projet dépasse la charge minimale de quatre mois à temps plein. La rédaction du mémoire avance en parallèle du projet.

#figure(
    gantt(
        months: ("juil.", "août", "sept.", "oct.", "nov.", "déc.", "janv.", "févr.", "mars", "avr.", "mai", "juin"),
        years: (("2026", 6), ("2027", 6)),
        palette: (
            done: luma(170),
            plan: rgb(main-color),
            write: rgb(main-color).lighten(60%),
            milestone: rgb("#C4122E"),
        ),
        // One slot is half a month: slot 0 is the first half of July 2026.
        tasks: (
            (label: [Réalisé~: stabilisation], kind: "section"),
            (label: [Sondes Kubernetes (RD-1678)], kind: "done", start: 1, end: 5),
            (label: [Optimisation des logs (RD-1615)], kind: "done", start: 2, end: 6),
            (label: [À conduire~: modernisation], kind: "section"),
            (label: [Cadrage et validation du sujet], kind: "plan", start: 8, end: 11),
            (label: [Audit et état des lieux chiffré], kind: "plan", start: 8, end: 12),
            (label: [Stratégie de migration et ADR], kind: "plan", start: 10, end: 14),
            (label: [Outillage~: configuration commune, CI], kind: "plan", start: 12, end: 15),
            (label: [Migration de `lb-internal-sdk`], kind: "plan", start: 13, end: 16),
            (label: [Migration de `appBooking`, Node.js LTS], kind: "plan", start: 14, end: 20),
            (label: [Contrats d'API typés], kind: "plan", start: 16, end: 20),
            (label: [Qualification et mises en production], kind: "plan", start: 15, end: 21),
            (label: [Mesure des indicateurs et bilan], kind: "plan", start: 19, end: 22),
            (label: [Rédaction du mémoire], kind: "write", start: 10, end: 23),
            (label: [Jalons], kind: "section"),
            (label: [Remise du sujet sur Moodle (11/12/2026)], kind: "milestone", start: 10),
            (label: [Dépôt du mémoire (04/06/2027)], kind: "milestone", start: 22),
            (label: [Soutenance (du 14/06 au 02/07/2027)], kind: "milestone", start: 23),
        ),
    ),
    kind: image,
    caption: [Planning prévisionnel du projet (Gantt)],
)

== Condition d'adoption et sujet alternatif

La migration n'a pas encore d'epic dédiée dans Jira. Elle entre dans le cadre de l'epic RD-1573, portée par le maître d'apprentissage et encore au backlog. L'adoption du sujet dépend donc d'une décision de l'entreprise~: inscrire la migration à la roadmap, avec moi comme responsable, avant la remise du sujet.

Si cette décision n'est pas prise, je propose un sujet alternatif~: la passerelle entre Affluences et Lineberty (epic RD-1502). Ses objectifs sont les suivants~:

- une réservation Affluences permet de s'enregistrer dans une file Lineberty~;
- les terminaux Lineberty acceptent un visiteur avec une réservation Affluences valide, et le refusent sinon~;
- une interface permet de configurer cette liaison.

Cette epic est encore vide~: je conduirais donc tout le cycle de vie, de l'expression des besoins à la mise en production. Le contexte et la phase de stabilisation restent les mêmes.

= Nature du sujet

Le sujet est une mission d'ingénieur dans un projet plus vaste. Il couvre les étapes du cycle de vie d'un projet informatique~:

#figure(
    table(
        columns: (auto, 1fr),
        table.header[Étape][Réalisation dans le projet],
        [Expression des besoins], [Audit chiffré, criticité métier, choix des indicateurs],
        [Conception], [Stratégie de migration, ADR, contrats d'API],
        [Développement], [Migration de `lb-internal-sdk` et de `appBooking`],
        [Qualification], [Tests de caractérisation, intégration continue, recette],
        [Mise en production], [Déploiements progressifs, suivi des indicateurs],
    ),
    caption: [Étapes du cycle de vie couvertes par le sujet],
)

Le sujet n'est pas une exploration de TypeScript~: il livre des services en production et mesure le résultat. Ce n'est pas non plus une suite de tâches disparates~: la stabilisation et la modernisation servent un seul but, rendre la plateforme Lineberty maintenable et alignée sur la stack d'Affluences.

À la fin du mémoire, une partie du projet global restera à planifier~: la migration des autres services (`appAuth`, `appAdmin`, `appReport`, etc.), le passage de tous les projets à une version LTS de Node.js et l'objectif de couverture de 60~% sur tous les services backend (RD-1660). Le mémoire précisera le point atteint.

= Bibliographie initiale

#bibliography("refs.bib", title: none, full: true, style: "iso-690-numeric")
