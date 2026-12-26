module
public import Mathlib
public import Definitions.Def_AutomorphicForm_ConstantTerm
public import Theorems.Thm_AutomorphicForm_constantTerm_rightTranslate
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_IsCuspidalFn_rightTranslate
open AutomorphicForm MeasureTheory

theorem solution {Q : Type*} [MeasurableSpace Q] {G : Type*} [Group G]
    {μ : Measure Q} {u : Q → G} {f : G → ℂ}
    (hf : IsCuspidalFn μ u f) (h : G) : IsCuspidalFn μ u (fun x => f (x * h)) :=
  fun g => by rw [constantTerm_rightTranslate]; exact hf (g * h)
