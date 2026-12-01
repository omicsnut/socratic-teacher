# Socratic Teacher

A reusable, self-improving **learning workspace & Hybrid Socratic Tutor** plugin
for mastering any subject deeply — whether you're an engineer studying
distributed systems or algorithmic trading, a student preparing for exams, or a
friend learning cooking, music theory, or personal finance.

Built on top of Jane Street's MIT-licensed
[`socratic-tutor`](https://github.com/janestreet/agent_skills) skill and
extended with everything needed for **multi-month retention and continuity**:

- **Strict Socratic Core (100% of upstream Jane Street rigor):** Confirm-intent
  guard, pure 3–5 question diagnostic, visual Unicode ASCII `0–5` mastery bars,
  strictly **one atomic question per turn**, zero flattery, devil's advocate on
  *right* answers, **2+ independent checks** (including cold recall) before
  leveling up, and a final mixed assessment with a real pass/fail gate.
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
- **Goldilocks, Per-Topic Progressive Profiling:** Only **3 upfront questions**
  (~60 seconds), split cleanly into portable *Learner Defaults* vs. per-topic
  *Topic Context & Scoped Constraints* (because your profile when learning
  trading is completely different from your profile when learning music theory).
- **Self-Improving Over Time:** Evidence-backed calibration (`2-Signal Rule` +
  `Consent-by-Visibility`) records which analogies click and which error classes
  recur; `_meta/lessons.md` tunes tutor behavior immediately on friction;
  module-boundary 15-second micro-retros keep the process sharp without survey
  fatigue.
- **Zero Context Pollution in Unrelated Coding Projects:** Ships **2 skills and
  0 global rules**. You can wire it *only* into specific learning folders via
  `.agents/skills.json` (literally 0 tokens elsewhere) or install it as a
  toggleable Antigravity plugin.

---

## What's Inside

```text
socratic-teacher/
├── plugin.json                              # Native Antigravity plugin manifest
├── LICENSE.md                               # MIT (preserving Jane Street attribution)
├── skills/
│   ├── setup-socratic-teacher/              # 3-Q intake + archetype inference + workspace scaffolder
│   │   ├── SKILL.md
│   │   ├── references/                      # Archetypes & domain mechanical/Fact-Exception adapters
│   │   └── resources/                       # Lean workspace templates (AGENTS.md, _meta/*, topics)
│   └── socratic-teacher/                    # Daily Hybrid Socratic Tutor + Leitner-5 review engine
│       ├── SKILL.md
│       └── references/                      # 6 universal non-math Transfer Mutation Operators
└── portable/
    ├── init-workspace.sh                    # 1-command zero-global workspace linker for Antigravity
    └── QUICKSTART-CHATGPT-CLAUDE.md         # Copy-paste system prompt for ChatGPT / Claude.ai web
```

---

## Quickstart

### Option 1: Antigravity — Zero Global Footprint *(Recommended if you also have coding repos)*

Keep this repo anywhere on your machine (never installed globally) and link
only your learning workspaces to it so unrelated coding projects load **0 extra
tokens** while your learning repos always stay live-updated:

```bash
./portable/init-workspace.sh ~/workspace/learn-my-topic
```

Then open `~/workspace/learn-my-topic` in Antigravity and say:
> *"Set up a new learning workspace for me"*

*(Alternatively, manually create `.agents/skills.json` in any learning folder
pointing to `<path-to-socratic-teacher>/skills`.)*

### Option 2: Antigravity — Native Plugin Install *(Available in any empty folder)*

Symlink or clone this repo into `~/.gemini/config/plugins/socratic-teacher/`:

```bash
ln -s /path/to/socratic-teacher ~/.gemini/config/plugins/socratic-teacher
```

Because this plugin contains **no global `rules/`**, progressive disclosure
loads only the 2 short skill descriptions (~100 tokens) unless explicitly
triggered — and you can toggle it off/on live anytime in Antigravity's
Customizations UI.

### Option 3: Claude Code, OpenAI Codex CLI, or Cursor

Both skills follow the open `SKILL.md` standard. Symlink `skills/*` into your
agent's skills folder (e.g., `~/.claude/skills/` or `<project>/.agents/skills/`):

```bash
ln -s /path/to/socratic-teacher/skills/setup-socratic-teacher ~/.claude/skills/setup-socratic-teacher
ln -s /path/to/socratic-teacher/skills/socratic-teacher ~/.claude/skills/socratic-teacher
```

For Claude Code workspaces, add a 1-line `CLAUDE.md` (or pass `--claude` to
`portable/init-workspace.sh`) so Claude Code reads the workspace's `AGENTS.md`.

### Option 4: Friends & Family on Web ChatGPT / Claude.ai *(Zero Setup)*

Open [`portable/QUICKSTART-CHATGPT-CLAUDE.md`](./portable/QUICKSTART-CHATGPT-CLAUDE.md),
copy the prompt block into a **ChatGPT Project** or **Claude Project**, and
start chatting. Use `"save state"` at the end of a session and `"resume from:"`
next time.

---

## Useful Commands During Any Session

| Command | What It Does |
| :--- | :--- |
| `"Set up a new learning workspace for me"` | Runs the 3-question Seed Intake and scaffolds a tailored workspace |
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
