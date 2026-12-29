module
public import Mathlib
public import Definitions.Def_AutomorphicForm_HeckeEigensystem
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_satakePow_add_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open IsDedekindDomain NumberField AutomorphicForm
theorem AutomorphicForm.satakePow_add_pow {R : Type*} [CommRing R] (α β : R) :
    ∀ n : ℕ, satakePow n (α + β) (α * β) = α ^ n + β ^ n := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_satakePow_add_pow.solution
