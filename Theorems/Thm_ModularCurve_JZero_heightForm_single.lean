module
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import P2M.Util
public import P2M.Sol.S_ModularCurve_JZero_heightForm_single
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve ModularCurve

theorem ModularCurve.JZero.heightForm_single (N : ℕ) [NeZero N] {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    {v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)} (hv : v ≠ cuspInftyBar N) (n : ℤ) :
    JZero.heightForm N s (Finsupp.single v n)
      = (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ) * (n : ℝ) ^ 2
          * baseHt s (cuspInftyBar N) v := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_JZero_heightForm_single.solution
