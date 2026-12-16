---
name: show-me
description: >-
  Creates a self-contained SVG diagram or schematic picture that makes a
  concept or plan easier to understand, then opens it for the user. Use when
  explaining a concept or plan would be clearer as a visual—flow, sequence,
  state, structure, relationships, or before/after—or when the user asks to be
  shown or to visualize something. Not for decorative art or real-data charts.
---

<!-- AI-generated documentation (not reviewed by a human) -->
# Show Me

Turn a concept or plan into one clear, self-contained SVG visual, verify that it
reads correctly, and open it for the user. The picture does the explaining;
keep chat prose to a brief takeaway and the file path.

<!-- AI-generated documentation (not reviewed by a human) -->
## Purpose and scope

- **Job:** Create an explanatory SVG diagram or schematic picture for a concept
  or plan, verify its legibility, and open it for the user.
- **In scope:** Explanatory visuals grounded in the current conversation or
  repository evidence: flow, sequence, state, dependency or architecture,
  before/after, concept map, and annotated concept sketch.
- **Do not use when:** The request is for decorative art, a real-data chart, a
  photorealistic or AI-generated raster image, a routine status summary, or an
  edit to an existing project diagram. Use a verbal explanation instead when
  no visual is needed.

<!-- AI-generated documentation (not reviewed by a human) -->
## Invocation

- **Choice:** Model-invoked.
- **Reason:** An agent should be able to reach for a visual while explaining a
  concept or plan, and the user can also invoke it directly.

<!-- AI-generated documentation (not reviewed by a human) -->
## Inputs

- **Required:** The concept or plan from the user's request or current
  conversation, plus relevant repository evidence when the visual describes
  the project.
- **Optional or defaults:** A focus, preferred visual form, or an explicitly
  approved exact output path. Otherwise choose the form that best fits the idea
  and write a fresh temp file.

<!-- AI-generated documentation (not reviewed by a human) -->
## Outputs

- **Deliverable:** One self-contained SVG visual, opened for the user, plus a
  concise reply.
- **Format and destination:** Write SVG to
  `/tmp/opencode/show-me-<timestamp>-<slug>.svg` when that directory is
  writable; otherwise use the OS temp directory (`$TMPDIR`, `/tmp`, or
  `%TEMP%`). Open it with the platform opener (`xdg-open`, `open`, `start`).
  Persist a copy under the repository only at an exact path the user has
  explicitly approved. Include a one-line takeaway, absolute path, opened
  status, assumptions, and any verification limitation in chat.

<!-- AI-generated documentation (not reviewed by a human) -->
## Action limits

- **May do:** Read relevant repository files and context; create the temp SVG
  and an optional preview PNG; run local render converters and the platform
  opener; report the result.
- **Ask first:** Before creating or editing any path under the repository,
  name the exact path and get explicit approval. If the target or scope remains
  unclear after inspecting context, ask one focused question. Ask before any
  network access or software installation.
- **Must not do:** Edit source, tests, docs, or existing project files; write
  to an unapproved repository path; load CDN or network assets; call
  image-generation APIs; invent facts, components, or relationships; or claim
  visual verification when raster inspection was skipped.
- **Enforcement:** Skill text is instructional. The active agent's shell and
  edit permissions and OpenCode policies enforce filesystem and network
  access; this Skill changes no permissions.

<!-- AI-generated documentation (not reviewed by a human) -->
## Workflow

1. **Understand and bound** — Extract the concept or plan from the request and
   conversation; inspect relevant repository evidence and glossary terms. If
   the target or scope is still unclear, ask one focused question and wait;
   otherwise choose a boundary and record any assumption.
   **Done when:** The visual's message, key elements, relationships, and
   assumptions are identified.
2. **Choose the visual form** — Read [VISUAL-GUIDE.md](VISUAL-GUIDE.md); choose
   the diagram type that matches the idea and plan its nodes, edges, labels,
   and any legend. **Done when:** The structure and any encoding or legend are
   decided.
3. **Author the SVG** — Write one self-contained SVG at the temp path,
   following the guide: title, concise labels, inline styles, accessible title
   and description, and no external assets. **Done when:** A valid SVG exists
   and every relationship reflects grounded content or a marked assumption.
4. **Render and inspect** — If a local rasterizer is available, convert the
   SVG to PNG and inspect the image with the image-capable read tool. Fix
   invalid markup, clipped or overlapping text, unreadable labels, wrong
   arrows, or missing legends, then re-check. If no rasterizer is available,
   validate the markup and source and record that visual inspection was
   skipped. **Done when:** The rendered image passes inspection or the
   limitation is recorded.
5. **Open and report** — Open the SVG with the platform opener and report any
   failure. Reply with the one-line takeaway, absolute path, opened status,
   assumptions, and any verification limitation. **Done when:** The file is
   opened or the failure is stated, and the concise reply is sent.

<!-- AI-generated documentation (not reviewed by a human) -->
## Gates

- **Grounding gate:** Every label and relationship must come from the current
  conversation, repository evidence, or an explicitly marked assumption.
  - **Pass when:** Each element is traceable to evidence or labeled as an
    assumption.
  - **If it fails:** Correct the content or mark the assumption; do not invent
    project facts.
- **Verification gate:** The visual must be inspected as a rendered image when
  a local rasterizer is available.
  - **Pass when:** The inspected image is readable and accurate, or the
    unavailability of raster inspection is reported.
  - **If it fails:** Fix and re-render; if a valid visual still cannot be
    produced, stop and report the failure.
- **Path gate:** Temp writes are allowed; repository writes require explicit
  approval for each exact path.
  - **Pass when:** The destination is an allowed temp path or an approved
    exact repository path.
  - **If it fails:** Stop before writing, name the proposed path, and ask for
    approval.

<!-- AI-generated documentation (not reviewed by a human) -->
## Hard stops

- Stop if the concept or scope remains unclear after one focused question:
  report the blocker and wait for the user's answer.
- Stop if a project write path lacks explicit approval: name the path and ask
  before creating or editing it.
- Stop if the request is outside scope, such as decorative art, a real-data
  chart, or a photorealistic generated image: state the boundary and ask how
  to proceed.
- Stop if the SVG cannot be validated or repaired: report the failure and do
  not present an unverified file as complete.

<!-- AI-generated documentation (not reviewed by a human) -->
## Completion check

- [ ] The SVG exists at the reported path, is self-contained and valid, and
      includes a title, concise labels, and a legend when needed.
- [ ] The grounding and verification gates passed, or a limitation was
      explicitly reported.
- [ ] The file was opened or the opener failure was reported, and the reply
      gives the takeaway, absolute path, assumptions, and limitations.
- [ ] No repository file was created or changed without explicit approval for
      its exact path.

<!-- AI-generated documentation (not reviewed by a human) -->
## Supporting files

- [VISUAL-GUIDE.md](VISUAL-GUIDE.md) — Read when choosing or constructing the
  visual. Contains the SVG scaffold, diagram recipes, layout and accessibility
  rules, and verification checklist.
