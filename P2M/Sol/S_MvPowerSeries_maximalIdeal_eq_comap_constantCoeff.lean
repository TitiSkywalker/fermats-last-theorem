import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.AdicCompletion.Noetherian
import P2M.Util

namespace P2MW.S_MvPowerSeries_maximalIdeal_eq_comap_constantCoeff

set_option autoImplicit false

universe u v w

namespace M4cP4PS

open MvPowerSeries IsLocalRing

variable {σ : Type u} {R : Type v} [CommRing R]

theorem maximalIdeal_eq_comap [IsLocalRing R] :
    maximalIdeal (MvPowerSeries σ R) = (maximalIdeal R).comap (constantCoeff (σ := σ) (R := R)) := by
  ext φ
  rw [Ideal.mem_comap, mem_maximalIdeal, mem_maximalIdeal, mem_nonunits_iff, mem_nonunits_iff,
    isUnit_iff_constantCoeff]

end M4cP4PS

theorem solution {σ : Type u} {R : Type v} [CommRing R]
    [IsLocalRing R] :
    IsLocalRing.maximalIdeal (MvPowerSeries σ R) =
      (IsLocalRing.maximalIdeal R).comap (MvPowerSeries.constantCoeff (σ := σ) (R := R)) :=
  M4cP4PS.maximalIdeal_eq_comap

end S_MvPowerSeries_maximalIdeal_eq_comap_constantCoeff
end P2MW

-- merged from Theorems/Thm_MvPowerSeries_maximalIdeal_eq_comap_constantCoeff.lean
section
universe u v w
theorem MvPowerSeries.maximalIdeal_eq_comap_constantCoeff {σ : Type u} {R : Type v} [CommRing R] [IsLocalRing R] : IsLocalRing.maximalIdeal (MvPowerSeries σ R) = (IsLocalRing.maximalIdeal R).comap (MvPowerSeries.constantCoeff (σ := σ) (R := R)) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_maximalIdeal_eq_comap_constantCoeff.solution

end
