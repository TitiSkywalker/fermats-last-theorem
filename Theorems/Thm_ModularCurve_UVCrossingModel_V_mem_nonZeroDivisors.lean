module
public import Mathlib
public import Definitions.Def_ModularCurve_UVCrossingModel
public import P2M.Util
public import P2M.Sol.S_ModularCurve_UVCrossingModel_V_mem_nonZeroDivisors
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve ModularCurve.UVCrossingModel
theorem ModularCurve.UVCrossingModel.V_mem_nonZeroDivisors {W : Type*} [CommRing W] {π : W} (hπ : π ∈ nonZeroDivisors W) : V π ∈ nonZeroDivisors (UVCrossingModel W π) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_UVCrossingModel_V_mem_nonZeroDivisors.solution
