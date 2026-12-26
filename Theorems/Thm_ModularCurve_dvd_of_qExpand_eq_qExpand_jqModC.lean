module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_CohCarrier_Level
public import P2M.Util
public import P2M.Sol.S_ModularCurve_dvd_of_qExpand_eq_qExpand_jqModC
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

theorem ModularCurve.dvd_of_qExpand_eq_qExpand_jqModC
    (K : Type*) [Field K] (d N : ℕ) [NeZero d] [NeZero N] (y : LaurentSeries K)
    (h : ModularCurve.qExpand K d y = ModularCurve.qExpand K N (ModularCurve.jqModC K)) : d ∣ N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_dvd_of_qExpand_eq_qExpand_jqModC.solution
