import Mathlib

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ r : ℕ, 2 ≤ r →
    ∀ (n : ℕ) (H : Finset (Finset (Fin n))),
      let colorable (k : ℕ) : Prop :=
        ∃ color : Fin n → Fin k, ∀ e ∈ H, ∃ x ∈ e, ∃ y ∈ e, color x ≠ color y
      (∀ e ∈ H, e.card = r) →
      (∀ e ∈ H, ∀ f ∈ H, e ≠ f → (e ∩ f).Nonempty) →
      (colorable 3 ∧ ¬ colorable 2) →
      ∃ e ∈ H, ∃ f ∈ H, e ≠ f ∧ c * (r : ℝ) ≤ ((e ∩ f).card : ℝ)
