module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_AlgebraicCurve_Correspondence
public import P2M.Util
public import P2M.Sol.S_ModularCurve_finiteAlong_laurentBaseChange_qExpFunctionFieldC
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve ModularCurve

theorem ModularCurve.finiteAlong_laurentBaseChange_qExpFunctionFieldC (L : Type*) [Field L] [Algebra ℚ L]
    {Γ Γ' : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ)} [Γ.FiniteIndex] [Γ'.FiniteIndex]
    (hT : ModularGroup.T ∈ Γ) (hT' : ModularGroup.T ∈ Γ')
    (φ : laurentBaseChange L (qExpFunctionFieldC ℚ Γ) →ₐ[L] laurentBaseChange L (qExpFunctionFieldC ℚ Γ')) :
    FiniteAlong L φ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_finiteAlong_laurentBaseChange_qExpFunctionFieldC.solution
