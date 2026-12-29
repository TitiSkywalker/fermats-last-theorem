module
public import Mathlib
public import Theorems.Thm_ModularCurve_JOneES_exists_transcendental_finiteDimensional_laurentBaseChange
public import Theorems.Thm_AlgebraicCurve_essFiniteType_of_transcendental_of_finiteDimensional
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_essFiniteType_x1FunctionFieldBar

set_option autoImplicit false

open AlgebraicCurve ModularCurve

theorem solution (M : ℕ) [NeZero M] :
    Algebra.EssFiniteType (AlgebraicClosure ℚ) ↥(ModularCurve.x1FunctionFieldBar M) := by
  obtain ⟨x, htr, hfd⟩ := ModularCurve.JOneES.exists_transcendental_finiteDimensional_laurentBaseChange
    (AlgebraicClosure ℚ) (CongruenceSubgroup.Gamma1 M) (by rw [CongruenceSubgroup.Gamma1_mem]; simp)
  exact AlgebraicCurve.essFiniteType_of_transcendental_of_finiteDimensional htr hfd
