module
public import Mathlib
public import Definitions.Def_ModularCurve_CuspSpace
public import Definitions.Def_ModularCurve_GenusNumerics
public import P2M.Util
public import P2M.Sol.S_ModularCurve_CuspSpace_classification
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open OnePoint
theorem ModularCurve.CuspSpace.classification {N : ℕ} (hN : N ≠ 0) :
    ModularCurve.CuspSpace.Classification N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_CuspSpace_classification.solution
