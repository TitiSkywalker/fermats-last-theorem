module
public import Definitions.Def_AutomorphicForm_ArchWeightChar
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_exists_eq_archWeightCharReal_of_continuous
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AutomorphicForm

theorem AutomorphicForm.exists_eq_archWeightCharReal_of_continuous
    (χ : rowIsometrySubgroup₀ ℝ →* ℂˣ)
    (hχ : Continuous fun k : rowIsometrySubgroup₀ ℝ => ((χ k : ℂˣ) : ℂ)) :
    ∃ m : ℤ, χ = archWeightCharℝ m := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_exists_eq_archWeightCharReal_of_continuous.solution
