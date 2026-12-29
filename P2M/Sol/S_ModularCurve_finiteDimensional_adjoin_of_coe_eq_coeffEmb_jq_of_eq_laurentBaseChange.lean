module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_JqCoeff
public import Theorems.Thm_ModularCurve_JOneES_exists_transcendental_finiteDimensional_laurentBaseChange
public import Theorems.Thm_AlgebraicCurve_finiteDimensional_adjoin_of_transcendental
public import Theorems.Thm_ModularCurve_transcendental_jqModC
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_finiteDimensional_adjoin_of_coe_eq_coeffEmb_jq_of_eq_laurentBaseChange

set_option autoImplicit false

theorem solution
    (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ)) [Γ.FiniteIndex] (hT : ModularGroup.T ∈ Γ)
    (L : Type) [Field L] [CharZero L]
    (K : IntermediateField L (LaurentSeries L))
    (hK : K = ModularCurve.laurentBaseChange L (ModularCurve.qExpFunctionFieldC ℚ Γ))
    (j : ↥K) (hj : ((j : LaurentSeries L)) = ModularCurve.coeffEmb L ModularCurve.jq) :
    FiniteDimensional ↥(IntermediateField.adjoin L ({j} : Set ↥K)) ↥K := by
  subst hK
  obtain ⟨x, -, hfin⟩ :=
    ModularCurve.JOneES.exists_transcendental_finiteDimensional_laurentBaseChange L Γ hT
  haveI := hfin
  have hce : ModularCurve.coeffEmb L ModularCurve.jq = ModularCurve.jqModC L := by
    rw [← ModularCurve.jqModC_rat]
    exact ModularCurve.map_jqModC (algebraMap ℚ L)
  have hjL : Transcendental L ((j : LaurentSeries L)) := by
    rw [hj, hce]
    exact ModularCurve.transcendental_jqModC L
  have hjt : Transcendental L j := fun h => hjL (IntermediateField.isAlgebraic_iff.mp h)
  exact AlgebraicCurve.finiteDimensional_adjoin_of_transcendental x hjt
