module
public import Mathlib
public import Definitions.Def_CuspidalType_IsCuspidalOfType
public import P2M.Util
public import P2M.Sol.S_CuspidalType_exists_conj_torus_eq_torus_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Polynomial CuspidalType

theorem CuspidalType.exists_conj_torus_eq_torus_pow (q : ℕ) [Fact q.Prime] :
    ∃ f : GL2 q, ∀ α : (GaloisField q 2)ˣ, f * torus q α * f⁻¹ = torus q (α ^ q) := by p2m_exact_reverting @_root_.P2MW.S_CuspidalType_exists_conj_torus_eq_torus_pow.solution
