module
public import Mathlib.Analysis.MellinTransform
public import Definitions.Def_LanglandsTunnell_ArchBessel
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_ArchBessel_exists_besselKernel_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

p2m_open "LanglandsTunnell.ArchBessel~mellin_besselKernel_eq_mul_Gamma_mul_Gamma"

theorem LanglandsTunnell.ArchBessel.exists_besselKernel_ne_zero (ν : ℂ) :
    ∃ x : ℝ, 0 < x ∧ besselKernel ν x ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_ArchBessel_exists_besselKernel_ne_zero.solution
