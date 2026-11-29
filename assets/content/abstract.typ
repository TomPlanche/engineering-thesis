// Fourth cover ("quatrième de couverture"), see section 4 "RESUME" of the guide:
// - one abstract in French and one in English, 200 words at most each;
// - 8 keywords at most, in French and in English;
// - single line spacing, the four parts on one page.
// `back-cover` prints a red note when a limit is exceeded.

#let abstracts = (
    (
        lang: "fr",
        body: [À rédiger.],
        // First proposal, from the subject: edit freely, 8 at most
        keywords: ("dette technique", "migration", "TypeScript", "Node.js", "typage statique", "contrats d'API", "intégration continue", "Kubernetes"),
    ),
    (
        lang: "en",
        body: [To be written.],
        keywords: ("technical debt", "migration", "TypeScript", "Node.js", "static typing", "API contracts", "continuous integration", "Kubernetes"),
    ),
)
