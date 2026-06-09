# DemocracyWatch — Concept

> A continuously-updated, deeply-sourced observatory of the health of the world's
> democracies. It scores each country across ~30 essential dimensions, tracks the
> living storylines (threats and reforms) inside each country over time, explains
> *why* a country is where it is, and turns the best ideas working anywhere into a
> concrete action plan for everywhere.

---

## 1. Vision

Citizens, journalists, researchers, and policymakers lack a single place that answers,
for *any* country: **How healthy is this democracy right now, where is it heading,
what is threatening it, what is improving it, and what could it learn from others?**

Professional indices (V-Dem, Freedom House, EIU) answer the first two well but update
once a year, read as dense academic data, and stop short of *prescription*.
DemocracyWatch adds three things they don't:

1. A **live leading edge** — continuous news monitoring that surfaces movement months
   before the annual indices catch it.
2. **Tracked storylines** — every meaningful threat or reform becomes a monitored
   "thread" with a lifecycle, so you can watch it persist, stall, escalate, or die.
3. **Prescription** — a best-practice library distilled from what actually works across
   all democracies, matched to each country's specific weaknesses as an action plan.

## 2. The five pillars

| # | Pillar | What it answers | Primary data source |
|---|--------|-----------------|---------------------|
| 1 | **Now** | How healthy is this democracy today, and why? | Live news pipeline |
| 2 | **Trajectory** | How has it evolved over decades? | Professional indices (backfill) |
| 3 | **Deep dive** | Exhaustive, dimension-by-dimension report | Both + thread history |
| 4 | **Action plan** | What should this country do, in its context? | Best-practice library |
| 5 | **Best practices** | What works anywhere and can inspire elsewhere? | Cross-country synthesis |

The deliberate emphasis is **long-term and deep**, not breaking-news. The news pipeline
exists to keep the deep picture current, not to be a feed.

## 3. The scoring framework — 30 dimensions

Scores are **grounded in established frameworks** so they are defensible and reconcilable
with professional work, rather than invented. Our 30 dimensions are a curated rollup of
V-Dem components and Freedom House / EIU sub-indicators, organized into 7 categories.

Each dimension is scored **0–100** (higher = healthier), carries a **weight**, and rolls
up to a category score and an overall **Democracy Health Score**.

### A. Electoral & Representation
1. **Free & fair elections** — elections are competitive, credible, and accepted.
2. **Suffrage & voter access** — universal franchise; low barriers to voting.
3. **Electoral administration integrity** — independent, professional election management.
4. **Peaceful transfer of power** — losers concede; incumbents leave.
5. **Political pluralism & competition** — real opposition can win.

### B. Rule of Law & Justice
6. **Judicial independence** — courts free from political control.
7. **Equality before the law** — law applied without favor.
8. **Constraints on the executive** — meaningful legislative/judicial checks.
9. **Anti-corruption & accountability** — graft is rare and punished.
10. **Due process & fair trial** — protection from arbitrary state action.

### C. Civil Liberties & Rights
11. **Freedom of expression** — speak and dissent without reprisal.
12. **Freedom of assembly & association** — protest and organize freely.
13. **Freedom of religion & belief** — no coerced or persecuted faith.
14. **Minority & group rights** — protection of vulnerable groups.
15. **Personal autonomy & freedom from arbitrary detention.**

### D. Media & Information
16. **Media freedom & pluralism** — diverse, independent outlets.
17. **Freedom from media capture** — no state/oligarch monopoly of voice.
18. **Information integrity** — resilience to disinformation.
19. **Journalist safety** — reporters work without violence or jail.
20. **Digital rights & internet freedom** — open, uncensored, surveillance-limited net.

### E. Civil Society & Participation
21. **Civil society vitality** — independent NGOs, unions, associations.
22. **Civic engagement** — citizens participate beyond voting.
23. **Academic & cultural freedom** — universities and the arts are free.

### F. Government Effectiveness & Integrity
24. **Bureaucratic quality & impartiality** — competent, non-partisan administration.
25. **Transparency & open government** — public access to information.
26. **Fiscal accountability** — public money is tracked and audited.
27. **Decentralization & local governance** — power distributed, not over-concentrated.

### G. Social Foundations & Cohesion
28. **Low political polarization** — disagreement without dehumanization.
29. **Social trust & inclusion** — trust across groups and in institutions.
30. **Absence of political violence** — security; no coups, militias, or terror.

> The exact weights and per-dimension scoring rubrics (the anchored 0/25/50/75/100
> descriptors and the evidence that counts) are specified in a companion `rubric.md`,
> the first build deliverable.

## 4. The living data model

Five entities carry the system:

- **Dimension** — one of the 30 above; definition, weight, scoring guidance.
- **Signal** — one atomic observation extracted from one article: country + dimension(s),
  polarity (threat / improvement / neutral), magnitude, date, source, confidence.
- **Thread** — a tracked storyline that groups related signals over time (e.g. "judicial
  reform bill," "press-law crackdown"). Has a **lifecycle** and a **decaying monitoring
  cadence** (see §5). This is the core differentiator.
- **Score** — a per-dimension time series. The historical tail is imported from indices;
  the recent edge is computed from signals.
- **BestPractice / ActionPlan** — the best-practice library is a pattern store ("what
  worked, where, on which dimension, how transferable"); an action plan is generated by
  matching a country's weakest dimensions to transferable best practices in its context.

## 5. The thread lifecycle (the differentiator)

Every meaningful event or initiative becomes a **Thread** and moves through states:

```
emerging ──▶ active ──▶ stalled ──▶ dormant ──▶ resolved / died
                 ▲           │
                 └───────────┘  (re-escalation)
```

- **Monitoring cadence decays** with quiet time: an active thread is checked weekly; a
  stalled one biweekly; a dormant one monthly; a dead one is archived but resurrectable.
- Each thread records **how long it has persisted**, its polarity, the dimensions it
  affects, and a running narrative of updates — including "nothing happened, it died."
- Threads are what let the product say: *"This threat to judicial independence has been
  live for 14 months and is escalating"* or *"This anti-corruption reform stalled after
  the first reading and is now dormant."*

## 6. Grounding sources (rubric + historical backfill)

| Source | What we take | Use |
|--------|-------------|-----|
| **V-Dem** (Varieties of Democracy) | ~470 indicators; gold standard | Rubric spine; trajectory |
| **Freedom House — Freedom in the World** | 25 sub-indicators since 1970s | Rubric; long history |
| **EIU Democracy Index** | 5 clean categories | Trajectory charts |
| **Polity5 / Bertelsmann (BTI)** | Institutional & transition data | Trajectory; context |
| **RSF, Transparency Int'l (CPI), V-Dem media data** | Press freedom, corruption | Dimension-specific |

Our live scores become the **leading edge** of a curve that already has 20–50 years of
credible, citable history.

## 7. Pilot scope (v1)

A deliberately **diverse 5-country pilot** to prove the method end-to-end before scaling:

| Country | Why it's in the pilot |
|---------|----------------------|
| **Denmark** | Healthy benchmark — what a high score looks like. |
| **United States** | Advanced but highly polarized; rich, contested signal. |
| **Poland** | Recently *recovering* after backsliding — tests upward trajectory. |
| **Hungary** | Sustained *backsliding* within the EU — tests downward trajectory. |
| **India** | Large, consequential, contested — tests scale and nuance. |

This set spans the full health range and both directions of movement. Adjustable.

## 8. What we are *not* building (v1)

- Not a breaking-news feed or social platform.
- Not a replacement for the academic indices — we cite and build on them.
- Not a fully automated "AI judges democracy" black box — scores are evidence-linked and
  reconciled against professional baselines, with the methodology fully transparent.

## 9. Open questions to resolve next

- Final dimension **weights** and whether they vary by country context.
- How aggressively the live news score may **diverge** from the annual index baseline.
- Editorial/human-in-the-loop review before a score change is published.
- Source/article selection policy per country (quality, language, bias balancing).
