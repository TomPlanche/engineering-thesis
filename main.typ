#import "@local/clean-cnam-template:2.0.0": *

#import "typst-custom-outline/outline.typ": tree-outline
#import "assets/content/my-dict.typ": my-dict
#import "assets/content/acronyms.typ": acronyms-abreviations-list
#import "assets/content/glossary.typ": glossary
#import "assets/content/abstract.typ": abstracts
#import "assets/content/websites.typ": websites
#import "assets/content/guide-theme.typ": abstract-limits, guide-theme

// Layout rules: "Guide pour la rédaction du mémoire d'ingénieur" 2026-2027
// (assets/Guide_redaction_memoire_2026-2027_v2.pdf). `guide-theme` applies Times 12 pt,
// line spacing 1.5, the binding margin, table titles above tables, equations
// "(2.3)" / "(A.10)" and the cover of the guide's model (assets/content/cover.typ).

#let main-color = "#0B2630"
#let print = false

#let lang = sys.inputs.at("lang", default: "fr")
// Plain (not contextual) translation, for the headings of the body: their text also
// becomes the PDF bookmarks.
#let tx(key) = my-dict.at(key).at(lang)
// The same for text written in place, French then English.
#let tr(fr, en) = if lang == "fr" { fr } else { en }

#show: clean-cnam-template.with(theme: guide-theme, config: (
    dict: my-dict,
    lang: lang,
    info: (
        title: my-dict.title,
        subtitle: my-dict.subtitle,
        author: (
            email: "tomplanche@icloud.com",
            name: "Tom Planche",
            orcid: "0009-0005-6032-3201"
        ),
        logo: image("./assets/cnam_logo.svg"),
        start-date: none,
        year: 2027,
        // Read by the cover (assets/content/cover.typ)
        extra: (
            center: "Paris",
            // TODO: check the exact wording of the specialty and the track
            specialty: "Informatique",
            track: "Informatique et systèmes d'information",
            defense-date: none,
            // The FIP guide: "Font partie du jury un représentant du CFA, le tuteur
            // enseignant et le maître d'apprentissage". The president is not known yet.
            jury: (
                president: none,
                members: (
                    (name: "Faten Atigui", role: my-dict.role-tutor),
                    (name: "Luis Valdez", role: my-dict.role-supervisor),
                ),
            ),
        ),
    ),
    colors: (
        primary: main-color,
    ),
    fonts: (
        // Times everywhere (guide-theme); code keeps a monospaced font
        inline-raw: (name: "Monaspace Krypton", weight: 400),
    ),
    cover: (
        // "(NOM, Prénom)" on the cover; the PDF metadata keeps "Tom Planche"
        author: (text: "PLANCHE Tom"),
    ),
    outline: (
        custom: tree-outline(
            symbol-font: "Monaspace Krypton",
            text-font: "Times New Roman",
            number-font: "Times New Roman",
            text-size: 1.2em,
            max-depth: 2,
            color: main-color,
            exclude-children: ("Glossaire",),
        ),
    ),
    // Order of the guide (section 1.1): cover, acknowledgements, table of contents, list of
    // figures, list of tables, list of acronyms, glossary. The blank page, the repeated
    // cover and the foreword come from the FIP guide.
    front-matter: (pages: (
        "blank",
        "cover-text",
        (title: t("foreword-title"), body: t("foreword"), outlined: false),
        (title: t("acknowledgements-title"), body: [Merki ^^.], outlined: false),
        "outline",
        "figures",
        "tables",
        (title: t("acronyms-title"), body: acronyms-abreviations-list, outlined: false),
        (title: t("glossary-title"), body: glossary, outlined: false),
    )),
    page: (
        numbering-from: "intro",
    ),
    print: print,
))

// --- Body: plan of the guide, section 1.2 ---------------------------------------------
// 100 pages at most. Every figure and table carries a number and is called in the text.
// Source of the facts below: topic-proposition/main.typ and notes/PFE_recap_lineberty.md.

= Introduction <intro>

// Guide: the company, the context of the study, the objectives compared with previous
// work; end with the content of the rest of the document, chapter by chapter.

== #tr[Affluences et le rachat de Lineberty][Affluences and the acquisition of Lineberty]

// Affluences: attendance measurement and booking for places open to the public.
// Early 2026: acquisition of Lineberty (virtual queues, tickets). Clients: Disney,
// La Poste, Keolis, Transdev, Chanel; some, like Disney, call the APIs directly.
// Internal Services team, apprentice backend developer.

== #tr[L'intégration de Lineberty dans la stack d'Affluences][The integration of Lineberty into the Affluences stack]

// H1 2026: product work (Admin V4.0, RD-1492). Since July 2026: industrialisation
// (GitHub to GitLab RD-1533, Argo CD RD-1550, VMs to GKE RD-1662, logs RD-1615, hot
// updates RD-1678). The infrastructure moves; the application code is not modernised yet.

== #tr[Problématique et objectifs][Problem statement and objectives]

// "Comment migrer vers TypeScript des services Node.js en production, sans interruption
// de service ni régression pour des clients critiques, et mesurer le gain de qualité
// obtenu ?" Objectives O1 to O7 (table of the proposition), epic RD-1573.

== #tr[Contribution personnelle][Personal contribution]

// Not my role: the acquisition and the integration decision. Mine: the stabilisation
// phase (done) and the modernisation phase (end to end). Who validates (supervisor),
// who reviews (team), who owns the infrastructure.

== #tr[Organisation du document][Outline of the document]

// One paragraph per chapter, as the guide asks.

= #tr[État des lieux et travaux antérieurs][Current state and previous work]

// Guide: "Problèmes posés et travaux antérieurs", a bibliographic study with synthesis
// and critical sense.

== #tr[État des lieux de la plateforme Lineberty][Current state of the Lineberty platform]

// Inventory of 2026-11-04 (scripts/inventaire_lineberty.py,
// notes/assets/inventaire_lineberty_2026-11-04.json): 46 projects, 15 backend services,
// 13 in JavaScript (CommonJS, Express, about 102 000 lines), 14 on an unsupported Node.js
// (website, Node.js Release), `lb-internal-sdk` in 8 versions for 17 consumers, `moment`,
// `bluebird`, `request`, no test coverage measure. Put the figures in a table.

== #tr[Les problèmes posés][The problems at stake]

// Implicit API contracts (type errors found at run time, in production), unsupported
// Node.js versions (security fixes), gap between the Lineberty and Affluences stacks.

== #tr[Dette technique et maintenance des systèmes existants][Technical debt and the maintenance of legacy systems]

// @kruchten2012 (technical debt), @feathers2004 (legacy code, characterisation tests),
// @fowler2018 (refactoring in small steps).

== #tr[Typage statique et qualité logicielle][Static typing and software quality]

// @gao2017 (about 15 % of bugs detectable by a static type system), @bogner2022 (quality
// of TypeScript projects). Critical reading: what these studies do not measure.

== #tr[Stratégies de migration vers TypeScript][Strategies of migration to TypeScript]

// Incremental migration: strangler fig (website, Martin Fowler), `allowJs` then strict
// mode option by option (website, TypeScript handbook), automatic first pass with
// ts-migrate (website, Airbnb), large-scale feedback (website, Stripe).

== #tr[Contrats d'API et documentation][API contracts and documentation]

// One schema per route: static type, input validation, OpenAPI documentation (website,
// OpenAPI 3.1.0). Compare the schema tools; the choice belongs to chapter 3.

== #tr[Mesurer la qualité et la livraison][Measuring quality and delivery]

// ISO/IEC 25010 @iso25010 (quality model), DORA indicators @accelerate2018.
// Ends with a synthesis: what the literature settles, what stays open for this project.

= #tr[Stratégie et mise en œuvre de la migration][Migration strategy and implementation]

// Guide: "Solutions proposées", with everything needed to understand and replicate the
// work.

== #tr[Prérequis : fiabiliser les mises à jour progressives][Prerequisite: reliable rolling updates]

// Stabilisation phase, done (July to September 2026): 503 errors during rolling upgrades,
// hitting API clients such as Disney. Epic RD-1678, 25 of 28 tickets: analysis
// (INT-4501), Kubernetes probes (website) in `lb-internal-sdk` and `lb-nestjs-sdk`,
// rollout to about 20 services, post-deployment incident (INT-4629). @sre2016.
// Link: reliable rolling updates allow small and frequent releases, which the
// migration needs.

== #tr[Périmètre et stratégie de migration][Scope and migration strategy]

// About 129 000 lines to migrate: more than 4 months of work for one person, so the
// scope is an engineering decision. Order: `lb-internal-sdk` (17 consumers), then
// `appBooking` (about 31 700 lines, Node.js 16, 0.82 test line per code line), then
// `appAuth` if time allows (about 18 900 lines, cited by 26 projects). Criteria:
// internal dependency graph, business criticality, test coverage. ADRs.

== #tr[Outillage commun et intégration continue][Shared tooling and continuous integration]

// Shared TypeScript and ESLint configuration, type check and lint in GitLab CI
// (objective O6: no merge request merged with a type error).

== #tr[Migration de `lb-internal-sdk`][Migration of `lb-internal-sdk`]

// Typed library, published in one version (objective O3: from 8 versions to 1).

== #tr[Migration de `appBooking`][Migration of `appBooking`]

// Small batches without functional change @fowler2018, characterisation tests before
// migrating a poorly tested module @feathers2004, move to the current Node.js LTS
// (RD-1684). Objective O4: 100 % of the files in TypeScript, strict mode on the booking
// core.

== #tr[Contrats d'API typés][Typed API contracts]

// Choice of the schema tool, one schema per route (objective O5: share of the routes
// covered by a schema).

== #tr[Qualification et mise en production][Qualification and release]

// Acceptance testing, then production by rolling update with Argo CD, rollback possible
// at each step (objective O7: no service interruption caused by the migration).

== #tr[Contraintes de protection des données][Data protection constraints]

// GDPR @rgpd articles 25 and 32 as a design constraint: no non-anonymised production data
// in tests or development, no personal data in logs.

= #tr[Résultats et discussion][Results and discussion]

// Guide: concise results, then a discussion in the current scientific context.

== #tr[Indicateurs avant et après la migration][Indicators before and after the migration]

// The baseline of the inventory against the final state: versions of `lb-internal-sdk`,
// share of TypeScript files, routes covered by a schema, test coverage (RD-1660: more
// than 60 % on the scope), type errors blocked by the CI, incidents due to the migration.

== #tr[Lecture des résultats][Reading the results]

// Map the indicators to ISO/IEC 25010 @iso25010 and DORA @accelerate2018. Compare with
// @gao2017 and @bogner2022.

== #tr[Limites][Limits]

// What the measures do not show, threats to validity, what the chosen scope leaves out.

= #tr[Conclusion et perspectives][Conclusion and outlook]

// Guide: the results in a wider frame (industrial applications, economic estimates),
// then ideas for further work.

== #tr[Bilan][Summary]

== #tr[Point atteint dans le projet global][Point reached in the overall project]

// The FIP guide asks to state the point reached and the work still to plan.

== #tr[Perspectives][Outlook]

// Other services (`appAuth`, `appAdmin`, `appReport`, ...), every project on a Node.js
// LTS, 60 % coverage on every backend service (RD-1660), the Affluences / Lineberty
// gateway (RD-1502).

// --- Appendices: "désignées par des lettres majuscules" -------------------------------
// The RSE and international dimensions are mandatory (guide annexes 1 and 2). They can
// also go inside the chapters above; the jury reads them in either place.
#show: appendix

= #tr[Responsabilité de l'ingénieur : sécurité, données et sobriété][Engineering responsibility: security, data and sobriety]

// Guide annexe 1, at least 3 RSE sources. Leads from the subject: unsupported Node.js
// versions and security (guide item 5, cybersecurity), personal data of visitors and GDPR
// @rgpd, log optimisation RD-1615 (target -50 % cost) and digital sobriety, removing
// standalone VMs (RD-1662, RD-1673 replicas and RAM/CPU), the place of open public venues
// (accessibility of queues).

= #tr[Normes et pratiques internationales de la modernisation logicielle][International standards and practices of software modernisation]

// Guide annexe 2, at least 3 international sources. Leads from the subject: international
// standards (ISO/IEC 25010 @iso25010, OpenAPI), practices of foreign companies (Stripe,
// Airbnb), DORA research @accelerate2018, international clients calling the APIs (Disney).

// --- Bibliography, at the end of the document -------------------------------------
// Numeric style of the guide: "[1]" in the text, entries in order of first citation.
#bibliography("assets/content/refs.bib", style: "assets/styles/cnam-memoire.csl")

#webography(websites)

// --- Fourth cover: abstracts and keywords, French then English ----------------------
#back-cover(
    reference: [#tx("title"). #tx("back-cover-degree"), Paris 2027.],
    abstracts: abstracts,
    ..abstract-limits,
)
