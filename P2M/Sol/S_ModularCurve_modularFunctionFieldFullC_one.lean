module
public import Mathlib
public import Definitions.Def_ModularCurve_X0ModL
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_modularFunctionFieldFullC_one

set_option autoImplicit false

p2m_open "ModularCurve P2MW.S_ModularCurve_modularFunctionFieldFullC_one.ModularCurve"

namespace ModularCurve p2m_export "ModularCurve" "divisorExpansionsC modularFunctionFieldFullC jqModC modularFunctionFieldC modularFunctionFieldC_one qExpand_one_apply" end ModularCurve
p2m_open_scoped "ModularCurve" in

theorem ModularCurve.solution_aux_divisorExpansionsC_one (K : Type*) [Field K] :
    divisorExpansionsC K 1 = {jqModC K} := by
  ext x
  simp only [divisorExpansionsC, Set.mem_singleton_iff, Nat.dvd_one]
  constructor
  · rintro ⟨d, hd, rfl, rfl⟩
    exact qExpand_one_apply _
  · rintro rfl
    exact ⟨1, inferInstance, rfl, (qExpand_one_apply _).symm⟩

theorem solution (K : Type*) [Field K] :
    modularFunctionFieldFullC K 1 = modularFunctionFieldC K 1 := by
  rw [modularFunctionFieldFullC, ModularCurve.solution_aux_divisorExpansionsC_one, modularFunctionFieldC_one]
