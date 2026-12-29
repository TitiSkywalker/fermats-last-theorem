module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_CuspForm_finiteDimensional_Gamma1
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

theorem CuspForm.finiteDimensional_Gamma1 (M : ℕ) [NeZero M] (k : ℤ) :
    FiniteDimensional ℂ (CuspForm (CongruenceSubgroup.Gamma1 M) k) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_finiteDimensional_Gamma1.solution
