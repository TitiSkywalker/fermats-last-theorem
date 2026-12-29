module
public import Definitions.Def_ModularCurve_JZeroNeronIdentityComponent
public import P2M.Util
public import P2M.Sol.S_ModularCurve_JZeroNeronIdentityComponent_locallyOfFinitePresentation_schemeNsmul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicGeometry GoodReductionJacobian ModularCurve

theorem ModularCurve.JZeroNeronIdentityComponent.locallyOfFinitePresentation_schemeNsmul
    (p : ℕ) [Fact p.Prime] (N : JZeroNeronIdentityComponent p) (n : ℕ) :
    LocallyOfFinitePresentation (N.L.schemeNsmul n) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_JZeroNeronIdentityComponent_locallyOfFinitePresentation_schemeNsmul.solution
