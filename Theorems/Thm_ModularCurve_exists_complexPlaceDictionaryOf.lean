module
public import Mathlib
public import Definitions.Def_ModularCurve_ComplexPlaceDictionaryOf
public import Definitions.Def_ModularCurve_X1
public import P2M.Util
public import P2M.Sol.S_ModularCurve_exists_complexPlaceDictionaryOf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularCurve.jqNModC_one

set_option autoImplicit false

open scoped MatrixGroups

theorem ModularCurve.exists_complexPlaceDictionaryOf
    (Γ : Subgroup SL(2, ℤ)) (hT : ModularGroup.T ∈ Γ)
    (F₀ : IntermediateField ℚ (LaurentSeries ℚ)) (hF : F₀ = ModularCurve.qExpFunctionFieldC ℚ Γ) :
    Nonempty (ModularCurve.ComplexPlaceDictionaryOf Γ F₀) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_complexPlaceDictionaryOf.solution
