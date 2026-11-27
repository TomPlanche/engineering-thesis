// A Gantt chart drawn with a plain grid: one column for each half month.

#let _diamond(color) = box(
    baseline: -1pt,
    rotate(45deg, square(size: 4.5pt, fill: color, stroke: none)),
)

/// Draws a Gantt chart.
///
/// - months: the month labels, in order.
/// - years: an array of (label, number of months) pairs for the top header row.
/// - tasks: an array of dictionaries with `label`, `kind`, `start` and `end`.
///   `start` and `end` count half months from the first month, and `end` is exclusive.
///   A "milestone" uses `start` only. A "section" draws a bold label and no bar.
/// - palette: a dictionary that maps each kind of bar to a color.
/// - label-width: the width of the label column.
#let gantt(
    months: (),
    years: (),
    tasks: (),
    palette: (:),
    label-width: 6.4cm,
) = {
    let slots = months.len() * 2
    let small = 0.72em

    let header = (
        grid.cell(
            rowspan: 2,
            align: left + bottom,
            inset: (x: 4pt, y: 3pt),
            text(size: small, weight: 700)[Activité],
        ),
        ..years.map(((label, count)) => grid.cell(
            colspan: count * 2,
            align: center,
            inset: 3pt,
            text(size: small, weight: 700, label),
        )),
        ..months.map(month => grid.cell(
            colspan: 2,
            align: center,
            inset: 3pt,
            text(size: small, month),
        )),
    )

    let rows = tasks.map(task => {
        let label = grid.cell(
            align: left + horizon,
            inset: (x: 4pt, y: 2.5pt),
            text(size: small, weight: if task.kind == "section" { 700 } else { 400 }, task.label),
        )

        let bars = range(slots).map(slot => {
            if task.kind == "milestone" {
                grid.cell(align: center + horizon, if slot == task.start { _diamond(palette.milestone) })
            } else if task.kind == "section" {
                grid.cell([])
            } else {
                let inside = slot >= task.start and slot < task.end
                grid.cell(fill: if inside { palette.at(task.kind) }, [])
            }
        })

        (label, ..bars)
    }).flatten()

    let legend-item(swatch, label) = box[#swatch #h(3pt) #text(size: small, label)]
    let bar-swatch(color) = box(baseline: 1pt, rect(width: 14pt, height: 7pt, fill: color, stroke: none))

    grid(
        columns: (label-width,) + (1fr,) * slots,
        row-gutter: 2pt,
        ..header,
        grid.hline(y: 2, stroke: 0.6pt + luma(120)),
        ..range(months.len() + 1).map(i => grid.vline(x: 1 + 2 * i, stroke: 0.3pt + luma(190))),
        ..rows,
    )

    v(4pt)
    align(center, {
        legend-item(bar-swatch(palette.done), [Réalisé])
        h(12pt)
        legend-item(bar-swatch(palette.plan), [À conduire])
        h(12pt)
        legend-item(bar-swatch(palette.write), [Rédaction])
        h(12pt)
        legend-item(_diamond(palette.milestone), [Jalon])
    })
}
