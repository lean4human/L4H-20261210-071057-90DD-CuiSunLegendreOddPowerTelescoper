-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Sun.LegendreOddPowerTelescoper

open Polynomial
open D5.S1.Recurrence.Sun.LegendreOddPowerTelescoper (P L result)

private theorem legendreP_eq : ∀ n : ℕ, P n = cuiSunLegendreOddPowerP n
  | 0 => by simp only [P, cuiSunLegendreOddPowerP]
  | 1 => by simp only [P, cuiSunLegendreOddPowerP]
  | n + 2 => by
    simp only [P, cuiSunLegendreOddPowerP, legendreP_eq (n + 1), legendreP_eq n]

private theorem legendreL_eq (m : ℕ) (f : Fin m → ℤ[X]) (p : ℤ) (t : ℚ[X]) :
    L m f p t = cuiSunLegendreOddPowerL m f p t := by
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro m hm
  obtain ⟨f, hf, hsum⟩ := result m hm
  refine ⟨f, hf, ?_⟩
  intro p hp
  simpa only [legendreP_eq, legendreL_eq] using hsum p hp
