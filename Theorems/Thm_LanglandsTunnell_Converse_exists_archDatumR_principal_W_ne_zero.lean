module
public import Definitions.Def_LanglandsTunnell_JLConverse
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_Converse_exists_archDatumR_principal_W_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] LanglandsTunnell.ArchPlace.complexTestFun_zero_apply LanglandsTunnell.ArchPlace.norm_anglePhase LanglandsTunnell.ArchPlace.realTestFun_zero_apply

set_option autoImplicit false

open LanglandsTunnell.Converse

theorem LanglandsTunnell.Converse.exists_archDatumR_principal_W_ne_zero (u₁ : ℂ) (a₁ : ZMod 2) (u₂ : ℂ)
    (a₂ : ZMod 2) :
    ∃ D : ArchDatumR (RealArchParam.principal u₁ a₁ u₂ a₂), ∃ g : GL (Fin 2) ℝ, D.W g ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_Converse_exists_archDatumR_principal_W_ne_zero.solution
