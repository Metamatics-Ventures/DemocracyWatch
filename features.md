# DemocracyWatch — Features

Feature breakdown for the **full web product**, organized by the five pillars plus the
underlying engine. Each feature is tagged with a target release: **v1** (pilot, 5
countries), **v2** (scale to ~30), **v3** (global ~90 + advanced).

---

## 0. Platform & engine (foundation)

| ID | Feature | Description | Rel |
|----|---------|-------------|-----|
| EN-1 | **30-dimension rubric engine** | Scores each dimension 0–100 with anchored descriptors; rolls up to category + overall Health Score. | v1 |
| EN-2 | **News ingestion pipeline** | Pulls tens of articles/week per country from curated sources; dedups; language handling. | v1 |
| EN-3 | **Signal extraction** | LLM extracts atomic signals (country, dimension, polarity, magnitude, source, confidence) from each article. | v1 |
| EN-4 | **Thread tracker** | Groups signals into threads; manages lifecycle + decaying monitoring cadence. | v1 |
| EN-5 | **Index backfill importer** | Imports V-Dem / Freedom House / EIU history to seed trajectory time series. | v1 |
| EN-6 | **Score reconciliation** | Blends live signal edge with index baseline; flags divergence. | v1 |
| EN-7 | **Human-in-the-loop review** | Editorial queue to approve score changes / thread state transitions before publish. | v2 |
| EN-8 | **Scheduled refresh** | Weekly per-country re-score; cadence-driven thread checks. | v1 |

## 1. Pillar — Now (current state)

| ID | Feature | Description | Rel |
|----|---------|-------------|-----|
| NOW-1 | **Country score card** | Overall Health Score + 7 category scores + trend arrow. | v1 |
| NOW-2 | **Dimension radar/breakdown** | All 30 dimensions visualized with current score and recent change. | v1 |
| NOW-3 | **Active threats panel** | Live threat threads ranked by severity + how long active. | v1 |
| NOW-4 | **Positive developments panel** | Live reform/improvement threads. | v1 |
| NOW-5 | **"What changed this week" digest** | Per-country summary of new signals and score moves. | v2 |
| NOW-6 | **Evidence drill-down** | Every score links to the signals and source articles behind it. | v1 |

## 2. Pillar — Trajectory (long-term)

| ID | Feature | Description | Rel |
|----|---------|-------------|-----|
| TRJ-1 | **Historical score chart** | Decades-long line per dimension / category / overall. | v1 |
| TRJ-2 | **Index overlay** | Show our score vs V-Dem / Freedom House / EIU for trust. | v1 |
| TRJ-3 | **Event annotations** | Mark major historical inflection points on the timeline. | v2 |
| TRJ-4 | **Country comparison** | Overlay multiple countries' trajectories. | v2 |
| TRJ-5 | **Regional/global trends** | Aggregate trajectory across regions or all democracies. | v3 |

## 3. Pillar — Deep dive (detailed report)

| ID | Feature | Description | Rel |
|----|---------|-------------|-----|
| DEEP-1 | **Full country report** | Exhaustive, dimension-by-dimension written analysis. | v1 |
| DEEP-2 | **Thread history view** | Full timeline of every thread, including dead ones. | v1 |
| DEEP-3 | **Dimension deep page** | One dimension, deeply: score, history, threads, sources. | v2 |
| DEEP-4 | **Exportable PDF report** | Download a citable, formatted country report. | v2 |
| DEEP-5 | **Source library** | All articles/sources used for the country, searchable. | v2 |

## 4. Pillar — Action plan

| ID | Feature | Description | Rel |
|----|---------|-------------|-----|
| ACT-1 | **Weakness diagnosis** | Auto-identify the country's lowest / declining dimensions. | v1 |
| ACT-2 | **Matched best practices** | Surface transferable best practices for each weakness. | v1 |
| ACT-3 | **Contextualized recommendations** | Tailor recommendations to the country's specific context. | v2 |
| ACT-4 | **Implementation roadmap** | Sequenced, prioritized plan with feasibility notes. | v2 |
| ACT-5 | **Progress tracking** | Link action items to threads to watch whether they're adopted. | v3 |

## 5. Pillar — Best-practice library

| ID | Feature | Description | Rel |
|----|---------|-------------|-----|
| BP-1 | **Best-practice store** | Catalog of what works: practice, origin country, dimension, evidence. | v1 |
| BP-2 | **Transferability scoring** | How portable a practice is across contexts. | v2 |
| BP-3 | **Cross-country synthesis** | "Principles of healthy democracies" derived from the corpus. | v2 |
| BP-4 | **Search & filter** | Browse practices by dimension, region, or problem. | v2 |

## 6. Cross-cutting & UX

| ID | Feature | Description | Rel |
|----|---------|-------------|-----|
| UX-1 | **World map landing** | Choropleth of Health Scores; click a country to enter. | v1 |
| UX-2 | **Country picker / search** | Jump to any covered country. | v1 |
| UX-3 | **Methodology page** | Transparent explanation of rubric, sources, scoring. | v1 |
| UX-4 | **Citations everywhere** | Every claim/score traceable to a source. | v1 |
| UX-5 | **Alerts / subscriptions** | Follow a country or thread; get notified on change. | v3 |
| UX-6 | **Multi-language UI** | Localized interface for global reach. | v3 |
| UX-7 | **Public API / data export** | Researchers can pull the data. | v3 |

---

## Release summary

- **v1 (pilot, 5 countries):** EN-1..6,8 · NOW-1..4,6 · TRJ-1,2 · DEEP-1,2 · ACT-1,2 ·
  BP-1 · UX-1..4. — A working web product proving all five pillars end-to-end.
- **v2 (scale ~30):** human review, digests, comparisons, deep pages, PDF, contextualized
  action plans, synthesis & transferability.
- **v3 (global ~90 + advanced):** regional trends, progress tracking, alerts, i18n, API.
