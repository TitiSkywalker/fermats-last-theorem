module
public import Mathlib
public import Definitions.Def_AutomorphicForm_ConstantTerm
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_IsCuspidalFn_add
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open AutomorphicForm MeasureTheory
theorem AutomorphicForm.IsCuspidalFn.add
    {Q : Type*} [MeasurableSpace Q] {G : Type*} [Group G]
    {μ : MeasureTheory.Measure Q} {u : Q → G} {f₁ f₂ : G → ℂ}
    (hf₁ : AutomorphicForm.IsCuspidalFn μ u f₁) (hf₂ : AutomorphicForm.IsCuspidalFn μ u f₂)
    (h₁ : ∀ g, MeasureTheory.Integrable (AutomorphicForm.constantTermIntegrand u f₁ g) μ)
    (h₂ : ∀ g, MeasureTheory.Integrable (AutomorphicForm.constantTermIntegrand u f₂ g) μ) :
    AutomorphicForm.IsCuspidalFn μ u (fun x => f₁ x + f₂ x) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_IsCuspidalFn_add.solution
