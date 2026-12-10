import Mathlib

open Matrix
open scoped ComplexOrder

/-- The proposed improvement of Bourin and Lee's Corollary 4.2 for complex 2-by-2 matrices. -/
def wishpool_target_prop : Prop :=
  ∃ c : ℝ, c < 1 / 4 ∧
    ∀ A B : Matrix (Fin 2) (Fin 2) ℂ, Aᴴ * A = A * Aᴴ → Bᴴ * B = B * Bᴴ →
      ∀ PA PB PS : Matrix (Fin 2) (Fin 2) ℂ,
        (PA.PosSemidef ∧ PA * PA = Aᴴ * A) →
        (PB.PosSemidef ∧ PB * PB = Bᴴ * B) →
        (PS.PosSemidef ∧ PS * PS = (A + B)ᴴ * (A + B)) →
          ∃ V ∈ Matrix.unitaryGroup (Fin 2) ℂ,
            (PA + PB + (c : ℂ) • (V * (PA + PB) * Vᴴ) - PS).PosSemidef
