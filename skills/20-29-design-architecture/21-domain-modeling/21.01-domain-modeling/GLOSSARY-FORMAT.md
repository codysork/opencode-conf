# GLOSSARY.md Format

## Structure

```md
# {Context Name}

{One or two sentence description of what this context is and why it exists.}

This glossary lists **Base terms** first, then deeper terms by depth and theme.

## Base terms

**Customer**:
A person or organization that buys goods or services.
_Avoid_: Client, buyer, account

**Order**:
A request to buy goods or services.
_Avoid_: Purchase, transaction

## Billing

**Invoice**:
A request for payment for an **Order**, sent to its **Customer** after delivery.
_Avoid_: Bill, payment request

## Fulfillment

**Line item**:
One product on an **Order**.
_Avoid_: order row

**Shipment**:
The delivery of an **Order** to a **Customer**.
_Avoid_: delivery
```

## Rules

- **Be opinionated.** When multiple words exist for the same concept, pick the best one and list the others under `_Avoid_`.
- **Keep definitions tight.** One or two sentences max. Define what it IS, not what it does.
- **Bold other glossary terms inside a definition.** When a definition mentions another term, write it as `**Order**`, and let the sentence around it say how the two relate.
- **Only include terms specific to this project's context.** General programming concepts (timeouts, error types, utility patterns) don't belong even if the project uses them extensively. Before adding a term, ask: is this a concept unique to this context, or a general programming concept? Only the former belongs.
- Give each term one entry in `GLOSSARY.md`.

## Dependency graph

- A term depends on another term when its definition body bold-references a term defined in the same `GLOSSARY.md`.
- Ignore `_Avoid_` lines, the context description, code spans, and bold terms not defined in the same glossary.
- A bold self-reference counts as a cycle.
- Audit the graph before computing depth or ordering terms.

## Audits

### Circular definitions

- Find every directed cycle in the dependency graph.
- Rewrite definitions to break every cycle. Ask the user for approval when a rewrite changes meaning.
- Do not delete a term silently. Stop and ask if a term cannot be defined without the cycle.
- A glossary is not done while a cycle remains.

### Duplicate terms

- Merge duplicate entries when their meanings agree, combining distinct definitions and `_Avoid_` lists.
- Stop for user review when duplicate definitions conflict.

## Depth and base terms

- Compute depth after cycles are removed.
- A term with no local dependencies has depth `0`.
- Any other term has depth `1 + max(depth of each direct local dependency)`; use the longest path.
- A base term has depth `0` or `1` and is referenced by at least two distinct terms of greater depth.
- Include every local dependency of a base term in `Base terms` too.
- If no term qualifies, treat all depth-0 terms as base terms.
- Leave low-reference depth-0 terms that do not qualify in thematic headings.

## Layout and ordering

- Write a one- or two-sentence Organization note after the context description:
  base terms come first, then deeper terms ordered by depth and theme.
- Put `## Base terms` first.
- If `Base terms` has 10 terms or fewer, order them by depth then alphabetically.
- If `Base terms` has more than 10 terms, group them into `###` subsections by theme; each subsection
  has at most 10 terms, with 3–7 preferred.
- Order `Base terms` subsections by their shallowest term's depth, then alphabetically; order terms
  within each subsection by depth, then alphabetically.
- Group remaining terms under thematic headings based on domain meaning; each term appears once.
- Keep each thematic heading to no more than 10 terms; 3–7 is preferred.
- Split a heading that exceeds 10 terms into coherent thematic headings. Do not force-merge sections
  below 3 terms unless they share a genuine theme.
- Order thematic headings by their shallowest term's depth, then alphabetically.
- Order terms within each heading by depth, then alphabetically.

## Worked example

In the example above, **Customer** and **Order** have depth `0` and are each referenced by at
least two deeper terms, so they are base terms. **Invoice**, **Line item**, and **Shipment**
have depth `1`; they appear under `Billing` and `Fulfillment`, which are ordered alphabetically
because their shallowest depths tie.

## Single vs multi-context repos

**Single context (most repos):** One `GLOSSARY.md` at the repo root.

**Multiple contexts:** A `GLOSSARY-MAP.md` at the repo root lists the contexts, where they live, and how they relate to each other:

```md
# Glossary Map

## Contexts

- [Ordering](./src/ordering/GLOSSARY.md): receives and tracks customer orders
- [Billing](./src/billing/GLOSSARY.md): generates invoices and processes payments
- [Fulfillment](./src/fulfillment/GLOSSARY.md): manages warehouse picking and shipping

## Relationships

- **Ordering → Fulfillment**: Ordering emits `OrderPlaced` events; Fulfillment consumes them to start picking
- **Fulfillment → Billing**: Fulfillment emits `ShipmentDispatched` events; Billing consumes them to generate invoices
- **Ordering ↔ Billing**: Shared types for `CustomerId` and `Money`
```

The skill infers which structure applies:

- If `GLOSSARY-MAP.md` exists, read it to find contexts
- If only a root `GLOSSARY.md` exists, single context
- If neither exists, create a root `GLOSSARY.md` lazily when the first term is resolved

When multiple contexts exist, infer which one the current topic relates to. If unclear, ask.
