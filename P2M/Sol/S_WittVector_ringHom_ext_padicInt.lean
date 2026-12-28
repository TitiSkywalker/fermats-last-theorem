module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WittVector_ringHom_ext_padicInt

set_option autoImplicit false

open scoped PadicInt

universe u

namespace Ws23RingHomExt

theorem ringHom_padicInt_wittVector_eq (p : ℕ) [hp : Fact p.Prime] {R : Type u} [CommRing R] [CharP R p]
    (f g : ℤ_[p] →+* WittVector p R) : f = g := by
  refine RingHom.ext fun x => ?_
  rw [← sub_eq_zero]
  ext m

  obtain ⟨y, hy⟩ : ∃ y : ℤ_[p], y * (p : ℤ_[p]) ^ (m + 1) = x - (x.appr (m + 1) : ℤ_[p]) :=
    Ideal.mem_span_singleton'.mp (PadicInt.appr_spec (m + 1) x)
  have hx : x = (x.appr (m + 1) : ℤ_[p]) + y * (p : ℤ_[p]) ^ (m + 1) := by rw [hy]; ring

  have : f x - g x = (f y - g y) * (p : WittVector p R) ^ (m + 1) := by
    rw [hx, map_add, map_add, map_natCast, map_natCast, map_mul, map_mul, map_pow, map_pow, map_natCast,
      map_natCast]
    ring

  rw [this, WittVector.mul_pow_charP_coeff_zero _ (Nat.lt_succ_self m), WittVector.zero_coeff]

end Ws23RingHomExt

theorem solution
    (p : ℕ) [Fact p.Prime] (R : Type u) [CommRing R] [CharP R p]
    (f g : ℤ_[p] →+* WittVector p R) : f = g :=
  Ws23RingHomExt.ringHom_padicInt_wittVector_eq p f g

end S_WittVector_ringHom_ext_padicInt
end P2MW
end

-- merged from Theorems/Thm_WittVector_ringHom_ext_padicInt.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped PadicInt

universe u

theorem WittVector.ringHom_ext_padicInt
    (p : ℕ) [Fact p.Prime] (R : Type u) [CommRing R] [CharP R p]
    (f g : ℤ_[p] →+* WittVector p R) : f = g := by p2m_exact_reverting @_root_.P2MW.S_WittVector_ringHom_ext_padicInt.solution

end
