module
public import Mathlib
public import Definitions.Def_ModularCurve_CuspSpace
public import Definitions.Def_ModularCurve_GenusNumerics
public import P2M.Util
public import P2M.Sol.S_ModularCurve_CuspSpace_card_cuspSpace_eq_cuspCount
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open OnePoint
theorem ModularCurve.CuspSpace.card_cuspSpace_eq_cuspCount {N : ℕ} (hN : N ≠ 0) :
    Nat.card (ModularCurve.CuspSpace N) = ModularCurve.cuspCount N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_CuspSpace_card_cuspSpace_eq_cuspCount.solution
