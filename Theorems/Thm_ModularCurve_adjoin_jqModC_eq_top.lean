module
public import Mathlib
public import Definitions.Def_ModularCurve_X0ModL
public import P2M.Sol.S_ModularCurve_adjoin_jqModC_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open ModularCurve
theorem ModularCurve.adjoin_jqModC_eq_top (k₀ : Type*) [Field k₀] :
    IntermediateField.adjoin k₀
      ({⟨jqModC k₀, jqModC_mem_full k₀ 1⟩} : Set ↥(modularFunctionFieldFullC k₀ 1)) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_adjoin_jqModC_eq_top.solution
