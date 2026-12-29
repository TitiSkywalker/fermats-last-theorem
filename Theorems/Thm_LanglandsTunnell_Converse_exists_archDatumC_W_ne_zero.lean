module
public import Definitions.Def_LanglandsTunnell_JLConverse
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_Converse_exists_archDatumC_W_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] LanglandsTunnell.ArchPlace.complexTestFun_zero_apply LanglandsTunnell.ArchPlace.norm_anglePhase LanglandsTunnell.ArchPlace.realTestFun_zero_apply

set_option autoImplicit false
open LanglandsTunnell.Converse

theorem LanglandsTunnell.Converse.exists_archDatumC_W_ne_zero (P : ComplexArchParam) :
    ∃ D : ArchDatumC P, ∃ g : GL (Fin 2) ℂ, D.W g ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_Converse_exists_archDatumC_W_ne_zero.solution
