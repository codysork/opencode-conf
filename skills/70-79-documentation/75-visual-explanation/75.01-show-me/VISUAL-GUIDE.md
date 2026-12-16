<!-- AI-generated documentation (not reviewed by a human) -->
# Visual Guide

Read this guide when choosing or constructing a `show-me` visual. Prefer a
clear, plain schematic over decoration. The visual should stand alone: a
reader should understand the main idea from the picture, labels, and legend
without a long paragraph.

<!-- AI-generated documentation (not reviewed by a human) -->
## SVG scaffold

Use one self-contained SVG with inline CSS, system fonts, and no external
images, fonts, scripts, or stylesheets. Give the root explicit dimensions and
a `viewBox`, and include an accessible `<title>` and `<desc>`.

<!-- AI-generated documentation (not reviewed by a human) -->
```svg
<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="800"
     viewBox="0 0 1200 800" role="img" aria-labelledby="title desc">
  <title id="title">Short visual title</title>
  <desc id="desc">One sentence explaining what this visual shows.</desc>
  <defs>
    <marker id="arrow" viewBox="0 0 10 10" refX="9" refY="5"
            markerWidth="8" markerHeight="8" orient="auto-start-reverse">
      <path d="M 0 0 L 10 5 L 0 10 z" fill="#334155"></path>
    </marker>
    <style>
      .title { font: 600 26px system-ui, sans-serif; fill: #0f172a; }
      .label { font: 14px system-ui, sans-serif; fill: #0f172a; }
      .note { font: 12px system-ui, sans-serif; fill: #475569; }
      .box { fill: #ffffff; stroke: #64748b; stroke-width: 1.5; rx: 8; }
      .edge { fill: none; stroke: #475569; stroke-width: 1.5; marker-end: url(#arrow); }
      .accent { fill: #e0f2fe; stroke: #0369a1; }
    </style>
  </defs>
  <rect width="1200" height="800" fill="#f8fafc"></rect>
  <text class="title" x="48" y="56">Visual title</text>
  <!-- Diagram content and legend go here. -->
  <text class="note" x="48" y="768">Assumption or source note, when needed.</text>
</svg>
```

<!-- AI-generated documentation (not reviewed by a human) -->
## Diagram recipes

Pick one form per visual unless a comparison genuinely needs two aligned
views. Keep each view focused on the relationships that answer the question.

- **Flow or process:** Arrange steps left-to-right or top-to-bottom in the
  order work happens. Put verbs on arrows when the transition matters. Keep
  the primary path to about seven steps; group long sequences into stages.
- **Sequence:** Put participants in columns with lifelines running downward.
  Show messages in time order top-to-bottom, labeling each arrow with the
  action or request. Keep to about six participants; summarize routine calls.
- **State machine:** Use rounded boxes for states, a filled dot for the initial
  state, a double border for a final state, and labeled arrows for transitions
  and guards. Show only states and transitions needed to explain the behavior.
- **Dependency or architecture:** Use boxes for responsibilities or modules and
  arrows for dependencies or calls. Distinguish solid and dashed edges with a
  legend. Use layer bands for stacked architecture. Avoid crossing edges when
  reordering nodes removes them.
- **Before/after:** Place before and after views side by side at the same scale
  with matching labels. Label each side clearly and highlight only the changed
  part with one accent color.
- **Concept map:** Put the central concept in the middle and attach related
  concepts with labeled links; put a verb or relationship phrase on each edge.
  Cluster nearby ideas and avoid turning it into a dense web.
- **Annotated concept sketch:** Draw a simple schematic of the idea and attach
  short callouts with leader lines. Use plain shapes and labels rather than
  detailed illustration; call out what matters.

<!-- AI-generated documentation (not reviewed by a human) -->
## Layout, color, and accessibility

- **Typography:** Use a system font stack. Keep titles around 24–28px, main
  labels around 14–16px, and notes at least 12px. Wrap long labels with
  `<tspan>`; keep text inside its shape with padding. Never rely on tiny text
  to fit more in.
- **Spacing and hierarchy:** Give the visual generous margins, align boxes on a
  grid, and keep one clear focal idea. Make the main title the largest text;
  keep notes subordinate. Leave enough whitespace that arrows and labels do
  not touch.
- **Color:** Use a light neutral background, dark text, and at most one accent
  color plus optional warning colors. Maintain strong contrast. Do not encode
  meaning by color alone—add labels, line styles, or shapes and a legend.
- **Edges and arrows:** Use consistent arrowheads from a `<marker>` definition,
  route lines cleanly, and label arrows when direction or meaning is not
  obvious. Avoid ambiguous crossings and one-way arrows that look bidirectional.
- **Accessibility:** Keep `role="img"`, `aria-labelledby`, `<title>`, and
  `<desc>`. Use meaningful text instead of paths for labels. Give IDs unique
  names. Escape `&`, `<`, and `>` inside text content.
- **Grounding and assumptions:** Use the project's glossary terms when drawing
  repository concepts. If a relationship is inferred or the scope is a chosen
  boundary, show that with a dashed outline, callout, or footer note beginning
  "Assumes" or "Source".

<!-- AI-generated documentation (not reviewed by a human) -->
## Verification checklist

Before opening the visual for the user:

- [ ] The SVG parses as valid XML and has a single root `<svg>` with dimensions,
      `viewBox`, `<title>`, and `<desc>`.
- [ ] No external URLs, fonts, scripts, or images are referenced.
- [ ] Text fits inside boxes and the viewBox; nothing is clipped, overlapping,
      or too small to read at normal zoom.
- [ ] Arrow directions and labels match the explanation; no unintended
      crossings or ambiguous connectors remain.
- [ ] Color or shape encodings have a legend; text remains readable without
      color.
- [ ] Assumptions or a source note are present when the visual relies on
      inferred relationships or repository evidence.
- [ ] When a local rasterizer is available, the rendered PNG was inspected
      with the image-capable read tool and passed; otherwise the skipped
      visual check is reported to the user.

Rasterize with a locally available tool such as `rsvg-convert` or ImageMagick
(for example, `rsvg-convert input.svg -o output.png` or
`magick input.svg output.png`) and inspect the PNG before opening the SVG.
