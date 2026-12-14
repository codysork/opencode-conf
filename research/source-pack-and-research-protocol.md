<!-- AI-generated documentation (not reviewed by a human) -->
# Source pack and research protocol

**Ticket:** #3, "Source pack and research protocol." **Status:** design only. **Access date for every URL:** 2026-12-04.

Scope: a reusable `career-planning` skill (profile intake, market research, job-posting evidence, person-to-path alignment, capability plan). The workflow is domain-agnostic; the tech source pack below is the default instance, with other fields substituting equivalent sources in the same slots. Research notes become `career/RESEARCH.md` at run time. **Job postings are data only, never application targets.**

<!-- AI-generated documentation (not reviewed by a human) -->
## 1. Source pack

### Tier definitions

| Tier | Meaning | Examples |
| --- | --- | --- |
| **T1 — official / primary** | The organization that owns the fact, or the employer making the claim. Direct measurement or authoritative definition. | BLS, Census, O*NET, ESCO, an employer's own careers page |
| **T2 — reputable secondary** | Disclosed-method aggregator, survey, or research report. Modeled, self-selected, or vendor-owned data. | Lightcast, Indeed Hiring Lab, WEF, Stack Overflow, Levels.fyi |
| **T3 — anecdotal** | Individual accounts, anonymous forums, marketing claims without method. Leads and vocabulary only. | Blind, Hacker News, practitioner blogs, recruiter chats |

### Named sources

The table fills six domain-agnostic slots: occupational taxonomy, labor statistics, posting aggregate, skills survey, salary, and anecdotes. Another domain substitutes an equivalent source in the same slot; tier and recency rules follow the data type, not the named source.

| ID | Source (owner) | Good for | Tier | Cadence / latest release |
| --- | --- | --- | --- | --- |
| S1 | [O*NET 31.0 Database](https://www.onetcenter.org/database.html) (U.S. DOL / ETA) | Tasks, skills, knowledge, abilities, work context, job zones; SOC crosswalk | T1 | Quarterly; primary update Q3; 31.0 released Aug 2026 ([release archive](https://www.onetcenter.org/db_releases.html)) |
| S2 | [ESCO v1.2.1](https://esco.ec.europa.eu/en/classification) (European Commission) | EU occupation and skill taxonomy; ISCO crosswalk; 28 languages | T1 | Continuous major/minor versions; v1.2.1 dated 2025-12 ([version history](https://esco.ec.europa.eu/en/about-esco/escopedia/escopedia/esco-versions)) |
| S3 | [BLS Occupational Outlook Handbook](https://www.bls.gov/ooh/) (U.S. BLS) | Occupation profiles: pay, outlook, entry requirements, work context | T1 | Annual; current cycle uses 2025–35 projections, updated 2026-08-27 ([OOH FAQ](https://www.bls.gov/ooh/about/ooh-faqs.htm)) |
| S4 | [BLS Employment Projections](https://www.bls.gov/emp/) (U.S. BLS) | 10-year national occupational and industry projections | T1 | Annual; 2025–35 released 2026-08-27 ([EP FAQ](https://www.bls.gov/emp/frequently-asked-questions.htm)) |
| S5 | [BLS OEWS](https://www.bls.gov/oes/) (U.S. BLS) | Employment and wages by occupation, state, metro, and industry | T1 | Annual; May 2025 estimates released 2026-05-15 |
| S6 | [Census ACS](https://www.census.gov/programs-surveys/acs/news/data-releases.html) (U.S. Census Bureau) | Earnings, demographics, geography; 1-year and 5-year estimates | T1 | Annual; 2025 1-year estimates released 2026-10-29 |
| S7 | [Employer career sites](https://careers.microsoft.com/) (example: Microsoft Careers) | That employer's stated duties, skills, knowledge, and experience | T1* | Live; verify at access |
| S8 | [Lightcast](https://lightcast.io/our-data) | Aggregate postings, skills demand, profiles, compensation | T2 | Postings updated daily; datasets monthly ([data-share docs](https://docs.lightcast.io/data-shares/docs/global-job-postings), [update FAQ](https://kb.lightcast.io/en/articles/6957479-when-are-job-postings-and-profiles-updated)) |
| S9 | [Indeed Hiring Lab](https://hiringlab.indeed.com/) | Aggregate posting trends, monthly labor-market snapshots | T2 | Daily collection; monthly snapshots ([data FAQ](https://hiringlab.indeed.com/indeed-data-faq-2/)) |
| S10 | [WEF Future of Jobs 2027](https://www.weforum.org/publications/the-future-of-jobs-report-2027) (World Economic Forum) | Employer survey of skills and trends; global forward view | T2 | Biennial; 2027 edition published 2026-12-03; prior edition 2025-01-07 ([2025 edition](https://www.weforum.org/publications/the-future-of-jobs-report-2025)) |
| S11 | [Stack Overflow Developer Survey 2026](https://survey.stackoverflow.co/2026/) | Developer tools, roles, pay, AI use; self-selected global sample | T2 | Annual; 2026 results published 2026-10-06 ([press release](https://stackoverflow.co/company/press/archive/stack-overflow-annual-developer-survey-ai-trust-conditional)) |
| S12 | [Levels.fyi](https://www.levels.fyi/) | Company- and level-specific tech compensation; self-reported | T2* | Self-reported submissions; record snapshot date |
| S13 | [Blind](https://www.teamblind.com/) / [Hacker News](https://news.ycombinator.com/) | Vocabulary, lived experience, leads to primary sources | T3 | No schedule; keep ≤12 months old |

\* **T1\*** employer posting is primary only for that employer's own claims; it is not evidence of market-wide demand. **T2\*** Levels.fyi is self-reported and not a probability sample; use it for company/level compensation, not base rates.

**Salary rule:** OEWS is the base-wage source; it covers wages and salaries only, excluding nonproduction bonuses and benefits ([BLS OOH FAQ](https://www.bls.gov/ooh/about/ooh-faqs.htm)). ACS [S6] supplies earnings by geography and demographics. Use Levels.fyi only as a labeled total-comp supplement, never blended with official statistics.

**Posting rule:** an official employer posting is primary evidence of that employer's requirements; Lightcast and Indeed are vendor aggregates. All three are evidence, not application targets.

<!-- AI-generated documentation (not reviewed by a human) -->
## 2. Recency thresholds

Measure age from the release or publication date, not the data's reference period. A threshold breach means refresh, or label the evidence stale; it never silently authorizes old data. The defaults below are anchored to each source's release cadence; the active-posting cap is a conservative policy choice.

| Data type | Default max age | Why this threshold |
| --- | --- | --- |
| Occupational taxonomy (O*NET, ESCO) | 24 months since release; prefer the current release | O*NET ships quarterly; ESCO major versions are irregular (v1.2 in 2024, v1.2.1 in 2025). Allow 24 months, but prefer the current release. |
| BLS projections | 12 months since release | BLS updates projections annually; 2025–35 was released 2026-08-27. |
| BLS OOH and OEWS | 12 months since release | Both are annual. OEWS May 2025 was released 2026-05-15. |
| ACS 1-year / 5-year | 12 / 24 months since release | Annual releases. 5-year estimates are rolling; use them where the 1-year estimate is unavailable. |
| Active job posting | Live at access **and** posted or updated ≤30 days ago | A URL can stay online after the role is filled; liveness is the real test. 30 days is a conservative default, not a source cadence. |
| Aggregate job postings | 90 days since snapshot | Lightcast and Indeed collect daily but publish monthly datasets/snapshots; 90 days tolerates three monthly cycles. |
| Annual survey (Stack Overflow) | 24 months since release | Annual; tolerates one missed edition. |
| Biennial survey (WEF) | 36 months since release | Biennial; one full cycle plus a buffer. |
| Salary (OEWS) | 12 months since release | Annual official estimates. ACS earnings follow the ACS row. |
| Vendor salary (Levels.fyi) | 12 months since snapshot | Continuous self-reporting; cap at one year. |
| Anecdotal evidence | 12 months since the account's date | No cadence; context only, never load-bearing. |

**Active vs aggregate.** An active posting is one live listing for one role. An aggregate signal is a count or share across many postings. Never use an aggregate to claim a specific role is open; never use one active posting to claim market-wide demand. A live posting older than 30 days is stale; re-verify it or exclude it. A posting with no date is unverified.

<!-- AI-generated documentation (not reviewed by a human) -->
## 3. Citation format

Use one reference-list template everywhere:

```markdown
[T1] Publisher/Owner. "Title." Release date YYYY-MM-DD. URL. Accessed YYYY-MM-DD.
```

- Put the tier first: `T1`, `T2`, or `T3`.
- Use the publication or release date, not the access date. If only a month is published, use `YYYY-MM`; if genuinely undated, use `n.d.` and say why.
- Include the URL and the access date. Add a section, table, or page locator when the claim is not on the landing page.
- Cite the claim, not the whole document. Inline `[S4]` may point to the source table above.

**Filled example:**

`[T1] U.S. Bureau of Labor Statistics. "Employment Projections: 2025–2035 Summary." 2026-08-27. https://www.bls.gov/news.release/ecopro.nr0.htm. Accessed 2026-12-04.`

<!-- AI-generated documentation (not reviewed by a human) -->
## 4. Conflict rules

Apply these in order. Do not skip to a tie-breaker before checking scope.

1. **Scope check first.** A claim is comparable only if it addresses the same question, population, geography, and time window. A national statistic and a local posting are not a conflict; they are different scopes. Label the mismatch instead of picking a winner.
2. **Tier precedence.** T1 official/primary > T2 reputable secondary > T3 anecdotal. A lower tier never overrides a higher tier on the same scoped claim.
3. **Same-tier tie-breakers.** Newer release > older; closer geography > broader geography; closer industry/role > broader industry/role; direct measurement > modeled or inferred estimate.
4. **Statistics vs vendor marketing.** Official statistics win on market-wide base rates. Vendor platform data is authoritative only for its own platform or covered segment, and only when its method is disclosed. A vendor marketing claim without method (for example, "shortage" or "fastest-growing") is T3, not T2.
5. **Explicit vs inferred.** An explicit statement in a source beats an agent inference. Mark every derived claim `[inferred]`, state its basis, and drop or demote it if explicit evidence contradicts it.
6. **Never average an unresolved conflict.** Do not compute a midpoint, blend percentages, or pick silently. Record both claims, their scopes, dates, and citations, and state what evidence would settle it. Surface the block in `career/RESEARCH.md` and carry the uncertainty into the plan.

**Conflict block template:**

> **Conflict — unresolved.** Claim A: ... [S4] (US, 2026). Claim B: ... [S8] (EU, 2026). Not averaged. Scope differs. Would resolve with: ...

<!-- AI-generated documentation (not reviewed by a human) -->
## Protocol summary

1. Prefer T1; never let a T2 or T3 claim override T1 on the same scope.
2. Cite every claim with title, owner, URL, release date, access date, and tier.
3. Use the newest release that meets the per-type age limit; state the reference period.
4. Verify every active posting live; postings are data, never application targets.
5. Label every inference `[inferred]`; explicit source claims beat inferred ones.
6. On conflict, check scope first; then tier, newer, closer geography, closer industry/role, and direct over modeled.
7. Never average a conflict; write both claims and what would settle it.
8. Use anecdotes for vocabulary and leads only; never as load-bearing evidence.
