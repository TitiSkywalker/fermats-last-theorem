module
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import Definitions.Def_ModularCurve_JZeroHeightFormPositivity
public import P2M.Util
public import P2M.Sol.S_ModularCurve_JZero_offBaseMass_single
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve ModularCurve

theorem ModularCurve.JZero.offBaseMass_single (N : ℕ) [NeZero N] {v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)}
    (hv : v ≠ cuspInftyBar N) (n : ℤ) :
    offBaseMass N (Finsupp.single v n) = n := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_JZero_offBaseMass_single.solution
