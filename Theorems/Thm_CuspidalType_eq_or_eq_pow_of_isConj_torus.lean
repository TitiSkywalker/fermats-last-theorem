module
public import Mathlib
public import Definitions.Def_CuspidalType_IsCuspidalOfType
public import P2M.Util
public import P2M.Sol.S_CuspidalType_eq_or_eq_pow_of_isConj_torus
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Polynomial CuspidalType

theorem CuspidalType.eq_or_eq_pow_of_isConj_torus (q : ℕ) [Fact q.Prime] {α α' : (GaloisField q 2)ˣ}
    (h : IsConj (torus q α) (torus q α')) : α' = α ∨ α' = α ^ q := by p2m_exact_reverting @_root_.P2MW.S_CuspidalType_eq_or_eq_pow_of_isConj_torus.solution
