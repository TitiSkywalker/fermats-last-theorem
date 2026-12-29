module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_IgusaFunctionFieldX1
public import P2M.Util
public import P2M.Sol.S_ModularCurve_nonempty_integralWeightOneForm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] WeierstrassCurve.Affine.Point.instFinite

set_option autoImplicit false

theorem ModularCurve.nonempty_integralWeightOneForm
    (κ : Type) [Field κ] (M : ℕ) (hM : 3 ≤ M) :
    Nonempty (ModularCurve.IntegralWeightOneForm κ M) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_nonempty_integralWeightOneForm.solution
