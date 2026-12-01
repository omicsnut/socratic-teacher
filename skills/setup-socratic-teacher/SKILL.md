---
name: setup-socratic-teacher
description: >-
  Use this skill when the user explicitly asks to set up, initialize, or
  scaffold a new learning workspace, study project, or project-local rules,
  guidelines, and handover/memory files for a multi-session learning brainstorm
  or deep dive (e.g., "set up a learning workspace for X", "initialize
  socratic-teacher here", "help me start learning Y properly", "set up rules
  and handover files before we brainstorm X"). Do not activate for normal coding
  projects, one-off questions, or active tutoring inside an already-initialized
  workspace.
---

# Setup Socratic Teacher (Learning Workspace Scaffolder)

Initialize a clean, persistent, self-improving learning workspace tailored to a
specific `(learner × topic)` pair — fast enough that a beginner isn't exhausted
by forms, and structured enough to stay sharp across weeks, fresh chats, and
context compactions.

## Core Principles

1. **Per-topic profiling:** Even for the same learner, background bridges,
   goals, and real-world constraints change completely from topic to topic.
   Never reuse another topic's constraints — only offer to copy general
   **Learner Defaults** (Section A of `_meta/profile.md`).
2. **Goldilocks adaptive intake (3–5 single-purpose questions, smart-skip):**
   Never interrogate a new user with a 12-question tax form, and never cram
   unrelated questions into compound bullets. Ask only the **3–5 atomic
   dimensions** the user has *not* already answered in their opening message —
   and always honor a *"just use defaults and start"* fast path.
3. **Lean Day-1 core:** Never dump 12 empty files into a fresh folder. Create
   only the 6 core files + `topics/` (plus archetype-specific folders when
   earned) and lazy-create the rest when first needed.
4. **Adapt to the human (`simple` vs. `technical`):** Non-technical learners
   should never see `git`, `AGENTS.md`, or Leitner jargon in chat. Keep
   plumbing invisible in `simple` mode.
5. **No premature syllabus:** For broad fields, map the landscape in plain
   English *before* locking a rigid curriculum so gaps are self-discovered.

---

## Step 1: Check Target Workspace (Idempotency)

Inspect the current working directory (or the target directory the user named):

- If `_meta/state.md` already exists, **do not overwrite anything**. Ask
  whether the user wants to: (a) recalibrate `_meta/profile.md`, (b) add a new
  module to `_meta/roadmap.md`, or (c) initialize a brand-new folder elsewhere.
- Check silently whether `.git` already exists in the target directory (useful
  for inferring `interface_mode` later).

---

## Step 2: Adaptive Seed Intake (3–5 Single-Purpose Questions)

Before asking:
- **Smart-skip rule:** Read the user's opening message carefully and **skip any
  dimension they already answered** (for example, if they already named the
  topic, goal, and pushback style, only ask the remaining 2–3 missing items).
- **Atomic rule:** Keep each question focused on **one clear dimension** — do
  not stack unrelated sub-questions inside one bullet.
- **Pre-intake plumbing guard:** Do **not** preview `_meta/` filenames,
  `AGENTS.md`, or ask about `git` before Step 3 unless the user's opening
  prompt already signaled a `technical` workflow (e.g., mentioned git,
  compaction cycles, harnesses, or code repos).
- **Low-friction formatting:** If your harness offers a structured dialog tool
  (like `ask_question`) with `(Recommended)` defaults + free text, feel free to
  use it for quick scope/preference items; otherwise ask as short numbered text.
  Let the user know they can reply *"use defaults"* to skip straight in.

Select only the missing items from these **5 core dimensions**:

1. **Topic & Goal:** *"What do you want to learn, and what does 'success' look
   like (deep understanding, building a real project/craft, or passing an
   exam/interview by a target date)?"*
2. **Starting Baseline:** *"Where are you starting from on this topic (complete
   beginner, dabbled a bit, or solid basics with specific gaps)?"*
3. **Mental Bridges:** *"What's a field, job, or hobby you already know well
   that I can use for analogies?"* *(Optional: if you already have another
   learning workspace and want to reuse your general Learner Defaults, point me
   to its `_meta/profile.md`.)*
4. **Top Friction / Curiosity** *(ask unless complete beginner)*: *"What has
   felt most confusing, mysterious, or frustrating about this topic so far?"*
5. **Real-World Constraints & Coaching Tone:** *"Any real-world constraints to
   keep in mind (deadline, time/week, tools, location/rules, budget) — and do
   you prefer gentle coaching or direct, honest pushback?"*

If the user skips any item or says *"use defaults"*, proceed cleanly with:
**plain English first, respectful direct pushback, Hybrid Socratic mode**.

---

## Step 3: Infer Archetype, Mode & Domain Framing

Read [references/archetypes.md](./references/archetypes.md) and
[references/domain-adapters.md](./references/domain-adapters.md) to calibrate:

1. **Workspace Archetype** (inferred from Topic & Goal):
   - **Deep Understanding** (curiosity, theory, history, biology, music, math)
   - **Learn-Then-Build / Craft** (engineering projects, trading, cooking,
     writing, hardware)
   - **Exam / Interview Prep** (dated cert, technical interview, standardized
     test)
2. **Interface Mode (`simple` vs. `technical`):**
   - Use **`technical`** if `.git` exists, the user explicitly wants git/code
     workflows, or the user is an engineer working in a dev workspace.
   - Use **`simple`** otherwise (non-technical learners, general study folders):
     speak strictly in plain human terms (*"saved a backup of your progress"*,
     *"2 review questions ready"*), and never mention `_meta/` filenames,
     `AGENTS.md`, commits, branches, or git jargon in chat.
3. **Constraint Scoping (Learning vs. Design/Application):**
   - For any personal/operational constraint mentioned (e.g., visa rules,
     hardware limits, dietary rules, relocation plans), tag it explicitly in
     `_meta/profile.md` as `[Applies to: Learning]` or
     `[Applies to: Design/Application]` so deployment constraints do not
     clutter foundational concept mastery.
4. **Domain Plain-English Mechanical Question:**
   - Pick the matching mechanical framing from
     [references/domain-adapters.md](./references/domain-adapters.md) to
     customize `AGENTS.md` and `_meta/rules.md` (e.g., *"who is on the other
     side and what are their incentives?"* for markets/strategy, *"what moves,
     binds, or breaks causally?"* for biology/physics/systems).

---

## Step 4: Scaffold the Workspace

Read and render the templates in `./resources/` into the target directory,
replacing all `{{PLACEHOLDERS}}` cleanly (never leave raw `{{...}}` tokens
behind):

### Day-1 Core (Always Created)
- `AGENTS.md` ← [resources/AGENTS.md.tmpl](./resources/AGENTS.md.tmpl)
- `_meta/rules.md` ← [resources/rules.md.tmpl](./resources/rules.md.tmpl)
- `_meta/profile.md` ← [resources/profile.md.tmpl](./resources/profile.md.tmpl)
  - If the user pointed to a prior workspace's `_meta/profile.md`, copy **only
    Section A (Learner Defaults)** — write Section B fresh for this topic (and
    record any Top Friction / Curiosity points surfaced in Step 2!).
- `_meta/roadmap.md` ← [resources/roadmap.md.tmpl](./resources/roadmap.md.tmpl)
- `_meta/mastery.md` ← [resources/mastery.md.tmpl](./resources/mastery.md.tmpl)
- `_meta/review-deck.md` ←
  [resources/review-deck.md.tmpl](./resources/review-deck.md.tmpl)
  - For **Exam / Interview Prep** with a target date `< 45 days` away, compress
    the Leitner-5 intervals to fit the deadline per
    [references/archetypes.md](./references/archetypes.md).
- `_meta/state.md` ← [resources/state.md.tmpl](./resources/state.md.tmpl)
- `topics/.gitkeep`

### Archetype Overlays (Only When Matched)
- **Learn-Then-Build / Craft:** Also create `design/.gitkeep` (or
  `practice/.gitkeep` for non-software craft) and `_meta/decisions.md` ←
  [resources/decisions.md.tmpl](./resources/decisions.md.tmpl).
- **Exam / Interview Prep:** Also create `mocks/.gitkeep`.

### Lazy-Created Later (Do NOT Create Empty on Day 1)
`_meta/glossary.md`, `_meta/lessons.md`, `_meta/changelog.md`, `tangents/` —
`socratic-teacher` creates each from `./resources/` the first time an actual
entry is needed.

### Skill & Tool Wiring (Avoid Stale Local Copies)
- **Antigravity (zero-global linking):** If this plugin is *not* installed
  globally, ensure `.agents/skills.json` exists in the new workspace pointing to
  this plugin repo's `skills/` folder:
  ```json
  {
    "entries": [
      { "path": "<absolute-or-tilde-path-to-socratic-teacher>/skills" }
    ]
  }
  ```
  **Do not** copy `SKILL.md` into `.agents/skills/` inside the new workspace
  unless the user explicitly asks for a standalone offline export (a local copy
  shadows plugin updates).
- **Claude Code compatibility (optional):** If the user mentions Claude Code,
  create a 1-line `CLAUDE.md` containing:
  `Read and follow AGENTS.md for all workspace rules and session startup steps.`

### Guarded Git Backup Snapshots (Both Modes, With 3 Safety Checks)
Because living notes are rewritten in place, git provides a quiet undo safety
net — even in `simple` mode — **only when all 3 safety checks pass**:

1. **Dedicated-folder check:** Never run `git init` directly inside `$HOME`,
   `Desktop`, `Documents`, or `Downloads` — only inside a dedicated topic
   subfolder (or if `.git` already exists inside this exact folder).
2. **Real-git check (avoid macOS Xcode popup):** On macOS, `/usr/bin/git` may
   be an uninstalled stub that triggers a popup dialog. Verify real git is
   installed before calling it (e.g., on macOS check
   `xcode-select -p >/dev/null 2>&1` or a non-`/usr/bin/git` binary via
   `command -v git`, then `git --version`). If real git is unavailable, skip
   git cleanly with zero errors.
3. **Local identity & sandbox GPG fallback:**
   - If `git config user.name` or `git config user.email` is unset, set
     **repo-local** defaults only (`git config --local user.name "Learner"` and
     `git config --local user.email "learner@local"`) — never touch global git
     config.
   - If `git commit` fails in a sandbox due to GPG signing (`gpg failed to
     sign` / `No secret key`), set `git config --local commit.gpgsign false` on
     this local repo only and retry.

When all 3 checks pass, initialize (`git init -b main` if needed) and commit
(`Initialize learning workspace for <topic>`):
- In **`technical` mode:** mention the commit (and any local GPG fallback) in
  1 crisp line.
- In **`simple` mode:** keep git completely invisible — just say *"Saved a
  backup of your progress."*

---

## Step 5: Hand Off Into Momentum

Confirm setup concisely (in `simple` mode, skip file listings; in `technical`
mode, give a 2-line summary of files created and any git/config action taken),
then propose the immediate next move:

- **Broad field (Deep Understanding / Learn-Then-Build):**
  *"Workspace is ready. Want me to sketch a plain-English map of the whole
  landscape first so we can spot your biggest gaps together — or jump straight
  into a quick 3–5 question diagnostic on a specific area?"*
- **Focused topic or Exam / Interview Prep:**
  *"Workspace is ready. Ready to start a quick 3–5 question diagnostic (one
  question at a time, no lecturing) so we can map your real baseline and build
  your plan?"*
