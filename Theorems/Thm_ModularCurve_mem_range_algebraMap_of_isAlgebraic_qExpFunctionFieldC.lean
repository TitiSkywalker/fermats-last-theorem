module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import P2M.Util
public import P2M.Sol.S_ModularCurve_mem_range_algebraMap_of_isAlgebraic_qExpFunctionFieldC
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

theorem ModularCurve.mem_range_algebraMap_of_isAlgebraic_qExpFunctionFieldC
    (κ : Type*) [Field κ] (Γ : Subgroup SL(2, ℤ))
    (y : ↥(ModularCurve.qExpFunctionFieldC κ Γ)) (hy : IsAlgebraic κ y) :
    y ∈ (algebraMap κ ↥(ModularCurve.qExpFunctionFieldC κ Γ)).range := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_mem_range_algebraMap_of_isAlgebraic_qExpFunctionFieldC.solution
