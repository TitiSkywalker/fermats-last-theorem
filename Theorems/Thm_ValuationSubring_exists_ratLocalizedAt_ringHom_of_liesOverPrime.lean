module
public import Mathlib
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
public import P2M.Sol.S_ValuationSubring_exists_ratLocalizedAt_ringHom_of_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian
  ModularCurve AlgebraicCurve IsLocalRing ModularCurve.IgusaScheme ModularCurve.CharPModel

open scoped TensorProduct

noncomputable section

theorem ValuationSubring.exists_ratLocalizedAt_ringHom_of_liesOverPrime
    (ℓ : ℕ) [Fact ℓ.Prime] (A : ValuationSubring (AlgebraicClosure ℚ))
    (hA : A.LiesOverPrime ℓ) :
    ∃ ρ : ↥(GaloisRep.ratLocalizedAt ℓ) →+* ↥A,
      A.subtype.comp ρ = algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) (AlgebraicClosure ℚ) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_ratLocalizedAt_ringHom_of_liesOverPrime.solution
