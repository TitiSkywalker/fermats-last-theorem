module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingChart
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_chartHom_injective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve ModularCurve.UVCrossingModel
theorem ModularCurve.UVCrossingModel.chartHom_injective {W : Type*} [CommRing W] {π : W} (hπ : π ∈ nonZeroDivisors W) (hsep : ∀ x : W, (∀ n : ℕ, π ^ n ∣ x) → x = 0) : Function.Injective (chartHom π) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_chartHom_injective.solution
