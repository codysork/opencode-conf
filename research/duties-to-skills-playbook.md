<!-- AI-generated documentation (not reviewed by a human) -->
# Duties-to-skills playbook

**Ticket:** [#4](https://github.com/codysork/opencode-conf/issues/4). **Status:** resolved design note for the future `career-planning` skill. **Scope:** one posting, parsed into duties and requirements, mapped to O*NET/ESCO evidence. **Out of scope:** ghost, stale, and deceptive-posting policy, owned by [#13](https://github.com/codysork/opencode-conf/issues/13).

Protocol from [#3](https://github.com/codysork/opencode-conf/issues/3): T1 beats T2 beats T3; an active posting must be live and posted or updated within 30 days; conflicts are never averaged; explicit evidence beats inferred evidence. This note applies that protocol and adds no competing source policy.

Citation IDs carry the tier. `T1-1` through `T1-5` are official primary sources. `T1*-6` and `T1*-7` are T1*: Cloudflare's own posting and its employer-authorized ATS record. They support claims about Cloudflare only, never market-wide demand. No T2 or T3 sources are used.

<!-- AI-generated documentation (not reviewed by a human) -->
## 1. Decision

Use two different paths, and never disguise one as the other.

| Path | Edge | Status |
| --- | --- | --- |
| Direct | Duty quote → O*NET task → DWA | Duty-to-task is a semantic match; task-to-DWA is published [T1-1] |
| Explicit | Duty or requirement quote → named skill/knowledge → ESCO concept | Concept match to a term named in the quote [T1-2] |
| Inferred | Duty quote → occupation or task → ESCO essential/optional skill or O*NET rating | Analyst judgment; state the basis [inferred] |

Only the task-to-DWA segment is a published duty-side edge. The duty-to-task match remains a judgment. ESCO's essential and optional relations are occupation-level priors, not proof that a specific duty or employer requires the skill [T1-4]. The output must keep those levels separate.

Rules:
1. Extract the quote first; normalize later.
2. Record one primary O*NET occupation and one primary ESCO occupation.
3. Map duties to O*NET tasks and DWAs; map named skills to ESCO concepts.
4. Mark every derived skill link `[inferred]` and state its basis.
5. Keep experience, education, credentials, location, and work authorization out of the skill list unless the posting names a skill.
6. Count postings, not mentions. Count explicit and inferred evidence separately.

<!-- AI-generated documentation (not reviewed by a human) -->
## 2. Taxonomy mechanics

**O*NET 31.0.** O*NET is organized by O*NET-SOC occupation. A task ID belongs to one occupation. Task IDs link many-to-many to Detailed Work Activities (DWAs); DWAs roll up through Intermediate Work Activities (IWAs) to Generalized Work Activities (GWAs) [T1-1]. For Software Developers (15-1252.00), O*NET publishes 17 task statements and 22 task-to-DWA rows [T1-1].

O*NET skill and knowledge ratings are occupation-level, not per task. The database also publishes skill-to-broad-work-activity links, but no task-to-skill or DWA-to-skill table [T1-1]. Therefore:
- The `task → DWA` segment is published; the `duty → task` match is a semantic judgment.
- `duty → skill` is always an inference unless the quote itself names the skill.

**ESCO v1.2.1 (released 2025-12) [T1-3].** ESCO occupations sit under ISCO-08 groups [T1-2] and relate to skill and knowledge concepts. "Essential" concepts are usually relevant for an occupation independent of work context, employer, or country; "optional" concepts depend on employer, context, or country [T1-4]. ESCO v1.2.1's software developer (2512.4) has 24 essential and 84 optional relations [T1-2].

Pin the ESCO release. An unversioned API response returned software developer as 2512.3 with 23 essential and 63 optional relations; the pinned `selectedVersion=v1.2.1` response returned 2512.4 with 24 and 84 [T1-2]. Do not let an unpinned lookup silently change the occupation code or skill set.

**Posting fields.** Schema.org JobPosting defines `title`, `description`, `datePosted`, `validThrough`, `responsibilities`, `qualifications`, `skills`, `experienceRequirements`, `educationRequirements`, `hiringOrganization`, `jobLocation`, and `employmentType` [T1-5]. Read structured fields when present; otherwise parse headings and bullets. A schema field name does not establish modal force: `qualifications` may contain desirable items [inferred; basis: modal-force labels come from the posting text, not the field name].

**Combination rule.** Use O*NET for task/DWA structure and ESCO for named skill vocabulary. Do not equate an O*NET DWA with an ESCO skill; they are different concepts with different owners. Use each as evidence in its own column.

<!-- AI-generated documentation (not reviewed by a human) -->
## 3. Decomposition

Extract from responsibility and qualification sections only. Preserve the section locator, for example `What you'll do`, third bullet. Do not scrape company marketing or EEO text as duties.

One row equals one claim:
- Quote: verbatim, with the minimum surrounding context.
- Modal force: `duty`, `required`, `desirable`, `bonus`, or `context`.
- Type: `skill`, `knowledge`, `experience`, `education`, `credential`, `location`, or `other`.
- Logic: preserve `AND`, `OR`, "at least one", and numeric thresholds.
- Source locator: heading and bullet or paragraph.

Do not:
- Turn "desirable" into "required" or "bonus" into a requirement.
- Convert "5+ years" into a proficiency level.
- Flatten "Go, Java, C#, Rust, or C++" into five separate requirements; it is one disjunctive requirement.
- Split a single action into invented sub-duties, or merge separate bullets into one claim.
- Paraphrase away ambiguity. If the quote is vague, record it as vague and leave it unmapped.

A quote may produce multiple mappings. A duty may link to more than one O*NET task and more than one ESCO skill. The inverse is also true: several duties may share one task or skill.

<!-- AI-generated documentation (not reviewed by a human) -->
## 4. Mapping

1. **Resolve the occupation from title plus duties.** Title alone is not enough. Record one primary O*NET-SOC code and one primary ESCO occupation; list secondary candidates without counting them.
2. **Match each duty to an O*NET task.** Require alignment of action, object, and outcome. Use `direct` when all three align, `partial` when one is missing or the scope is broader or narrower, and `unmapped` when no defensible task exists.
3. **Attach every published DWA for an accepted task.** The task-to-DWA edge is many-to-many, so do not choose one DWA by keyword. Carry the task ID and all accepted DWA IDs.
4. **Assign skills conservatively.** If the quote names a skill or knowledge concept, map it explicitly to the ESCO concept. Otherwise infer only from the accepted task/DWA or the ESCO occupation prior, and write the basis.
5. **Classify requirements separately.** Map named skills; keep experience duration, education, credentials, and work authorization as their own types. An experience requirement is not a skill.
6. **Review against explicit evidence.** If a posting names a skill, that beats an occupation prior. If O*NET and ESCO disagree, keep both claims labelled by source; do not average them.

**Status labels for a mapping row.** `direct`, `partial`, and `unmapped` describe the O*NET task link. `explicit` and `inferred` describe whether the skill is named in the quote or derived. Do not use "direct" to mean "the employer requires this skill."

ESCO's essential set is a broad prior, not a requirement list. Optional concepts are candidates that may become relevant when the posting names them. Neither set is a demand count [inferred; basis: ESCO definitions in T1-4].

O*NET's Essential Skills for 15-1252.00 are generic: Critical Thinking ranks highest (importance 3.88), and Active Learning and Reading Comprehension tie for second (3.50) [T1-1]. They do not distinguish the database duties below [inferred; basis: the rated set is limited to general skills]. Use them as occupation-level priors, not as duty-level skill mappings. O*NET Software Skills can support a named tool only when the posting names that tool; the tool list is not a skill inference engine [inferred; basis: T1-1 table structure].

<!-- AI-generated documentation (not reviewed by a human) -->
## 5. Posting gate and validity statuses

The gate decides whether a page is usable as posting evidence. It is not a fraud or ghost-job test. `rejected` means "not usable as evidence," not "fake."

**Minimum gate.**
1. **Identity:** named employer, role title, and canonical URL. An aggregator search result is not a posting.
2. **Access:** the canonical page returns HTTP 200 and is not a login or consent interstitial.
3. **Substance:** at least two concrete, role-specific duty statements. One thin duty is `limited`; no duty text is `rejected`.
4. **Coherence:** the title, duties, and stated occupation describe one role. A sales page titled "Senior Engineer" is rejected.
5. **Provenance:** every quote has a section locator; dates and the access timestamp are recorded.
6. **Date:** `datePosted`, `updated_at`, or an equivalent is present. Missing date caps the posting at `limited`; it is not by itself a rejection.

Two duties is a policy threshold, not a taxonomy fact [inferred; basis: one bullet cannot distinguish a role-specific posting from boilerplate]. The threshold may be revisited after the first validation run.

| Status | Test | Permitted use |
| --- | --- | --- |
| `usable` | Passes identity, access, substance, coherence, provenance, and has a date | Duty evidence, explicit/inferred counts, and worked examples |
| `limited` | One thin duty, missing date, generic boilerplate, or ambiguous occupation | Vocabulary and candidate leads only; no frequency claims |
| `rejected` | No employer/title, inaccessible, no duty text, not a single-role posting, or clear title/duty contradiction | Audit log only; exclude from evidence |

A 200 response is an access check, not a hiring-intent check. That judgment belongs to #13. This gate only answers: "Can I quote and map this page without inventing content?"

<!-- AI-generated documentation (not reviewed by a human) -->
## 6. Aggregation and output contract

The runtime artifact is defined by #7; these are the minimum fields.

| Level | Required fields |
| --- | --- |
| Posting | stable ID, employer, title, URL, first published, updated, `validThrough`, accessed, status, gate failures, primary O*NET code, primary ESCO URI, secondary candidates |
| Duty | duty ID, verbatim quote, section locator, modal force, O*NET task ID, link status, DWA IDs, ESCO skill URIs, evidence (`explicit`/`inferred`), basis |
| Requirement | requirement ID, verbatim quote, section locator, type, value/threshold, logic (`AND`/`OR`), ESCO skill URIs, evidence, basis |
| Aggregate | scope, denominators, counts by status, counts by evidence type, source labels, unresolved conflicts |

Aggregation rules:
- The unit is the posting. A skill counts at most once per posting even if the page mentions it repeatedly.
- Report `fetched`, `usable`, `limited`, and `rejected` counts. Use `usable` as the denominator for evidence claims; report `limited` separately.
- Keep `explicit_posting_count` and `inferred_posting_count` in separate columns. Never add them into a single demand score.
- Keep O*NET importance/level and ESCO essential/optional labels as source-specific metadata. Do not convert them into hiring probabilities.
- Stratify by occupation, geography, and time window before comparing postings. Different scopes are not a conflict; label the mismatch.
- Record unresolved conflicts with both claims, both citations, their scopes, and the evidence that would settle them. Never average.
- Keep rejected rows in the audit log but out of the evidence denominator.
- A single posting is an employer's claim, not market demand. A T1* posting cannot support a market-wide statement.

No confidence percentage. Use the ordinal labels above and preserve the quote; a fake precision score would hide the inference.

<!-- AI-generated documentation (not reviewed by a human) -->
## 7. Worked example: Cloudflare, Senior Software Engineer, CockroachDB

Source: Cloudflare posting `8431866`, Austin, TX or London, UK (hybrid), first published 2026-12-03, updated 2026-12-04 [T1*-6; T1*-7]. The page returned HTTP 200 on 2026-12-05. It is within the 30-day cap [inferred; basis: dates above], but this is not proof the role is open; #13 owns that judgment.

**Gate result: `usable`.** Employer and title are present, five duty bullets are visible [T1*-6], and the dates come from the employer-authorized ATS record [T1*-7]. The rendered page hides the dates [T1*-6], so record the ATS endpoint alongside the public URL.

**Occupation.** Primary O*NET: 15-1252.00 Software Developers. Primary ESCO: 2512.4 software developer in v1.2.1 [T1-2]. The fit is partial: the role is a specialized distributed-database engineering role, while both occupations are broad [inferred; basis: duty rows below]. Seniority is not encoded in either taxonomy [T1-1; T1-2]. Occupation resolution is inferred from the duties, not from the title alone [inferred; basis: D1-D5].

**O*NET skill prior.** Critical Thinking (3.88) and Reading Comprehension (3.50) are occupation-level Essential Skills; they apply to the role, not to a specific duty, and are not counted as duty evidence [T1-1].

Duty evidence, with O*NET task/DWA links and ESCO priors (`E` = essential, `O` = optional) [T1*-6]:

| ID | Verbatim evidence and locator | O*NET task → DWA | ESCO prior | Tag |
| --- | --- | --- | --- | --- |
| D1 | "Write a design document for bringing a new region online." (`What you'll do`, bullet 1) | 21661 → `4.A.2.a.4.e.5` (partial) | `analyse software specifications` (E); `define technical requirements` (E) | Quote explicit; task partial; skills inferred |
| D2 | "Profile and remove a bottleneck in the Raft log write path." (`What you'll do`, bullet 2) | 21670 → `4.A.2.b.2.b.7` (direct) | `debug software` (E); `ICT debugging tools` (E) | Quote explicit; task direct; skills inferred |
| D3 | "Backport a fix into the Pebble storage engine." (`What you'll do`, bullet 3) | 21670 → `4.A.2.b.2.b.7` (direct) | `debug software` (E); `computer programming` (E) | Quote explicit; task direct; skills inferred |
| D4 | "Build tooling that safely rolls a change across hundreds of nodes." (`What you'll do`, bullet 4) | 21667 → `4.A.2.b.2.b.10` (partial) | `tools for software configuration management` (E); `computer programming` (E) | Quote explicit; task partial; skills inferred |
| D5 | "Track down why a range won't stay replicated." (`What you'll do`, bullet 5) | 21670 → `4.A.2.b.2.b.7`; 21676 → `4.A.2.a.1.g.6` (partial) | `debug software` (E); `ICT debugging tools` (E) | Quote explicit; task partial; skills inferred |

Basis for each `skills inferred` cell: the duty action in the quote, read against the named ESCO prior; no duty bullet names the ESCO label. For example, D2's "profile and remove a bottleneck" entails `debug software`, but the quote does not use that label.

Requirement evidence from "Examples of desirable skills, knowledge and experience" [T1*-6]:

| ID | Verbatim evidence | Type | Taxonomy result | Tag |
| --- | --- | --- | --- | --- |
| Q1 | "5+ years experience working with distributed systems or developing on cloud platforms." | Experience; duration plus domain | No ESCO 2512.4 relation names distributed systems or cloud platforms as such; `do cloud refactoring` is the closest optional concept and does not cover the whole claim. Do not invent a mapping [T1-2] | Explicit quote; unmapped skill |
| Q2 | "Knowledge of at least one modern strongly-typed programming language such as Go, Java, C#, Rust, or C++." | Knowledge; one-of constraint | ESCO optional: `C++`, `C#`, `Java (computer programming)`; no `Go` or `Rust` in 2512.4's 84 optional relations [T1-2]. O*NET Software Skills: `Go`, `C++`, `C#`, `Oracle Java`; no `Rust` [T1-1] | Explicit quote; partial coverage |
| Q3 | "You will work primarily in Go, alongside C++, Rust and Bazel." (`What you'll do`, after the bullets) [T1*-6] | Context | Go is in O*NET's software-skills list [T1-1]; Go, Rust, and Bazel are absent from 2512.4's essential/optional relations [T1-2] | Explicit quote; partial coverage |

The "Bonus Points" section is lower-precedence evidence [T1*-6]. It is not merged into Q1 or Q2. Its consensus and database-internals items are candidates for a profile gap only after the requirement rows are fixed.

**What the example shows** [inferred; basis: the rows above].

- Two duties (D2, D3) link directly to O*NET task 21670; three duties are partial because the taxonomies lack distributed-database and release-engineering granularity.
- Every ESCO skill from a duty is inferred. The quote is explicit; the skill label is not.
- Q1 is experience, not a skill. Q2 is a disjunction, not five requirements.
- Go and Rust are absent from ESCO 2512.4's relations. That absence is a coverage gap, not evidence that Cloudflare does not require them. The explicit posting wins.
- This posting supports statements about Cloudflare. It does not show that distributed systems, Go, or CockroachDB are in market-wide demand.

<!-- AI-generated documentation (not reviewed by a human) -->
## 8. Limits

- **No task-to-skill lookup.** O*NET publishes task-to-DWA links and occupation-level ratings; therefore skill attribution to a duty is judgment [inferred; basis: T1-1].
- **Different geographies.** O*NET is published by the U.S. Department of Labor; ESCO by the European Commission [T1-1; T1-2]. Occupation-name matches do not make labor markets comparable [inferred; basis: different owners and geographic scope].
- **Broad occupations.** 15-1252.00 and 2512.4 do not encode seniority, database internals, or release engineering [T1-1; T1-2]. The worked example needed partial links [inferred; basis: D1-D5].
- **Coverage gaps.** ESCO 2512.4 omits Go and Rust; O*NET's 15-1252.00 software-skills list omits Rust [T1-1; T1-2]. Absence is not a negative requirement [inferred; basis: posting Q2 and Q3 name the tools explicitly].
- **Version drift.** An unpinned ESCO call returned a different code and relation count [T1-2]. Record the version and access date.
- **Free-text parsing.** Publishing JobPosting markup is optional on the open web, and headings vary [T1-5]. The Cloudflare page hid its dates; the ATS record supplied them [T1*-6; T1*-7].
- **One employer.** A T1* posting is evidence for that employer's stated requirements only. It is not a market sample.
- **No ghost or stale classification.** #13 owns liveness, age, duplication, and deception. This playbook records access and date but does not decide whether a posting is real.
- **No hiring prediction.** The output describes content and coverage, not a candidate's chance or an employer's intent.

<!-- AI-generated documentation (not reviewed by a human) -->
## 9. Open questions

1. Which artifact stores these records: `career/RESEARCH.md`, a sidecar JSON file, or both? #7 owns this.
2. How should alignment or hiring probability use explicit versus inferred counts? #5 owns this; this note deliberately provides no score.
3. What confidence threshold, if any, should promote an inferred skill to a plan? Not defined here.
4. How should multi-occupation and seniority-ambiguous roles be represented? The primary/secondary split is a placeholder.
5. Should ESCO optional skills be candidates by default, or only when the posting names them? The conservative default here is "only when named or clearly entailed."
6. How should U.S./EU geography mismatches be surfaced in the final plan? #5 and #7 need a decision.

<!-- AI-generated documentation (not reviewed by a human) -->
## References

All URLs accessed 2026-12-05.

[T1-1] U.S. Department of Labor, Employment and Training Administration. "O*NET 31.0 Database." 2026-08. https://www.onetcenter.org/database.html. Accessed 2026-12-05. Tables used: Task Statements, Tasks to DWAs, Work Activities, Essential Skills, Software Skills, Knowledge.

[T1-2] European Commission. "ESCO v1.2.1: software developer (2512.4), API record, selectedVersion=v1.2.1." 2025-12. https://ec.europa.eu/esco/api/resource/occupation?uri=http%3A%2F%2Fdata.europa.eu%2Fesco%2Foccupation%2Ff2b15a0e-e65a-438a-affb-29b9d50b77d1&language=en&selectedVersion=v1.2.1. Accessed 2026-12-05.

[T1-3] European Commission. "ESCO v1.2.1." 2025-12. https://esco.ec.europa.eu/en/about-esco/escopedia/escopedia/esco-v121. Accessed 2026-12-05.

[T1-4] European Commission. "Two pillar structure of ESCO." n.d. (living glossary; no publication date shown). https://esco.ec.europa.eu/en/about-esco/escopedia/escopedia/two-pillar-structure-esco. Accessed 2026-12-05.

[T1-5] Schema.org. "Full Release Summary: Schema.org 30.1." 2026-09-16. https://schema.org/version/30.1/. Accessed 2026-12-05.

[T1*-6] Cloudflare. "Senior Software Engineer, CockroachDB." First published 2026-12-03; updated 2026-12-04. https://job-boards.greenhouse.io/cloudflare/jobs/8431866. Accessed 2026-12-05.

[T1*-7] Greenhouse. "Cloudflare job 8431866 record." Updated 2026-12-04. https://boards-api.greenhouse.io/v1/boards/cloudflare/jobs/8431866. Accessed 2026-12-05.
