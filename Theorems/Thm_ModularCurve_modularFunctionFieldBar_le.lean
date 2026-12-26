module
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import P2M.Util
public import P2M.Sol.S_ModularCurve_modularFunctionFieldBar_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.modularFunctionFieldBar_le (N : ℕ) [NeZero N] {M : ℕ} [NeZero M] (h : N ∣ M) : ModularCurve.modularFunctionFieldBar N ≤ ModularCurve.modularFunctionFieldBar M := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_modularFunctionFieldBar_le.solution
