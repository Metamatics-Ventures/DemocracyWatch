# DemocracyWatch — Business Requirements Document (BRD)

**Document status:** Draft v0.1
**Date:** 2026-06-09
**Owner:** Jakub Bareš
**Related docs:** `concept.md`, `features.md`, (forthcoming) `rubric.md`

---

## 1. Executive summary

DemocracyWatch is a web product that continuously measures the health of the world's
democracies across 30 essential dimensions, tracks the living storylines (threats and
reforms) inside each country, explains where each country stands and why, and turns the
best practices working anywhere into tailored action plans. It combines the credibility
of established academic indices (V-Dem, Freedom House, EIU) with a live news-monitoring
edge and a prescriptive layer those indices lack.

The v1 release is a working full web product covering a diverse **5-country pilot**
(Denmark, United States, Poland, Hungary, India), proving all five product pillars before
scaling to ~30 and then ~90 countries.

## 2. Problem statement

- Democratic backsliding is a defining global trend, yet awareness is fragmented and
  lagging.
- Authoritative indices update **annually**, read as **academic data**, and **don't
  prescribe** what to do.
- Citizens and decision-makers have **no single, deep, current, actionable** view of a
  given country's democratic health and trajectory.

## 3. Goals & objectives

| # | Objective | Success indicator |
|---|-----------|-------------------|
| G1 | Provide a credible, transparent democracy-health score per country | Scores reconcile within tolerance of V-Dem/FH/EIU; methodology public |
| G2 | Surface movement earlier than annual indices | Live threads precede annual index changes |
| G3 | Make the picture deep and explanatory, not just numeric | Every score is evidence-linked; full per-country reports |
| G4 | Be prescriptive | Each country has a matched, contextual action plan |
| G5 | Build a reusable best-practice knowledge base | Catalog of transferable practices spanning all dimensions |

## 4. Scope

### In scope (v1)
- 30-dimension scoring engine grounded in established frameworks.
- News ingestion + signal extraction + thread lifecycle tracking.
- Historical backfill from professional indices.
- Web product: world map, country pages for all five pillars, methodology + citations.
- 5-country pilot.

### Out of scope (v1)
- Global coverage (phased to v2/v3).
- Breaking-news feed / social features.
- Public API, multi-language UI, alerts (v3).
- Fully autonomous publishing without methodology transparency.

## 5. Stakeholders & users

| Stakeholder | Interest |
|-------------|----------|
| **Citizens** | Understand their own / another country's democratic health. |
| **Journalists** | Sourced, current analysis and trends. |
| **Researchers / think tanks** | Data, trajectory, methodology. |
| **Policymakers / NGOs** | Diagnosis + action plans + best practices. |
| **Funders / mission backers** | Impact on democratic resilience globally. |

## 6. Functional requirements

> Detailed in `features.md`. Summary of v1 must-haves:

- **FR-1** Score each country across all 30 dimensions (0–100), rolled up to categories and
  an overall Health Score.
- **FR-2** Ingest tens of articles/week per country and extract structured signals.
- **FR-3** Group signals into threads with a lifecycle and decaying monitoring cadence.
- **FR-4** Import and display decades of index history per dimension/category.
- **FR-5** Reconcile live scores against index baselines and flag divergence.
- **FR-6** Render per-country pages for Now, Trajectory, Deep dive, Action plan.
- **FR-7** Maintain a best-practice library and generate matched action plans.
- **FR-8** Link every score and claim to its underlying sources (full traceability).
- **FR-9** Refresh scores weekly; check threads on cadence.
- **FR-10** Provide a transparent methodology page and a world-map entry point.

## 7. Non-functional requirements

| Category | Requirement |
|----------|-------------|
| **Credibility** | Methodology fully transparent; scores traceable to evidence; reconciled with indices. |
| **Accuracy** | Signal extraction reviewed; low false-attribution rate; confidence surfaced. |
| **Neutrality** | Source selection balanced; political bias actively mitigated and documented. |
| **Freshness** | Country scores no more than 1 week stale; active threads checked weekly. |
| **Performance** | Country page loads < 2s; charts render decades smoothly. |
| **Scalability** | Engine scales from 5 → 30 → ~90 countries without redesign. |
| **Auditability** | Every score change and thread transition is logged and reproducible. |
| **Cost** | News + LLM pipeline cost tracked per country; predictable monthly run-rate. |

## 8. Data sources

- **Rubric & history:** V-Dem, Freedom House (Freedom in the World), EIU Democracy Index,
  Polity5, Bertelsmann Transformation Index.
- **Dimension-specific:** Reporters Without Borders (press freedom), Transparency
  International (CPI), V-Dem media/disinformation data.
- **Live signal:** curated quality news sources per country (multi-language).
- Licensing/attribution terms of each source to be confirmed before launch.

## 9. Methodology & integrity (key risks)

| Risk | Mitigation |
|------|------------|
| **Bias in source selection** | Documented, balanced source policy; periodic audit. |
| **LLM mis-attribution of signals** | Confidence scoring; human review (v2); evidence links. |
| **Score divergence from indices undermines trust** | Reconciliation + visible overlay; explain divergence. |
| **Perceived political agenda** | Transparent methodology; neutral framing; advisory board. |
| **Source licensing / copyright** | Summarize + link, don't republish; confirm terms. |
| **Pipeline cost overrun at scale** | Per-country cost tracking; cadence decay; tiered coverage. |

## 10. Assumptions

- Established indices are available for backfill under acceptable terms.
- Sufficient quality news exists per pilot country (true for all five).
- LLM-based signal extraction is accurate enough with confidence + review.
- The 5-country method generalizes to ~30 and ~90.

## 11. Milestones (indicative)

| Milestone | Deliverable |
|-----------|-------------|
| **M0** | `concept.md`, `features.md`, `brd.md` (this set) |
| **M1** | `rubric.md` — 30 dimensions fully specified with weights + anchored descriptors |
| **M2** | Data model + pipeline architecture spec |
| **M3** | Index backfill + trajectory for the 5 pilot countries |
| **M4** | Live signal pipeline + thread tracker for the 5 pilot countries |
| **M5** | Web product v1 (all five pillars) for the pilot — launch |
| **M6** | Scale to ~30 countries (v2 features) |

## 12. Success metrics (post-launch)

- Coverage: 5 countries fully scored and reported (v1).
- Freshness: 100% of pilot countries re-scored weekly.
- Traceability: 100% of published scores evidence-linked.
- Credibility: pilot scores within agreed tolerance of index baselines.
- Engagement: depth of use on country deep-dive and action-plan pages.
