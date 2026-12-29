module
public import Mathlib
public import Definitions.Def_ModularCurve_JLinePlaces
public import Definitions.Def_AlgebraicCurve_DivisorPushPull
public import Definitions.Def_ModularCurve_GenusNumerics
public import P2M.Sol.S_ModularCurve_deg_jLinePlace1728
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open IntermediateField AlgebraicCurve
theorem ModularCurve.deg_jLinePlace1728 : ModularCurve.jLinePlace1728.deg = 1 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_deg_jLinePlace1728.solution
