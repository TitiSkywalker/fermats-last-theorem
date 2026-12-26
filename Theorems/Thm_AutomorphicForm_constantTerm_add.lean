module
public import Mathlib
public import Definitions.Def_AutomorphicForm_ConstantTerm
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_constantTerm_add
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open AutomorphicForm MeasureTheory
theorem AutomorphicForm.constantTerm_add
    {Q : Type*} [MeasurableSpace Q] {G : Type*} [Group G]
    (μ : MeasureTheory.Measure Q) (u : Q → G) {f₁ f₂ : G → ℂ} (g : G)
    (h₁ : MeasureTheory.Integrable (AutomorphicForm.constantTermIntegrand u f₁ g) μ)
    (h₂ : MeasureTheory.Integrable (AutomorphicForm.constantTermIntegrand u f₂ g) μ) :
    AutomorphicForm.constantTerm μ u (fun x => f₁ x + f₂ x) g
      = AutomorphicForm.constantTerm μ u f₁ g + AutomorphicForm.constantTerm μ u f₂ g := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_constantTerm_add.solution
