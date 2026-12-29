module
public import Mathlib
public import Theorems.Thm_SubtractionMonoid_exists_zsmul_eq_of_forall_prime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_SubtractionMonoid_exists_zsmul_eq_of_forall_prime_nsmul

set_option Elab.async false
set_option Elab.async true

theorem solution {A : Type*} [SubtractionMonoid A]
    (h : ∀ p : ℕ, p.Prime → ∀ x : A, ∃ y : A, p • y = x) :
    ∀ n : ℤ, n ≠ 0 → ∀ x : A, ∃ y : A, n • y = x :=
  SubtractionMonoid.exists_zsmul_eq_of_forall_prime (fun p hp x =>
    (h p hp x).imp fun y hy => by rw [natCast_zsmul]; exact hy)

