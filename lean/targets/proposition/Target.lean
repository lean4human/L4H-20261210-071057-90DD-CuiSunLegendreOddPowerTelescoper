import Mathlib

open scoped BigOperators
open Polynomial

/-- Legendre polynomials from equation (1.1). -/
noncomputable def cuiSunLegendreOddPowerP : ℕ → ℚ[X]
  | 0 => 1
  | 1 => X
  | n + 2 =>
      ((C (((2 * (n + 1) + 1 : ℕ) : ℚ)) * X * cuiSunLegendreOddPowerP (n + 1) - C (((n + 1 : ℕ) : ℚ)) * cuiSunLegendreOddPowerP n) * C (1 / ((n + 2 : ℕ) : ℚ)))

/-- The endpoint polynomial from Conjecture 2.1. -/
noncomputable def cuiSunLegendreOddPowerL (m : ℕ) (f : Fin m → ℤ[X]) (p : ℤ) (t : ℚ[X]) : ℚ[X] :=
  C (((2 * p + 1 : ℤ) : ℚ) ^ (2 * m)) * t ^ m +
    ∑ i ∈ (Finset.range m).attach,
      C (eval₂ (Int.castRingHom ℚ) (((2 * p + 1 : ℤ) : ℚ) ^ 2)
        (f ⟨i.1, Finset.mem_range.mp i.2⟩)) * t ^ i.1

/-- Cui-Sun Conjecture 2.1, with one coefficient family for each positive m. -/
def wishpool_target_prop : Prop := ∀ m : ℕ, 1 ≤ m →
  ∃ f : Fin m → ℤ[X],
    (∀ i, (f i).natDegree = i.1 ∧ f i ≠ 0) ∧
      ∀ p : ℕ, 1 ≤ p →
        (1 - X) ^ (m + 1) *
            (∑ n ∈ Finset.range p,
              C ((2 * n + 1 : ℕ) : ℚ) ^ (2 * m + 1) * cuiSunLegendreOddPowerP n) =
          C (p : ℚ) * cuiSunLegendreOddPowerL m f (p : ℤ) (1 - X) * cuiSunLegendreOddPowerP (p - 1) -
            C (p : ℚ) * cuiSunLegendreOddPowerL m f (-(p : ℤ)) (1 - X) * cuiSunLegendreOddPowerP p
