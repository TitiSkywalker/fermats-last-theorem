module
public import Mathlib
public import Definitions.Def_AutomorphicForm_ConstantTerm
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_IsCuspidalFn_rightTranslate
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
open AutomorphicForm MeasureTheory
theorem AutomorphicForm.IsCuspidalFn.rightTranslate
    {Q : Type*} [MeasurableSpace Q] {G : Type*} [Group G]
    {μ : MeasureTheory.Measure Q} {u : Q → G} {f : G → ℂ}
    (hf : AutomorphicForm.IsCuspidalFn μ u f) (h : G) :
    AutomorphicForm.IsCuspidalFn μ u (fun x => f (x * h)) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_IsCuspidalFn_rightTranslate.solution
