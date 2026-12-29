module
public import Definitions.Def_CuspForm_HeckeAlgebra
public import P2M.Sol.S_CuspForm_heckeAlgebra_subsingleton_of_odd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem CuspForm.heckeAlgebra.subsingleton_of_odd (N : ℕ) [NeZero N] (k : ℤ) (hk : Odd k)
    (S : Set ℕ) : Subsingleton (CuspForm.heckeAlgebra N k S) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_heckeAlgebra_subsingleton_of_odd.solution
