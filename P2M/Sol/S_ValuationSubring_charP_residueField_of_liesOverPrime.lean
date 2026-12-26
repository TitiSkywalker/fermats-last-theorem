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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_charP_residueField_of_liesOverPrime
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian ModularCurve AlgebraicCurve IsLocalRing ModularCurve.IgusaScheme ModularCurve.CharPModel

open scoped TensorProduct
noncomputable section

theorem solution
    (ℓ : ℕ) [Fact ℓ.Prime] (A : ValuationSubring (AlgebraicClosure ℚ))
    (hA : A.LiesOverPrime ℓ) : CharP (ResidueField ↥A) ℓ := by
  have hp : (ℓ : ℕ).Prime := Fact.out
  have hval : A.valuation (ℓ : AlgebraicClosure ℚ) < 1 := lt_of_le_of_ne hA.1 (fun h => hA.2 h.ge)
  have hcast : ((ℓ : ↥A) : AlgebraicClosure ℚ) = (ℓ : AlgebraicClosure ℚ) := by push_cast; ring
  have hnu : ¬ IsUnit (ℓ : ↥A) := by
    intro hu
    have := A.valuation_unit hu.unit
    rw [IsUnit.unit_spec, hcast] at this
    exact absurd this.ge hA.2
  have hmem : (ℓ : ↥A) ∈ maximalIdeal ↥A := (mem_maximalIdeal _).mpr hnu
  have hzero : (ℓ : ResidueField ↥A) = 0 := by
    rw [← map_natCast (residue ↥A)]; exact (residue_eq_zero_iff _).mpr hmem
  have hrc : ringChar (ResidueField ↥A) ∣ ℓ := (ringChar.spec _ ℓ).mp hzero
  have hrcℓ : ringChar (ResidueField ↥A) = ℓ :=
    (hp.eq_one_or_self_of_dvd _ hrc).resolve_left (CharP.ringChar_ne_one (R := ResidueField ↥A))
  exact hrcℓ ▸ ringChar.charP (ResidueField ↥A)
