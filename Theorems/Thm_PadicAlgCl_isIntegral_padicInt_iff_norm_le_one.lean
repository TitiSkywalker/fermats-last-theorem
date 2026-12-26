module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_PadicAlgCl_isIntegral_padicInt_iff_norm_le_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem PadicAlgCl.isIntegral_padicInt_iff_norm_le_one (p : ℕ) [Fact p.Prime]
    (x : PadicAlgCl p) : IsIntegral ℤ_[p] x ↔ ‖x‖ ≤ 1 := by p2m_exact_reverting @_root_.P2MW.S_PadicAlgCl_isIntegral_padicInt_iff_norm_le_one.solution
