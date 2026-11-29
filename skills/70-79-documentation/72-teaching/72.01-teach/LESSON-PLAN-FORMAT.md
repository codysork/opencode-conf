# Lesson Plan Format

Write a short plan before authoring each lesson. Create `./lesson-plans/` lazily, on the first plan.

## Series (Example)

| Letter | Topic | Examples |
|---|---|---|
| `A` | Agents and skills | skill IDs, descriptions, authoring, agent config |
| `B` | Agentic workflows | workflow patterns, orchestration, tools, guardrails |

Add a new letter only with user confirmation. Never renumber an existing lesson.

## Naming

- Lesson: `./lessons/<LETTER><NN>-<dash-case-name>.html`
- Plan: `./lesson-plans/<LETTER><NN>-<dash-case-name>.md`
- `<NN>` is two digits: the next free number within the series.
- The lesson ID appears in the kicker, title, and cross-links.

## Template

```md
# Lesson <LETTER><NN>: <title>

- Series: <A or B>
- Win: <one observable thing the learner can do>
- Why now: <mission criterion and prior lesson or learning record>
- Knowledge: <claims, each cited from RESOURCES.md>
- Practice: <quiz or task; equal-word options; correct position varies>
- Primary source: <one high-trust link>
- Reference doc: <path, or none>
- Links: <previous and next lesson IDs>
- Evidence of learning: <what counts as understanding>
```

## Rules

- One win, about five minutes.
- Cite every knowledge claim from `RESOURCES.md`.
- Plan before writing HTML; update the plan if it changes mid-lesson.
- Write a learning record only after the learner demonstrates understanding.
