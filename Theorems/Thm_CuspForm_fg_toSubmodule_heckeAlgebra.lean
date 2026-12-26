module
public import Mathlib
public import Definitions.Def_CuspForm_HeckeAlgebra
public import P2M.Sol.S_CuspForm_fg_toSubmodule_heckeAlgebra
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] PowerSeries.coeff_heckeV PowerSeries.coeff_heckeU

theorem CuspForm.fg_toSubmodule_heckeAlgebra (N : ℕ) [NeZero N] (S : Set ℕ) :
    (Subalgebra.toSubmodule (CuspForm.heckeAlgebra N 2 S)).FG := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_fg_toSubmodule_heckeAlgebra.solution
