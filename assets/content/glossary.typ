// "Glossaire des termes techniques (éventuellement)", after the list of acronyms.
// One `(term, definition)` pair per entry, each written `(fr: .., en: ..)`.
// The list is sorted on the term of the current language.

#let lang = sys.inputs.at("lang", default: "fr")

#let glossary-entries = (
    ((fr: [Dette technique], en: [Technical debt]), (
        fr: [Coût futur des raccourcis pris dans la conception ou le code d'un logiciel.],
        en: [Future cost of the shortcuts taken in the design or the code of a piece of software.],
    )),
    ((fr: [Figuier étrangleur], en: [Strangler fig]), (
        fr: [Stratégie de migration qui remplace un système existant morceau par morceau, l'ancien et le nouveau code fonctionnant ensemble pendant la transition.],
        en: [Migration strategy that replaces an existing system piece by piece, the old and the new code running together during the transition.],
    )),
    ((fr: [Mise à jour progressive], en: [Rolling update]), (
        fr: [Déploiement qui remplace les instances d'un service une par une, sans interrompre le service.],
        en: [Deployment that replaces the instances of a service one by one, without interrupting the service.],
    )),
    ((fr: [Sonde], en: [Probe]), (
        fr: [Vérification périodique faite par Kubernetes pour savoir si un conteneur démarre, fonctionne et peut recevoir du trafic.],
        en: [Periodic check made by Kubernetes to know whether a container starts, works and can receive traffic.],
    )),
    ((fr: [Test de caractérisation], en: [Characterisation test]), (
        fr: [Test qui fixe le comportement actuel d'un code existant, pour détecter tout changement pendant une modification.],
        en: [Test that pins the current behaviour of existing code, to detect any change during a modification.],
    )),
    ((fr: [Typage statique], en: [Static typing]), (
        fr: [Vérification des types des valeurs avant l'exécution du programme, à la compilation.],
        en: [Check of the types of the values before the program runs, at compile time.],
    )),
)

#let glossary = terms(
    separator: [ : ],
    ..glossary-entries
        .sorted(key: ((term, _)) => lower(repr(term.at(lang))))
        .map(((term, definition)) => terms.item(term.at(lang), definition.at(lang))),
)
