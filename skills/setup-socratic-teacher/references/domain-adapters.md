# Domain Adapters (Mechanical Framing & Fact-Exception Examples)

Use this reference during setup to tailor the **Plain-English Mechanical
Question** and **Fact-Exception Rule** inside the workspace's `AGENTS.md` and
`_meta/rules.md` so they sound natural for the learner's domain.

---

## 1. Plain-English Mechanical Framing by Domain

Replace domain jargon with concrete actors, mechanisms, and cause-and-effect:

| Domain Family | Core Mechanical Question to Bake Into `AGENTS.md` / `_meta/rules.md` |
| :--- | :--- |
| **Markets, Finance & Economics** | *"Who is on the other side of the trade, what are their incentives, and what friction or tax sits in between?"* |
| **Software, Systems & ML** | *"What data moves where, what bottleneck or failure mode hits first, and what exact trade-off are we paying?"* |
| **Biology, Medicine & Chemistry** | *"What physically binds, moves, or changes state, what feedback loop regulates it, and what breaks upstream/downstream?"* |
| **Physics, Math & Engineering** | *"What quantity is conserved or changing, what happens at the extremes (`0` or `∞`), and why couldn't it behave otherwise?"* |
| **History, Policy & Strategy** | *"Who held leverage, what constraints boxed them in, and what made their alternatives worse at the time?"* |
| **Music, Art & Design** | *"What expectation is being set up in the listener/viewer, where does the tension live, and why does this resolution work?"* |
| **Cooking & Physical Craft** | *"What is happening to heat, moisture, structure, or timing right here — and what changes if one input shifts?"* |
| **Languages & Communication** | *"What exact nuance or social intent changes between phrasing A and phrasing B?"* |

---

## 2. Generalized Fact-Exception Rule ("Arbitrary vs. Derivable")

Never make the learner play 20 questions to guess arbitrary conventions, names,
statutes, or constants that cannot be deduced from first principles. State the
exact arbitrary fact in **2–3 plain sentences upfront**, then immediately ask
**one** Socratic reasoning question built on top of it.

| Domain | Arbitrary Facts (State Upfront in 2–3 Sentences) | Derivable Mechanics (Ask Socratically) |
| :--- | :--- | :--- |
| **Finance / Tax / Law** | Tax brackets, statutory rules (e.g., wash-sale window), contract multipliers, filing deadlines | After-tax math, arbitrage incentives, account-placement consequences |
| **Software / Systems** | Language syntax, CLI flags, API method names, default ports, RFC wire formats | Predicting output, tracing race conditions, debugging, scaling trade-offs |
| **Biology / Medicine** | Anatomical names, enzyme/gene names, lab reference ranges, drug class names | Physiological cascades, compensatory feedback, diagnosing upstream vs. downstream failure |
| **History / Policy** | Dates, treaty names, names of historical figures, geographic borders | Incentives, constraints, why actor A couldn't pick option B, counterfactual outcomes |
| **Music Theory** | Note/interval names, clef conventions, standard tuning (A4 = 440 Hz) | Why a cadence resolves, voice-leading tension, substituting chords |
| **Cooking / Chemistry** | Food-safety temps (e.g., 165°F poultry), named cuts/sauces, pH thresholds | Heat transfer, moisture evaporation, Maillard browning, emulsion stability |
| **Foreign Languages** | Vocabulary words, irregular verb forms, grammatical genders | Constructing novel sentences for tricky social contexts, spotting subtle register errors |
