module
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import Definitions.Def_ModularCurve_JZeroHeightFormPositivity
public import P2M.Util
public import P2M.Sol.S_ModularCurve_JZero_baseMass_add_single_cuspInftyBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve ModularCurve

theorem ModularCurve.JZero.baseMass_add_single_cuspInftyBar (N : ℕ) [NeZero N] {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) (m : ℤ) :
    baseMass N s (D + Finsupp.single (cuspInftyBar N) m) = baseMass N s D := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_JZero_baseMass_add_single_cuspInftyBar.solution
