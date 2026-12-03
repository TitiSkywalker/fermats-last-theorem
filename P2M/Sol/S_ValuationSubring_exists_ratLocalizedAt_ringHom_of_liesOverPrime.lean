import Theorems.Thm_ValuationSubring_algebraMap_rat_mem_iff_of_liesOverPrime
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
import Definitions.Def_AlgebraicCurve_DivisorClassGroup
import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_LaurentCoeff
import Definitions.Def_HeckeGalois_EichlerShimura
import Definitions.Def_EllipticCurve_FrobeniusTrace
import Definitions.Def_GaloisRep_Flat
import Definitions.Def_ModularCurve_FibreModel
import Definitions.Def_ModularCurve_IgusaScheme
namespace P2MW.S_ValuationSubring_exists_ratLocalizedAt_ringHom_of_liesOverPrime

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian ModularCurve AlgebraicCurve IsLocalRing ModularCurve.IgusaScheme ModularCurve.CharPModel

open scoped TensorProduct

noncomputable section

set_option maxHeartbeats 6400000 in
set_option synthInstance.maxHeartbeats 1600000 in
theorem solution
    (ℓ : ℕ) [Fact ℓ.Prime] (A : ValuationSubring (AlgebraicClosure ℚ))
    (hA : A.LiesOverPrime ℓ) :
    ∃ ρ : ↥(GaloisRep.ratLocalizedAt ℓ) →+* ↥A,
      A.subtype.comp ρ = algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) := by
  have hmem : ∀ x : ↥(GaloisRep.ratLocalizedAt ℓ),
      algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) x ∈ A := by
    intro x
    have hden : ¬ ℓ ∣ (x : ℚ).den :=
      (Nat.Prime.coprime_iff_not_dvd Fact.out).mp x.2.symm
    have halg : algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) x
        = algebraMap ℚ (AlgebraicClosure ℚ) (x : ℚ) := rfl
    rw [halg, ValuationSubring.algebraMap_rat_mem_iff_of_liesOverPrime A hA,
      Valuation.mem_valuationSubring_iff, Rat.padicValuation_le_one_iff]
    exact hden
  refine ⟨(algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ)).codRestrict
    A hmem, ?_⟩
  rfl
