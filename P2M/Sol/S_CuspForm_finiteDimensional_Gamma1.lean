module

public import Mathlib
public import P2M.Sol.S_ModularForm_finiteDimensional_of_isArithmetic
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_finiteDimensional_Gamma1

set_option autoImplicit false

open scoped MatrixGroups

theorem solution (M : ℕ) [NeZero M] (k : ℤ) :
    FiniteDimensional ℂ (CuspForm (CongruenceSubgroup.Gamma1 M) k) := by
  haveI := ModularForm.finiteDimensional_of_isArithmetic
    (CongruenceSubgroup.Gamma1 M : Subgroup (GL (Fin 2) ℝ)) k
  exact FiniteDimensional.of_injective
    (CuspForm.toModularFormₗ : CuspForm (CongruenceSubgroup.Gamma1 M) k →ₗ[ℂ] ModularForm (CongruenceSubgroup.Gamma1 M) k)
    CuspForm.toModularFormₗ_injective

end S_CuspForm_finiteDimensional_Gamma1
end P2MW
end

-- merged from Theorems/Thm_CuspForm_finiteDimensional_Gamma1.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

theorem CuspForm.finiteDimensional_Gamma1 (M : ℕ) [NeZero M] (k : ℤ) :
    FiniteDimensional ℂ (CuspForm (CongruenceSubgroup.Gamma1 M) k) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_finiteDimensional_Gamma1.solution

end
