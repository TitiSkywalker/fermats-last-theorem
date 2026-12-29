module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_WittVector_eq_or_eq_comp_frobenius_of_ringHom_galoisField_two_of_charP
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem WittVector.eq_or_eq_comp_frobenius_of_ringHom_galoisField_two_of_charP
    (p : ℕ) [Fact p.Prime] (K : Type u) [Field K] [CharP K p]
    (a b : WittVector p (GaloisField p 2) →+* K) :
    a = b ∨
      a = b.comp (WittVector.frobenius : WittVector p (GaloisField p 2) →+* WittVector p (GaloisField p 2)) := by p2m_exact_reverting @_root_.P2MW.S_WittVector_eq_or_eq_comp_frobenius_of_ringHom_galoisField_two_of_charP.solution
