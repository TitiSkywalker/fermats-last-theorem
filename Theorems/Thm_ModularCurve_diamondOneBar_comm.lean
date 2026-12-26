module
public import Mathlib
public import Definitions.Def_ModularCurve_X1Diamond
public import P2M.Util
public import P2M.Sol.S_ModularCurve_diamondOneBar_comm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.diamondOneBar_comm (M d e : ℕ) :
    ModularCurve.diamondOneBar M d * ModularCurve.diamondOneBar M e =
      ModularCurve.diamondOneBar M e * ModularCurve.diamondOneBar M d := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_diamondOneBar_comm.solution
