module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_CuspForm_exists_ne_zero_gamma0_eleven
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

theorem CuspForm.exists_ne_zero_gamma0_eleven :
    ∃ f : CuspForm (CongruenceSubgroup.Gamma0 11) 2, f ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_exists_ne_zero_gamma0_eleven.solution
