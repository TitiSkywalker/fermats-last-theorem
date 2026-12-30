module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_PadicInt_ringHom_eq_ringHom_of_isNilpotent

set_option autoImplicit false

universe u

theorem solution (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B]
    (hB : IsNilpotent (p : B)) (f g : ℤ_[p] →+* B) : f = g := by
  obtain ⟨n, hn⟩ := hB
  refine RingHom.ext fun x => ?_
  have hx := PadicInt.appr_spec n x
  rw [Ideal.mem_span_singleton] at hx
  obtain ⟨y, hy⟩ := hx
  have hx' : x = (PadicInt.appr x n : ℤ_[p]) + (p : ℤ_[p]) ^ n * y := by rw [← hy]; ring
  rw [hx', map_add, map_add, map_mul, map_mul, map_pow, map_pow, map_natCast, map_natCast, map_natCast,
    map_natCast, hn, zero_mul, zero_mul]

end S_PadicInt_ringHom_eq_ringHom_of_isNilpotent
end P2MW
end

-- merged from Theorems/Thm_PadicInt_ringHom_eq_ringHom_of_isNilpotent.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem PadicInt.ringHom_eq_ringHom_of_isNilpotent (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B]
    (hB : IsNilpotent (p : B)) (f g : ℤ_[p] →+* B) : f = g := by p2m_exact_reverting @_root_.P2MW.S_PadicInt_ringHom_eq_ringHom_of_isNilpotent.solution

end
