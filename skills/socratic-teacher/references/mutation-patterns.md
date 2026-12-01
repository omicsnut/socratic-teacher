# Transfer Mutation Playbook (Spaced Repetition Beyond Math)

Every card in `_meta/review-deck.md` tests an **invariant mechanism or decision
rule**, never a memorized string. On every review, mutate the surface prompt
along its `Mutation Axis` using one of these **6 universal transfer operators**.

---

## The 6 Universal Transfer Mutation Operators

### 1. Quantitative / Direction Flip
*Best for:* Finance, physics, math, CS complexity, chemistry, baking/cooking ratios.
- **How to mutate:** Swap numbers, invert the direction (`Gross → Net` becomes
  `Net → Gross`; `cause → output` becomes `target output → required input`), or
  push a parameter to an extreme (`0`, `1`, or `∞`).
- **Example:** Instead of computing after-tax return from +35% gross, give a
  +12% after-tax target under a different tax bracket and ask for required gross.

### 2. Causal / Polarity Flip
*Best for:* Biology, medicine, distributed systems, economics, mechanics, cooking.
- **How to mutate:** Flip a sign, polarity, or causal direction — switch from
  **forward prediction** (*"cause X → what happens?"*) to **backward diagnosis**
  (*"observed symptom Y → isolate root cause and rule out distractors"*), or
  break a different link in the chain.
- **Example (Biology):** Instead of *"what happens if enzyme X is inhibited?"*,
  ask *"metabolite A accumulates while C drops — which step failed and how would
  you distinguish two candidate failures?"*

### 3. Constraint / Boundary Shock
*Best for:* System architecture, product/UX design, strategy, music, cooking, law.
- **How to mutate:** Keep the core problem identical, but shock **one
  constraint** by 10× or flip it (read-heavy → write-heavy, low latency → 500ms
  cross-region RTT, major key → minor key, novice reader → hostile executive,
  cast-iron pan → thin aluminum).
- **Example (Architecture):** *"Your caching design worked at 100:1 reads-to-writes;
  product just pivoted to 10:1 writes-to-reads with strict freshness. What breaks
  first?"*

### 4. Isomorphic Context Transfer
*Best for:* Any conceptual, analytical, or procedural domain.
- **How to mutate:** Keep the exact invariant mechanism, transplant the entire
  surface setting so pattern-matching on old keywords fails.
- **Example (Writing):** Fix a buried-lede structural defect inside a technical
  RFC instead of an executive email.
- **Example (Stats):** Spot multiple-testing / p-hacking inside an A/B pricing
  experiment instead of a trading backtest.

### 5. Adversarial Bug-Hunt (Embed the Learner's `[Snag]`)
*Best for:* High-leverage remediation of recurring personal `[Snag]` mistakes.
- **How to mutate:** Present a short, plausible-sounding broken calculation,
  code snippet, historical argument, or clinical explanation that **quietly
  commits the learner's exact past mistake**, and ask them to find and fix the
  flaw.
- **Example:** *"A colleague argues this short-term ETF strategy belongs in a
  taxable account so we can harvest losses, while CME futures belong in a Roth
  IRA. Spot the two mechanical flaws in their reasoning."*

### 6. Role / Incentive Shift
*Best for:* History, markets, negotiations, policy, security, management, writing.
- **How to mutate:** Re-reason the exact same mechanism from the counterparty,
  adversary, regulator, or skeptical reader's seat.
- **Example (History/Strategy):** Instead of why State A signed the treaty, ask
  why State B's leadership *couldn't* accept terms X even though it looks
  rational in hindsight.

---

## Card Quality & Hygiene Rules

1. **Atomic Rule:** Strictly **1 core mechanism per card**. If you catch yourself
   writing `"(a) ... and (b) ..."` in a card prompt, split it into two cards so
   Leitner grading stays clean and unambiguous.
2. **The Mutation Filter:** If a piece of information has **no meaningful
   Mutation Axis** (pure rote dates, isolated vocabulary words, syntax trivia),
   **do not put it in `_meta/review-deck.md`**. Keep the deck strictly for
   mechanisms, decisions, calculations, and transfer rules (use Anki or a
   cheatsheet for pure rote memorization).
3. **Leech Rule (`Box-1 Misses >= 3`):** Failing the same card 3 times in Box 1
   means either (a) the underlying mental model has an unexposed contradiction,
   or (b) the card is secretly testing 2–3 mechanisms at once. Pause mechanical
   drilling, re-teach from a fresh analogy, or split the card.
