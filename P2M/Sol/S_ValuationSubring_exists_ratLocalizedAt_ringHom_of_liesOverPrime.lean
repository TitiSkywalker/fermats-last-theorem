module
public import Theorems.Thm_ValuationSubring_algebraMap_rat_mem_iff_of_liesOverPrime
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_ModularCurve_ReductionModL
public import Definitions.Def_ModularCurve_ReductionOfPointsAgreesModL
public import Definitions.Def_ModularCurve_HeckeModule
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_GaloisRep_Flat
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_ModularCurve_FibreModel
public import Definitions.Def_ModularCurve_IgusaScheme
public import Definitions.Def_AlgebraicCurve_CurveModelConstruction
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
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
