import Mathlib
import P2M.Util
import Mathlib.RingTheory.Ideal.GoingUp
import Mathlib.RingTheory.Jacobson.Ideal
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic

namespace P2MW.S_IsLocalRing_map_maximalIdeal_le_jacobson_bot_of_isIntegral

open IsLocalRing

theorem solution {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    [IsLocalRing R] [Algebra.IsIntegral R S] :
    (IsLocalRing.maximalIdeal R).map (algebraMap R S) ≤ Ideal.jacobson (⊥ : Ideal S) := by
  refine le_sInf fun M ⟨_, hM⟩ ↦ Ideal.map_le_iff_le_comap.mpr ?_
  haveI : M.IsMaximal := hM
  haveI : (M.comap (algebraMap R S)).IsMaximal :=
    Ideal.isMaximal_comap_of_isIntegral_of_isMaximal M
  exact (eq_maximalIdeal this).ge

end S_IsLocalRing_map_maximalIdeal_le_jacobson_bot_of_isIntegral
end P2MW

-- merged from Theorems/Thm_IsLocalRing_map_maximalIdeal_le_jacobson_bot_of_isIntegral.lean
section
theorem IsLocalRing.map_maximalIdeal_le_jacobson_bot_of_isIntegral {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] [IsLocalRing R] [Algebra.IsIntegral R S] :
    (IsLocalRing.maximalIdeal R).map (algebraMap R S) ≤ Ideal.jacobson (⊥ : Ideal S) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_map_maximalIdeal_le_jacobson_bot_of_isIntegral.solution

end
