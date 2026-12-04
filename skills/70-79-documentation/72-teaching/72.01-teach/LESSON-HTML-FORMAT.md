# Lesson HTML Format

`./lessons/*.html` is the primary teaching unit. Plan the lesson with [LESSON-PLAN-FORMAT.md](./LESSON-PLAN-FORMAT.md), then author the HTML from the skeleton below. Reference documents and lesson plans have their own formats.

## Definitions

- **Lesson:** one HTML file that teaches one tightly-scoped thing tied to the mission.
- **Topic:** the letter grouping. Lessons in one topic share a letter and have their own numbering.
- **Asset:** a reusable stylesheet, script, or component in `./assets/` shared by lessons.
- **Self-contained:** one lesson per HTML file, no build step; shared workspace assets are expected.
<!-- AI-generated documentation (not reviewed by a human) -->
- **Source:** one unique work cited by lessons, identified by its URL.
- **Citation:** one lesson's numbered reference to a source, written as `<LESSON_ID> [N]`.
- **Bibliography:** the course-wide list of unique sources in first-citation order, each with every citation that uses it.

## Naming and topics

- Lesson: `./lessons/<LETTER><NN>-<dash-case-name>.html`
- The letter names the topic. Separate topics get separate letters.
- `<NN>` is the next free two-digit lesson number within that topic.
- Never renumber an existing lesson. Add a new letter only with user confirmation.
- `./lessons/index.html` is the topic index, not a lesson.
<!-- AI-generated documentation (not reviewed by a human) -->
- `./lessons/bibliography.html` is the course bibliography, not a lesson.

## Skeleton

Replace every `{{PLACEHOLDER}}`. Omit the missing previous or next link and its separator. Keep the review marker.

```html
<!-- AI-generated documentation (not reviewed by a human) -->
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Lesson {{LESSON_ID}} — {{LESSON_TITLE}}</title>
  <link rel="stylesheet" href="../assets/styles.css">
</head>
<body>
  <main>
    <p class="kicker">Lesson {{LESSON_ID}} · {{MINUTES}} minutes</p>
    <h1>{{LESSON_TITLE}}</h1>
    <p><a href="{{PREV_FILE}}">← Lesson {{PREV_ID}}</a> · <a href="{{NEXT_FILE}}">Next: lesson {{NEXT_ID}} →</a></p>
    <p><strong>The win:</strong> {{WIN}}</p>
    <p>{{INTRO}}</p>
    {{KNOWLEDGE}}
    {{PRACTICE}}
    {{ANSWER_REVEAL}}
    <h2>Primary source</h2>
    <p>{{PRIMARY_SOURCE}}</p>
    <h2>Ask me a follow-up</h2>
    <p>I am your teacher. Ask me anything unclear — for example, {{FOLLOW_UP_EXAMPLE}}.</p>
    {{REFERENCE_LINKS}}
  </main>
  <footer>
    <nav aria-label="Lesson navigation">
      <a href="{{PREV_FILE}}">← Lesson {{PREV_ID}}</a> ·
      <a href="index.html">All lessons</a> ·
      <a href="{{NEXT_FILE}}">Next: lesson {{NEXT_ID}} →</a>
    </nav>
    <p>Sources: {{SOURCES}}</p>
  </footer>
  {{QUIZ_SCRIPT}}
</body>
</html>
```

## Placeholders

| Placeholder | Replace with |
|---|---|
| `{{LESSON_ID}}` | The lesson ID, such as `A03`. |
| `{{LESSON_TITLE}}` | The human title, without the lesson ID. |
| `{{MINUTES}}` | The duration, usually `5`. |
| `{{PREV_FILE}}` / `{{PREV_ID}}` | The previous lesson in the sequence; omit the link if none. |
| `{{NEXT_FILE}}` / `{{NEXT_ID}}` | The next lesson in the sequence; omit the link if none. |
| `{{WIN}}` | One observable thing the learner can do. |
| `{{INTRO}}` | A sentence tying the lesson to the mission and the prior lesson. |
| `{{KNOWLEDGE}}` | Two or three `<h2>` sections with cited claims. |
| `{{PRACTICE}}` | One practice recipe: quiz or real-world task. |
| `{{ANSWER_REVEAL}}` | The quiz answer reveal; omit it for a task. |
| `{{PRIMARY_SOURCE}}` | One high-trust link with a sentence on what to read. |
| `{{FOLLOW_UP_EXAMPLE}}` | A concrete question the learner might ask. |
| `{{REFERENCE_LINKS}}` | Links to reference documents; omit if none. |
| `{{SOURCES}}` | The numbered footer sources. |
| `{{QUIZ_SCRIPT}}` | The shared quiz script; omit it for a task. |

## The spine

1. Review marker.
2. Head: charset, viewport, title with the lesson ID, shared stylesheet.
3. `<main>`.
4. Kicker with the lesson ID and duration.
5. One `<h1>`.
6. Top prev/next nav.
7. “The win”: one observable outcome.
8. Intro: tie to the mission and the prior lesson.
9. Two or three knowledge sections; cite every claim.
10. Practice: exactly one recipe.
11. Answer reveal for a quiz.
12. Primary source.
13. “Ask me a follow-up.”
14. Reference links when they exist.
15. Footer nav: previous, all lessons, next. Then the sources.
16. Quiz script only when a quiz is present.

## Citations

Every knowledge claim gets a numbered citation. Cite from `RESOURCES.md`.

```html
<p>A claim that needs support.<a href="#s1">[1]</a></p>

<footer>
  <nav aria-label="Lesson navigation">...</nav>
  <p>Sources:
    <a id="s1" href="https://example.com">[1] Source name</a> ·
    <a id="s2" href="https://example.com">[2] Source name</a>
  </p>
</footer>
```

Rules:

- Number sources from `1` in each lesson.
- Every `href="#sN"` resolves to an `id="sN"` in the footer.
- Every source link is real and high-trust.
- Keep the footer nav before the sources.

## Practice: quiz

Use three or four questions. Give every question four options. Make every option in a question the same number of words, and the same number of characters if possible. Vary which position holds the correct answer. Make the distractors plausible. Do not give clues through formatting or order.

```html
<div class="quiz">
  <div class="q" data-correct="{{FEEDBACK_IF_CORRECT}}" data-wrong="{{FEEDBACK_IF_WRONG}}">
    <p><strong>Q1.</strong> {{QUESTION}}</p>
    <button data-ok="false">{{OPTION}}</button>
    <button data-ok="true">{{OPTION}}</button>
    <button data-ok="false">{{OPTION}}</button>
    <button data-ok="false">{{OPTION}}</button>
    <p class="feedback" aria-live="polite"></p>
  </div>
</div>
```

After the quiz, add the reveal and the shared script:

```html
<details>
  <summary>Why these answers?</summary>
  <p><strong>Q1</strong> — ...</p>
</details>
```

```html
<script src="../assets/quiz.js"></script>
```

Replace `{{ANSWER_REVEAL}}` with the `<details>` block and `{{QUIZ_SCRIPT}}` with the script tag. If there is no quiz, omit both.

## Practice: real-world task

Use three to five ordered steps and one observable completion criterion. Ask the learner to report back for feedback. Do not include the quiz script.

```html
<h2>Try it</h2>
<ol>
  <li>{{STEP}}</li>
  <li>{{STEP}}</li>
  <li>{{STEP}}</li>
</ol>
<p><strong>You are done when:</strong> {{DONE_CRITERION}}</p>
<p>Tell me what happened and I will give you feedback.</p>
```

## Optional blocks

Use these only when they serve the win.

```html
<figure>
  <img src="../assets/{{IMAGE}}" alt="{{ALT}}">
  <figcaption>{{CAPTION}}</figcaption>
</figure>
```

```html
<table>
  <thead>
    <tr><th>{{HEADING}}</th><th>{{HEADING}}</th></tr>
  </thead>
  <tbody>
    <tr><td>{{CELL}}</td><td>{{CELL}}</td></tr>
  </tbody>
</table>
```

```html
<pre><code>{{CODE}}</code></pre>
```

A custom interactive component mounts from `./assets/`:

```html
<div class="{{COMPONENT}}"></div>
<script src="../assets/{{COMPONENT}}.js"></script>
```

Rules:

- No inline `<style>` or `<script>`.
- No external CDNs, fonts, or scripts.
- Do not add a new CSS class unless you add it to `./assets/styles.css` first.
- Put reusable images and components in `./assets/`.
- Use a pre-sized image; the shared stylesheet does not resize images.

## Assets and hooks

- `../assets/styles.css`: required for every lesson.
- `../assets/quiz.js`: required only for a quiz.
- Quiz markup hooks: `.quiz`, `.q`, `button[data-ok]`, `.feedback`, `data-correct`, `data-wrong`.
- Use the existing classes: `.kicker`, `.quiz`, `.q`, `.feedback`; plain `details`, `summary`, `footer`, `pre`, `code`, `table`, `figure`.
- Do not invent classes. Add new styles to the shared stylesheet or a component in `./assets/`.

## Lesson index

`./lessons/index.html` is the table of contents. It is not a lesson: no letter, no number, no quiz script.

- Link `../assets/styles.css`.
- Use the review marker.
- Group lessons by topic letter in letter order. Use the topic names from the topics table in [LESSON-PLAN-FORMAT.md](./LESSON-PLAN-FORMAT.md).
- Under each topic, list lessons in number order: linked ID and title, duration, and the win.
- Put a “Start here” link to the first lesson.
- Link `bibliography.html` from the index footer.
- Create the index with the first lesson if it does not exist.
- Update the index after every lesson addition.

```html
<!-- AI-generated documentation (not reviewed by a human) -->
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Lessons — {{WORKSPACE_TOPIC}}</title>
  <link rel="stylesheet" href="../assets/styles.css">
</head>
<body>
  <main>
    <p class="kicker">Lesson index</p>
    <h1>Lessons</h1>
    <p>{{INTRO}}</p>

    <h2>A — {{TOPIC_A}}</h2>
    <ul>
      <li>
        <a href="A01-{{SLUG}}.html">A01 — {{LESSON_TITLE}}</a><br>
        {{MINUTES}} minutes · {{WIN}}
      </li>
    </ul>
  </main>
  <footer>
    <p>Start here: <a href="A01-{{SLUG}}.html">Lesson A01 — {{LESSON_TITLE}}</a>.</p>
    <p>Every cited source: <a href="bibliography.html">bibliography</a>.</p>
  </footer>
</body>
</html>
```

`{{WORKSPACE_TOPIC}}` is the course topic, `{{TOPIC_A}}` is the topic name, and `{{SLUG}}` is the dash-case part of the filename.

<!-- AI-generated documentation (not reviewed by a human) -->
## Bibliography

`./lessons/bibliography.html` is the course bibliography. It is not a lesson: no letter, no number, no quiz script. Create it with the first lesson and update it after every lesson.

- Link `../assets/styles.css`.
- Use the review marker.
- Keep one entry per unique source, identified by its URL.
- Order entries by first citation in course order. Append a new source when it first appears; do not reorder existing entries.
- Use one `<li>` per source. Link the canonical title to the source URL.
- Under each source, list every citation as `<LESSON_ID> [N]`, linking the lesson ID to its file. List citations in course order.
- Keep the fuller title when a lesson footer uses a shorter label.
- Do not mark primary or secondary sources.
- Do not list a source no lesson cites.
- Link back to `index.html`.

```html
<!-- AI-generated documentation (not reviewed by a human) -->
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Bibliography — {{WORKSPACE_TOPIC}}</title>
  <link rel="stylesheet" href="../assets/styles.css">
</head>
<body>
  <main>
    <p class="kicker">Bibliography</p>
    <h1>Bibliography</h1>
    <p>Every source cited by the lessons, one entry per unique source in first-citation order. Each entry lists the lessons and citation numbers that use it.</p>

    <ul>
      {{SOURCES}}
    </ul>
  </main>
  <footer>
    <p><a href="index.html">All lessons</a></p>
  </footer>
</body>
</html>
```

`{{WORKSPACE_TOPIC}}` is the course topic and `{{SOURCES}}` is the list of unique sources.

A source list item:

```html
<li>
  <a href="{{URL}}">{{SOURCE}}</a><br>
  Cited in {{CITATIONS}}.
</li>
```

`{{URL}}` is the source URL, `{{SOURCE}}` is the canonical title, and `{{CITATIONS}}` is a comma-separated list such as `<a href="A01-{{SLUG}}.html">A01</a> [1]`.

## Pre-save checklist

- [ ] One observable win, about five minutes, tied to the mission and the previous lesson; nothing beyond the win.
- [ ] The filename, kicker, `<title>`, and `<h1>` use the same lesson ID and title; there is exactly one `<h1>`.
- [ ] The head links `../assets/styles.css`; the review marker is present; the body uses `<main>`.
- [ ] Two or three knowledge sections; every claim cites a source from `RESOURCES.md`.
- [ ] Every citation resolves to a numbered footer source, and every source is a real link.
- [ ] Exactly one practice recipe: quiz or real-world task.
- [ ] Quiz: 3–4 questions, four options, equal word/character counts, correct position varied, plausible distractors, immediate feedback, and a “Why these answers?” reveal.
- [ ] Task: 3–5 ordered steps, a “You are done when…” criterion, and a feedback prompt.
- [ ] Primary source, follow-up prompt, and reference links are present where they apply.
- [ ] Top nav and footer nav include previous/next where they exist; the footer always links to `index.html`.
- [ ] The lesson appears in `./lessons/index.html` with its ID, title, duration, and win.
<!-- AI-generated documentation (not reviewed by a human) -->
- [ ] Every footer source appears in `./lessons/bibliography.html`; a repeated source reuses its existing entry and adds this lesson's citation.
- [ ] No inline `<style>`/`<script>`, no external CDNs, and no new CSS classes without a stylesheet update.
- [ ] No `{{...}}` placeholders remain; no dead links.
- [ ] The page opens from disk; the quiz works; print preview and a narrow width are readable.
