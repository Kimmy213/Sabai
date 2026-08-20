# Sabai — The Village Herbal Healer

A three-minute SwiftUI game set in a traditional Thai herbal apothecary. Patients
describe how they feel; you work out what ails them and brew the remedy.

Built for the Apple WWDC27 Swift Student Challenge.

![Sabai running on iPhone in landscape](docs/screenshot.png)

---

## The idea

Traditional Thai herbal medicine treats **patterns of symptoms**, not labels. So
the patients in Sabai never name their illness. They tell you how they feel, and
it is your job to read the pattern.

> *"My head feels heavy, and hot to the touch."*
> *"Every part of me aches."*

Neither sentence is enough on its own. Together they mean fever.

## How it plays

1. A patient arrives and states **two symptoms**
2. Consult the recipe book to work out which remedy fits **both**
3. Drag the herbs into the clay pot **in the right order**

Three remedies, eight Thai herbs, a 180-second day, and three mistakes before
the shop closes early. A wrong herb — or the right herb at the wrong moment —
costs you one.

## The puzzle is designed, not decorative

Every clue is deliberately shared by **exactly two** remedies, so no single clue
can ever identify one on its own:

| Clue | Fever | Headache | Stomachache |
|---|:---:|:---:|:---:|
| Head heavy and hot | ● | ● | |
| Aching through the whole body | ● | | ● |
| Nausea arriving in waves | | ● | ● |

Each patient states two, and only their intersection resolves to a single
remedy. Verified exhaustively before the interface was written: every clue
matches exactly two remedies, every pair resolves to exactly one, and all three
clue sets are distinct. A patient can never be ambiguous or unsolvable.

Each clue also has three phrasings, so the same condition reads differently from
one patient to the next.

## Technical notes

**The app bundles no artwork.** Beyond its icon there is not a single PNG, JPEG
or SVG in the target. The plank wall, the drying herbs, the counter, the clay pot
and its fire are all drawn at runtime with SwiftUI shapes, paths and canvases —
so nothing loads, nothing fails offline, and everything stays crisp at any size.

- **`PotShape`** — the pot is a `Shape` built from two mirrored cubic curves
- **`ApothecaryBackground`** — `Canvas` draws the plank wall and hanging herbs,
  so hundreds of strokes cost one view rather than one view each

**Architecture.** `GameState` is an `@Observable @MainActor` store holding all
game logic — the timer, scoring, patient spawning, order checking. Views render
state and call methods; none of them decide anything.

**One drag gesture, deliberately centralised.** The shelf carries no gesture at
all. It reports where each herb sits through a `PreferenceKey`, and
`GameplayScreen` hosts the app's single `DragGesture`. Three earlier approaches
failed first, and the reasons are documented in the source:

- a `DragGesture` on each chip inside a `LazyVGrid` was cancelled mid-drag every
  time state changed
- wrapping the shelf in a `ScrollView` let scrolling steal the drag
- measuring the pot with a `PreferenceKey` whose `reduce` assigned rather than
  merged let sibling views push `.zero` over the real frame

**Layout scales continuously** from the width on offer, rather than switching
between fixed tiers, so the same scene fits an iPhone SE through a 13-inch iPad
without a special case for each.

**Accessibility.** Every interactive element carries a label describing its
meaning rather than its appearance; the pot announces how many ingredients it
holds, the book announces the remedy and its symptoms. Type scales with the
reader's setting through `@ScaledMetric`, with the play area capped at
`accessibility1` because the landscape layout cannot hold the largest sizes.

**Fully offline.** No `URLSession`, no network entitlement, nothing to fetch.

## Running it

Requires Xcode 26 and iOS 26.5.

```
open Sabai.xcodeproj
```

Choose an **iPad** simulator, rotate to **landscape** (`Cmd + ←`), then `Cmd + R`.
The app is landscape-only; in portrait the simulator will letterbox it.

## Project structure

```
Sabai/
├── Models/      Customer, Ingredient, Recipe, Symptom, SymptomClue
├── State/       GameState — all game logic
├── Support/     IngredientArt, IngredientFramesKey, LayoutMetrics,
│                Palette, PotShape
└── Views/       15 views; GameplayScreen owns the drag system
```
