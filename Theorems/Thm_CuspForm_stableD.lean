module
public import Definitions.Def_CuspForm_HeckeOperatorFormsGammaH
public import P2M.Util
public import P2M.Sol.S_CuspForm_stableD
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups ModularForm

theorem CuspForm.stableD (M : ℕ) [NeZero M] (H : Subgroup (ZMod M)ˣ) (k : ℤ) :
    CuspForm.StableD M H k := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_stableD.solution
