import Mathlib

def wishpool_target_prop : Prop :=
  let alpha : Ordinal.{0} := (Ordinal.omega 1) ^ (2 : ℕ)
  let beta : Ordinal.{0} := Ordinal.omega 1 * Ordinal.omega0
  ∀ (W : Type) (G : SimpleGraph W), Cardinal.mk W ≤ Cardinal.aleph 1 →
    G.CliqueFree 4 →
    (¬ ∃ A B : Set W, Disjoint A B ∧ A.Infinite ∧ B.Infinite ∧
      ∀ a ∈ A, ∀ b ∈ B, G.Adj a b) →
    ∀ (red blue : SimpleGraph alpha.ToType), IsCompl red blue →
      (∃ e : beta.ToType ↪o alpha.ToType, red.IsClique (Set.range e)) ∨
      (∃ f : W ↪ alpha.ToType, ∀ a b, G.Adj a b → blue.Adj (f a) (f b))
