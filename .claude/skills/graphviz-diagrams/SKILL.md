---
name: graphviz-diagrams
description: Rules for drawing, rendering and embedding diagrams in documents, made with Graphviz. Use whenever a diagram is requested or about to be created or edited (architecture, flow, sequence, state machine, data flow, flowchart, any `.gv` file), even when Graphviz is not mentioned, and also when another skill or task produces a diagram.
---

# Graphviz diagrams

These rules apply to every diagram in a document. Draw it with Graphviz unless the user asks for another tool.

## Scope

- Draw a diagram only where the flow is not clear from the text.
- Show boxes, arrows and grouping (clusters). Nothing else: no colours, shadows or decorative shapes, with two exceptions:
  - Draw stores (databases, queues, caches) as cylinders (`shape=cylinder`), so a reviewer sees at a glance what holds state. Every other component is a box.
  - Draw cluster borders in grey (`color=gray40`, set in Defaults), so a cluster reads as a group and not as a component.
- Icons are allowed only as Unicode symbols written into the label text, for example `⚙ Scheduler` or `⚠ alert`. Never use image files, the `image` attribute, `<IMG>` in HTML-like labels, or icon-like node shapes.
  Prefer monochrome symbols (arrows, Miscellaneous Symbols, Dingbats) over emoji: emoji often lack a font and render as an empty box. Check in the PNG preview that every symbol renders as a glyph; if it does not, pick another symbol or drop it.
- Use the component names from the document's text, so a reviewer can match them.

## Defaults

Start every diagram with these three lines:

```dot
graph [rankdir=LR, nodesep=0.35, ranksep=0.6, fontname="Helvetica", fontsize=11, color=gray40];
node  [shape=box, fontname="Helvetica", fontsize=11];
edge  [arrowsize=0.7, fontname="Helvetica", fontsize=11];
```

- The font is set in all three lines because Graphviz does not pass the root graph's font to nodes and edges.
- Change only `rankdir` (see Layout). Do not override the font, size or other defaults on individual nodes, edges or clusters; a store sets only `shape=cylinder`.
- No rounded corners anywhere: never set `style=rounded`.

## Layout

- Control placement only through the order of the elements in the source and through grouping (clusters). No `rank` or `rank=same`, no invisible edges, no `weight`, no `constraint=false`, and no `dir=back` used to reverse an edge for layout.
- Keep the flow left to right (`rankdir=LR`). Switch to top to bottom (`rankdir=TB`) when left to right renders wider than about 1,700 pt (the SVG's declared width), or tangles.
- Group related components in clusters: planes, zones or stores that belong together.
- Avoid empty space and crossing edges. No edge crosses a cluster it neither starts nor ends in: move the node or regroup.
- If an edge label overlaps another edge or a cluster border, change the element order or the grouping before adding anything else.

## Arrows and labels

- Use a bidirectional arrow (`dir=both`) where data really flows both ways, such as a request with a response, or a read and a write on the same store.
- Keep edge labels short. An edge label is a verb, the data that moves, or the condition for taking the edge with its limit, for example `trigger below its limit (1 by default)`.
- Merge failure edges with the same outcome into one edge whose label lists the causes, for example `unavailable, timeout`.
- Put anything longer, such as a formula, in the document's text under a parameter name, and use that name in the label.
- Wrap every label, on nodes and edges, with `\n` at about 30 characters. At most four lines per label: split the step or move the rest into the text.

## Source and rendering

- Name the source file with the `.gv` extension.
- Number the diagram files in the order in which they appear in the document, for example `01-architecture-overview.gv`.
- Keep the source in canonical form. Run `dot -Tcanon` on a copy in a scratch directory and repeat until the output no longer changes, then copy the result back. Never run `dot` with an output file that is also its input.
- Render the SVG with `dot -Tsvg` after every change to a `.gv` file, in the same step, and view the image before reporting the change.
  To view it, use a PNG preview rendered from the same source into a scratch directory; the preview is never kept next to the document. An edge through a label, an edge looping around the diagram, or an empty area of about a quarter of the image means reorder or regroup the source and render again.
- Embed the SVG in the document with a relative link, for example `![Architecture overview](01-architecture-overview.svg)`.

The shell function below does the canonicalisation and rendering in one step, as `render <draft.gv> <target.gv>`. It leaves the draft untouched, writes the canonical source to the target and the SVG next to it, prints the SVG's size in points for the width check in Layout,
and prints the path of a PNG preview in a temporary directory for viewing. If the canonical form does not settle, reorder or regroup the draft instead of adding layout tricks.

```bash
render() {
  local a b svg preview
  a=$(mktemp) b=$(mktemp)
  cp "$1" "$a"
  for _ in 1 2 3 4 5 6 7 8 9 10; do
    dot -Tcanon "$a" > "$b"
    cmp -s "$a" "$b" && break
    cp "$b" "$a"
  done
  cmp -s "$a" "$b" || { echo "canonical form not stable: $1" >&2; rm -f "$a" "$b"; return 1; }
  cp "$a" "$2"
  rm -f "$a" "$b"
  svg="${2%.gv}.svg"
  dot -Tsvg "$2" -o "$svg"
  preview="$(mktemp -d)/$(basename "${2%.gv}").png"
  dot -Tpng "$2" -o "$preview"
  grep -m1 -o 'width="[0-9.]*pt" height="[0-9.]*pt"' "$svg" | sed "s|^|$svg |"
  echo "preview: $preview"
}
```
