module
public import Mathlib
public import Definitions.Def_ModularCurve_X1Diamond
public import P2M.Util
public import P2M.Sol.S_ModularCurve_exists_isDiamondAut
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.exists_isDiamondAut (M : ℕ) [NeZero M] {d : ℕ} (hd : Nat.Coprime d M) :
    ∃ σ : ModularCurve.x1FunctionField M ≃ₐ[ℚ] ModularCurve.x1FunctionField M,
      ModularCurve.IsDiamondAut M d σ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_isDiamondAut.solution
