import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.Copy

/-- The sequence property from Definition 1.1. The filter counts positions. -/
def LPRInducedBasis.HasD {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  letI : DecidableRel G.Adj := Classical.decRel _
  ∀ j : ℕ, 1 ≤ j → j ≤ k → ∀ x : Fin (3 * j) → V,
    ∃ y : V, j + 1 ≤ (Finset.univ.filter fun i => G.Adj y (x i)).card

/-- Łuczak–Polcyn–Reiher, Conjecture 5.2, in finite-cardinal form. -/
def wishpool_target_prop : Prop :=
  ∃ (t : ℕ) (n : Fin t → ℕ) (F : ∀ i, SimpleGraph (Fin (n i))),
    ∀ (m : ℕ) (G : SimpleGraph (Fin m)),
      2 ≤ m → Maximal (fun H : SimpleGraph (Fin m) => H.CliqueFree 3) G →
        (LPRInducedBasis.HasD G 4 ↔ ∀ i, ¬ Nonempty (F i ↪g G))
