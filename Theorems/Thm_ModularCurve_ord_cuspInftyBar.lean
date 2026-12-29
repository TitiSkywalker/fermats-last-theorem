module
public import Definitions.Def_ModularCurve_AtkinLehner
public import P2M.Util
public import P2M.Sol.S_ModularCurve_ord_cuspInftyBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve AlgebraicCurve

theorem ModularCurve.ord_cuspInftyBar (N : ℕ) [NeZero N] (f : modularFunctionFieldBar N) : (cuspInftyBar N).ord f = (f : LaurentSeries (AlgebraicClosure ℚ)).order := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_ord_cuspInftyBar.solution
