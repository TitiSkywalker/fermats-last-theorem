module
public import Definitions.Def_DrinfeldCurve_CoordRing
public import P2M.Util
public import P2M.Sol.S_DrinfeldCurve_isDomain_coordRing_of_ne_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem DrinfeldCurve.isDomain_coordRing_of_ne_one (q : ℕ) (hq : q ≠ 1) (k : Type u) [Field k] :
    IsDomain (DrinfeldCurve.CoordRing q k) := by p2m_exact_reverting @_root_.P2MW.S_DrinfeldCurve_isDomain_coordRing_of_ne_one.solution
