module
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_AlgebraicCurve_Differentials
public import P2M.Util
public import P2M.Sol.S_ModularCurve_D_jqModC_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] ModularCurve.qExpandAlgHomC_apply ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single

theorem ModularCurve.D_jqModC_ne_zero (K : Type*) [Field K] (N : ℕ) [NeZero N] :
    KaehlerDifferential.D K (ModularCurve.modularFunctionFieldC K N)
      ⟨ModularCurve.jqModC K, ModularCurve.jqModC_mem K N⟩ ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_D_jqModC_ne_zero.solution
