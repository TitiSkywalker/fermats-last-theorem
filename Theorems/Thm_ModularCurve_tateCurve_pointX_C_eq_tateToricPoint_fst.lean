module
public import Mathlib
public import Definitions.Def_LaurentSeries_XAdic
public import Definitions.Def_TateCurve_PointSeries
public import Definitions.Def_ModularCurve_TateSlots
public import Definitions.Def_ModularCurve_KatzLevelPCusps
public import P2M.Util
public import P2M.Sol.S_ModularCurve_tateCurve_pointX_C_eq_tateToricPoint_fst
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped LaurentSeries.XAdic

theorem ModularCurve.tateCurve_pointX_C_eq_tateToricPoint_fst (F : Type*) [Field F] (p : ℕ) [NeZero p]
    (c : Fˣ) (hc : (c : F) ≠ 1) :
    TateCurve.pointX ((HahnSeries.single (1 : ℤ) (1 : F) : LaurentSeries F) ^ p) (HahnSeries.C (c : F))
      = (ModularCurve.tateToricPoint F p c).1 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_tateCurve_pointX_C_eq_tateToricPoint_fst.solution
