# System Design

## Diagram guidelines

These rules apply to every Graphviz diagrams in this directory.

### Scope

- Draw a diagram only where the flow is not clear from the text.
- Show boxes, arrows and grouping. Nothing else: no icons, colours, shadows or decorative shapes.
- Use the component names from the document's text, so a reviewer can match them.

### Fonts and sizes

- Set the font and size once. In the root graph, set `fontname` and `fontsize`. Set the same values in the `node` and `edge` defaults, because Graphviz does not pass the root graph's font to nodes and edges.
- Do not override the font or size on individual nodes or edges.

### Layout

- Control placement through the order of the elements in the source and through grouping (clusters). Do not add rank constraints, invisible edges or other layout tricks.
- Keep the flow left to right unless a top-to-bottom layout is clearly easier to read.
- Group related components in clusters: planes, zones or stores that belong together.
- Avoid empty space and crossing edges. If an edge label overlaps another edge or a cluster border, change the element order or the grouping before adding anything else.

### Arrows and labels

- Use a bidirectional arrow where data really flows both ways, such as a request with a response, or a read and a write on the same store.
- Keep edge labels short: a verb or the data that moves.

### Source and rendering

- Name the source file with the `.gv` extension.
- Number the diagram files in the order in which they appear in the document, for example `01-architecture-overview.gv`.
- Keep the source in canonical form. Run `dot -Tcanon` on a copy in a scratch directory and repeat until the output no longer changes, then copy the result back. Never run `dot` with an output file that is also its input.
- Render the PNG with `dot -Tpng -Gdpi=150` after every change to a `.gv` file, in the same step, and check the image before reporting the change.
- Embed the PNG in the document with a relative link.
