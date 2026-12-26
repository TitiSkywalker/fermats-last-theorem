module
public import Definitions.Def_LanglandsTunnell_TateLocalZeta
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_TateLocal_modulus_real_eq_nnnorm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open LanglandsTunnell.TateLocal

theorem LanglandsTunnell.TateLocal.modulus_real_eq_nnnorm :
    ∀ (x : ℝ), modulus x = ‖x‖₊ := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_TateLocal_modulus_real_eq_nnnorm.solution
