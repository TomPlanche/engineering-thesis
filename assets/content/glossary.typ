// "Glossaire des termes techniques (éventuellement)", after the list of acronyms.
// One `(term, (fr: .., en: ..))` pair per entry. The list is sorted on the term.

#let lang = sys.inputs.at("lang", default: "fr")

#let glossary-entries = (
    ([Centile], (
        fr: [Valeur sous laquelle se trouve un pourcentage donné des mesures. Le p99 d'une latence est la durée que 99 % des requêtes ne dépassent pas.],
        en: [Value below which a given percentage of the measurements falls. The p99 of a latency is the duration that 99% of the requests do not exceed.],
    )),
    ([Dette technique], (
        fr: [Coût futur des raccourcis pris dans la conception ou le code d'un logiciel.],
        en: [Future cost of the shortcuts taken in the design or the code of a piece of software.],
    )),
)

#let glossary = terms(
    separator: [ : ],
    ..glossary-entries
        .sorted(key: ((term, _)) => lower(repr(term)))
        .map(((term, definition)) => terms.item(term, definition.at(lang))),
)
