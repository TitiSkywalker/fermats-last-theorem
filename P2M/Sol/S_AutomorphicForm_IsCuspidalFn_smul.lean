module
public import Mathlib
public import Definitions.Def_AutomorphicForm_ConstantTerm
public import Theorems.Thm_AutomorphicForm_constantTerm_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_IsCuspidalFn_smul
open AutomorphicForm MeasureTheory

theorem solution {Q : Type*} [MeasurableSpace Q] {G : Type*} [Group G]
    {μ : Measure Q} {u : Q → G} {f : G → ℂ}
    (hf : IsCuspidalFn μ u f) (c : ℂ) : IsCuspidalFn μ u (fun x => c * f x) :=
  fun g => by rw [constantTerm_smul, hf g, mul_zero]
