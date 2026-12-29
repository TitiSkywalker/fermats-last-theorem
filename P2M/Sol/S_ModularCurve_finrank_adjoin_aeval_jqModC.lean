module
public import Mathlib
public import Definitions.Def_ModularCurve_X0ModL
public import Theorems.Thm_ModularCurve_transcendental_jqModC
public import Theorems.Thm_ModularCurve_adjoin_jqModC_eq_top
public import Theorems.Thm_IntermediateField_finrank_adjoin_aeval_of_transcendental
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_finrank_adjoin_aeval_jqModC

set_option autoImplicit false

open Polynomial ModularCurve

theorem solution (k₀ : Type*) [Field k₀] (r : k₀[X]) (hr : 0 < r.natDegree) :
    Module.finrank
        ↥(IntermediateField.adjoin k₀
          ({Polynomial.aeval (⟨jqModC k₀, jqModC_mem_full k₀ 1⟩ : ↥(modularFunctionFieldFullC k₀ 1)) r} :
            Set ↥(modularFunctionFieldFullC k₀ 1)))
        ↥(modularFunctionFieldFullC k₀ 1) = r.natDegree :=
  IntermediateField.finrank_adjoin_aeval_of_transcendental _
    (fun h => ModularCurve.transcendental_jqModC k₀ (h.algHom (IntermediateField.val _)))
    (ModularCurve.adjoin_jqModC_eq_top k₀) r hr
