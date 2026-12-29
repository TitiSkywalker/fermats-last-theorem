module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_IgusaFunctionFieldX1
public import P2M.Util
public import P2M.Sol.S_ModularCurve_isKummerGenerator_two_hasseRootFn_of_charP_three
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.isKummerGenerator_two_hasseRootFn_of_charP_three
    (κ : Type) [Field κ] [CharP κ 3] (M : ℕ) [NeZero M] (w : ModularCurve.IntegralWeightOneForm κ M) :
    ModularCurve.IgusaCover.IsKummerGenerator 2 (ModularCurve.x1FunctionFieldC κ M) w.hasseRootFn := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_isKummerGenerator_two_hasseRootFn_of_charP_three.solution
