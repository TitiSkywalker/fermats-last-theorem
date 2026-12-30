module
public import Definitions.Def_ModularCurve_ComponentGroupKirchhoff
public import Definitions.Def_ModularCurve_ComponentGroupOrder
public import Mathlib
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_gramMatrixOf_diffChar_marked_apply

open ModularCurve Module

theorem solution {ι : Type*} [Fintype ι] [DecidableEq ι]
    (e : ι → ℕ) (x₀ : ι) (y z : {b : ι // b ≠ x₀}) :
    gramMatrixOf e (diffChar (Equiv.optionSubtypeNe x₀)) y z =
      (if y = z then (e y.1 : ℤ) else 0) + (e x₀ : ℤ) := by
  rw [gramMatrixOf_apply, gramMap_diffChar_diffChar]
  rfl
