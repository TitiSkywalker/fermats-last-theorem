module
public import Definitions.Def_ModularCurve_MultCoveringCharts
public import P2M.Sol.S_ModularCurve_MultCovering_jpF_eq_jqFun
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve ModularCurve ModularCurve.MultCovering

theorem ModularCurve.MultCovering.jpF_eq_jqFun (p : ℕ) [Fact p.Prime] : jpF p = PlaceSpecialization.jqFun (q := p) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_MultCovering_jpF_eq_jqFun.solution
