# Socratic Teacher

> **Sharing with friends or family?** Send them the friendly 1-page guide with a 1-click **Copy Install Prompt** button: **[omicsnut.github.io/socratic-teacher](https://omicsnut.github.io/socratic-teacher/)**

A reusable, self-improving **learning workspace & Hybrid Socratic Tutor** plugin
for mastering any subject deeply — whether you're an engineer studying
distributed systems or algorithmic trading, a student preparing for exams, or a
friend learning cooking, music theory, or personal finance.

Built on top of Jane Street's MIT-licensed
[`socratic-tutor`](https://github.com/janestreet/agent_skills) skill and
extended with everything needed for **multi-month retention and continuity**:

- **Strict Socratic Core (100% of upstream Jane Street rigor):** Confirm-intent
  guard, pure 3–5 question diagnostic, visual Unicode ASCII `0–5` mastery bars,
  strictly **one atomic question per turn**, zero flattery, explicit devil's
  advocate on *right* answers, **2+ independent cold checks** before earning
  `4/5`, and a final mixed assessment with a real pass/fail gate.
- **Generalized Fact-Exception Rule:** Never play 20 questions to guess
  arbitrary laws, syntax, dates, drug names, or conventions — states the exact
  fact cleanly in 2–3 plain sentences, then immediately tests reasoning on top
  of it.
- **Persistent Mutated Leitner-5 Spaced Repetition (`_meta/review-deck.md`):**
  Captures your real `[Snag]` mistakes as atomic mechanism cards, caps warm-ups
  at 2–3 due cards per session, syncs review failures back to `_meta/mastery.md`,
  detects stubborn "leech" cards, and **always mutates** numbers, polarity,
  constraints, or scenarios (6 universal transfer operators — works far beyond
  math).
- **Goldilocks, Per-Topic Progressive Profiling:** Adaptive **3–5 crisp,
  single-purpose questions** (smart-skipping anything you already shared),
  split cleanly into portable *Learner Defaults* vs. per-topic *Topic Context &
  Scoped Constraints* (because your profile when learning trading is completely
  different from your profile when learning music theory).
- **Self-Improving Over Time:** Evidence-backed calibration (`2-Signal Rule` +
  `Consent-by-Visibility`) records which analogies click and which error classes
  recur; `_meta/lessons.md` tunes tutor behavior immediately on friction;
  module-boundary 15-second micro-retros keep the process sharp without survey
  fatigue.
- **Safe Silent Backups & Zero Pollution:** Ships **2 skills and 0 global
  rules**. Wire it *only* into your learning folders via `.agents/skills.json`
  (literally 0 tokens in unrelated coding repos). Even in `simple` mode, if
  real `git` is installed in a dedicated topic folder, it quietly keeps undo
  backup snapshots with zero git jargon or macOS Xcode popups.

---

## Quickstart (Full Persistent System)

### Option 1: Easiest Way for Friends & Family *(Zero Terminal Commands!)*

1. Download an agentic desktop AI app that supports `SKILL.md` workspaces —
   such as **Google Antigravity**, **Claude Desktop / Claude Code**, **OpenAI
   Codex**, or **Grok Build** — and open a fresh empty folder for the topic you
   want to learn (e.g., `learn-music-theory`).
2. Paste this **one sentence** into the chat:

> *"Fetch the exact files from `https://github.com/omicsnut/socratic-teacher` (use `git clone` if git is installed, or download and extract `https://github.com/omicsnut/socratic-teacher/archive/refs/heads/main.zip` if git is not installed — do NOT rely on web search summaries), link its `skills/` directory into this folder (e.g., via `.agents/skills.json`), and run `setup-socratic-teacher` to set up my learning workspace."*

The agent handles downloading and wiring the skills behind the scenes, keeps
non-technical workspaces free of git/file jargon (`simple` mode), and jumps
straight into your tailored onboarding.

### Option 2: Power-User Zero-Global Shortcut *(Antigravity)*

Clone this repo once anywhere on your machine (never installed globally so
unrelated coding projects load **0 extra tokens**), then link any brand-new
learning folder in one command:

```bash
git clone https://github.com/omicsnut/socratic-teacher.git ~/workspace/socratic-teacher
~/workspace/socratic-teacher/portable/init-workspace.sh ~/workspace/learn-my-topic
```

Open `~/workspace/learn-my-topic` in Antigravity and say:
> *"Set up a new learning workspace for me"*

*(Pass `--claude` to also add a 1-line `CLAUDE.md` pointer for Claude Code.)*

### Option 3: Native Global Plugin / Global Skills Install

- **Antigravity Plugin** *(loads ~100 tokens of progressive-disclosure
  descriptions, 0 global rules, toggleable live in Customizations)*:
  ```bash
  ln -s ~/workspace/socratic-teacher ~/.gemini/config/plugins/socratic-teacher
  ```
- **Claude Code / OpenAI Codex CLI / Grok Build:**
  ```bash
  ln -s ~/workspace/socratic-teacher/skills/setup-socratic-teacher ~/.claude/skills/setup-socratic-teacher
  ln -s ~/workspace/socratic-teacher/skills/socratic-teacher ~/.claude/skills/socratic-teacher
  ```

---

## What's Inside

```text
socratic-teacher/
├── plugin.json                              # Native Antigravity plugin manifest (0 global rules)
├── LICENSE.md                               # MIT (preserving Jane Street attribution)
├── docs/
│   └── index.html                           # GitHub Pages 1-click install guide for friends & family
├── skills/
│   ├── setup-socratic-teacher/              # Adaptive intake + archetype inference + scaffolder
│   │   ├── SKILL.md
│   │   ├── references/                      # Archetypes & domain mechanical/Fact-Exception adapters
│   │   └── resources/                       # Lean workspace templates (AGENTS.md, _meta/*, topics)
│   └── socratic-teacher/                    # Daily Hybrid Socratic Tutor + Leitner-5 review engine
│       ├── SKILL.md
│       └── references/                      # 6 universal non-math Transfer Mutation Operators
└── portable/
    └── init-workspace.sh                    # 1-command zero-global workspace linker
```

---

## Useful Commands During Any Session

| Command | What It Does |
| :--- | :--- |
| `"Set up a new learning workspace for me"` | Runs the adaptive intake and scaffolds a tailored workspace |
| `"Teach me <topic> in Socratic mode"` | Starts pure diagnostic → ASCII skill map → strict Socratic loop |
| `"Run my due cards"` / `"Quiz me"` | Runs mutated spaced-repetition review cards from `_meta/review-deck.md` |
| `"Show progress"` | Renders the Unicode ASCII skill map & due review count |
| `"Harder"` / `"Easier"` | Adjusts question depth immediately |
| `"Just tell me"` | Direct plain-English answer for the current question only |
| `"Back to brainstorm"` | Exits Socratic mode cleanly for open exploration & design debate |
| `"Save state"` / `"Checkpoint"` | Distills concept sheets, mastery, deck, and handover card |

---

## Credits & License

MIT License — see [`LICENSE.md`](./LICENSE.md).
The core Socratic protocol is adapted from Jane Street's open-source
[`janestreet/agent_skills`](https://github.com/janestreet/agent_skills)
(`socratic-tutor`), extended with persistent workspaces, per-topic progressive
profiling, the Fact-Exception Rule, mutated Leitner-5 spaced repetition, and
self-improving learner/tutor calibration loops.
