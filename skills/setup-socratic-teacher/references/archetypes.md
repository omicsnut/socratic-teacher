# Workspace Archetypes & Lifecycle Rules

Infer **one** of these three archetypes from Q1 (*"What do you want to learn,
and what does 'success' look like?"*). Do not ask the user to pick from an
abstract taxonomy unless their goal genuinely spans two equally.

---

## 1. Deep Understanding (Curiosity & First Principles)

- **Examples:** History, evolutionary biology, music theory, physics, pure math,
  macroeconomics, philosophy, neuroscience.
- **Extra folders on Day 1:** None (`topics/` only; lazy-create `tangents/`).
- **Roadmap shape:** Thematic conceptual arc:
  1. **Landscape Map** (plain-English overview of the whole territory)
  2. **Core Foundations** (3–5 foundational modules discovered from the map)
  3. **Deep Dynamics & Synthesis** (connecting mechanisms across modules)
- **Capstone style:** Plain-English teach-back + adversarial misconception
  audit.
- **Leitner-5 schedule:** Standard (`1d → 3d → 7d → 21d → 60d`).

---

## 2. Learn-Then-Build / Craft (Applied Mastery)

- **Examples:** Algorithmic trading, distributed systems, cooking, creative
  writing, ML engineering, woodworking, photography, investing.
- **Extra folders on Day 1:**
  - `design/` (for engineering, trading, architecture, research systems) **or**
    `practice/` (for cooking, music performance, writing, physical craft)
  - `_meta/decisions.md` (Settled Principles & Idea Graveyard — keeps rejected
    directions + *why* so you never rediscover dead ends)
- **Roadmap shape (3-Act Anti-Premature-Build Arc):**
  - **Act I — Foundations:** Fill the core conceptual & mechanical gaps first
    (prevents building before understanding real-world constraints).
  - **Act II — Concrete Design / Practice & Stress-Testing:** Spec a simple
    baseline artifact, recipe, or design in `design/` or `practice/` and
    stress-test it against real constraints before scaling.
  - **Act III — Execution & Iteration:** Build, execute, measure reality vs.
    expectations, and refine.
- **Constraint Scoping Rule:** Keep personal operational/deployment constraints
  (e.g., visa limits, budget caps, hardware limits, kitchen gear) explicitly
  tagged `[Applies to: Design/Application]` so Act I foundations stay clean and
  universal.
- **Capstone style:** Critique or design a concrete real-world artifact under
  adversarial constraints.
- **Leitner-5 schedule:** Standard (`1d → 3d → 7d → 21d → 60d`).

---

## 3. Exam / Interview / Certification Prep (Time-Boxed)

- **Examples:** System design interviews, LeetCode/DSA, AWS/GCP certs, CFA,
  MCAT/USMLE, Bar exam, university finals.
- **Extra folders on Day 1:** `mocks/` (timed practice attempts & mistake
  post-mortems).
- **Roadmap shape (Backwards Plan From Target Date):**
  - Anchor on `Target Date` in `_meta/roadmap.md`.
  - Weight modules by **blueprint frequency × current weakness** (triage
    highest-ROI gaps first, never study sequentially from Chapter 1 if time is
    tight).
  - Reserve the final 15–20% of calendar time for mixed timed mocks and weak-spot
    drills.
- **Capstone style:** Timed mixed exam/mock covering all high-weight domains,
  followed by a root-cause post-mortem in `mocks/`.
- **Compressed Leitner-5 Schedule** (auto-adjust in `_meta/review-deck.md` when
  `days_remaining < 45`):
  - **30–45 days out:** `1d → 2d → 5d → 10d → 20d`
  - **14–29 days out:** `1d → 2d → 4d → 7d → 12d`
  - **< 14 days out:** `same-day/next-day → 1d → 2d → 4d → 6d`

---

## Day-1 Core vs. Lazy-Created Files

Keep Day 1 clean so the workspace never feels like a bloated personal wiki:

| File / Folder | Created When | Purpose |
| :--- | :--- | :--- |
| `AGENTS.md` | Day 1 | Auto-loaded startup hook & core non-negotiables |
| `_meta/rules.md` | Day 1 | Working agreement, modes, certainty tags, tangent & checkpoint rules |
| `_meta/profile.md` | Day 1 | Section A (Learner Defaults) + Section B (Topic Context) + Observed Calibration |
| `_meta/roadmap.md` | Day 1 | Archetype-shaped roadmap (refined after Landscape Map / diagnostic) |
| `_meta/mastery.md` | Day 1 | Granular subskill tracker (`0–5` scale) |
| `_meta/review-deck.md` | Day 1 | Leitner-5 atomic mechanism & `[Snag]` spaced-repetition deck |
| `_meta/state.md` | Day 1 | Short handover card (hard cap ~80–100 lines) |
| `topics/` | Day 1 | Living concept sheets (rewrite-over-append) |
| `design/` or `practice/` | Day 1 (Archetype 2 only) | Concrete specs, architectures, or practice logs |
| `_meta/decisions.md` | Day 1 (Archetype 2) or Lazy | Settled principles & Idea Graveyard |
| `mocks/` | Day 1 (Archetype 3 only) | Timed mock exams & post-mortems |
| `_meta/glossary.md` | Lazy (1st unavoidable term) | Plain-English translation table |
| `_meta/lessons.md` | Lazy (1st friction/tuning note) | Self-improving tutor & process adjustments (capped ~10 active bullets) |
| `_meta/changelog.md` | Lazy (1st major thinking shift) | Reverse-chronological log of major belief shifts & pivots only |
| `tangents/` | Lazy (1st deep detour) | Self-contained deep explorations |
