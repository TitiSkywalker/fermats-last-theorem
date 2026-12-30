module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_PadicInt_toZModPow_two_pow_eq_one_of_toZMod_eq_one

open Polynomial

namespace Ws26U4

theorem exists_one_add_pow_eq_cubic {R : Type*} [CommRing R] (x : R) (n : ℕ) :
    ∃ d : R, (1 + x) ^ n = 1 + n * x + (n.choose 2 : R) * x ^ 2 + x ^ 3 * d := by
  induction n with
  | zero => exact ⟨0, by simp⟩
  | succ n ih =>
    obtain ⟨d, hd⟩ := ih
    refine ⟨(n.choose 2 : R) + d + x * d, ?_⟩
    rw [pow_succ, hd, Nat.choose_succ_succ, Nat.choose_one_right]
    push_cast
    ring

theorem exists_one_add_pow_eq_quadratic {R : Type*} [CommRing R] (x : R) (n : ℕ) :
    ∃ c : R, (1 + x) ^ n = 1 + n * x + x ^ 2 * c := by
  obtain ⟨d, hd⟩ := exists_one_add_pow_eq_cubic x n
  exact ⟨(n.choose 2 : R) + x * d, by rw [hd]; ring⟩

end Ws26U4

namespace Ws26U4

section IntBasic
open PadicInt

variable {p : ℕ} [hp : Fact p.Prime]

theorem toZModPow_natCast_self_pow (n : ℕ) : toZModPow n ((p : ℤ_[p]) ^ n) = 0 := by
  rw [map_pow, map_natCast, ← Nat.cast_pow, ZMod.natCast_self]

theorem exists_eq_one_add_prime_mul_of_toZMod_eq_one {z : ℤ_[p]} (hz : toZMod z = 1) :
    ∃ b : ℤ_[p], z = 1 + p * b := by
  have hker : z - 1 ∈ RingHom.ker (toZMod (p := p)) := by
    rw [RingHom.mem_ker, map_sub, hz, map_one, sub_self]
  rw [ker_toZMod, maximalIdeal_eq_span_p, Ideal.mem_span_singleton] at hker
  obtain ⟨b, hb⟩ := hker
  exact ⟨b, by rw [← hb]; ring⟩

end IntBasic

end Ws26U4

open Ws26U4 PadicInt in
theorem solution {p : ℕ} [hp : Fact p.Prime]
    {z : ℤ_[p]} (hz : PadicInt.toZMod z = 1) :
    PadicInt.toZModPow 2 (z ^ p) = 1 := by
  obtain ⟨b, rfl⟩ := exists_eq_one_add_prime_mul_of_toZMod_eq_one hz
  obtain ⟨c, hc⟩ := exists_one_add_pow_eq_quadratic ((p : ℤ_[p]) * b) p
  have h : (1 + (p : ℤ_[p]) * b) ^ p = 1 + (p : ℤ_[p]) ^ 2 * (b + b ^ 2 * c) := by
    rw [hc]; ring
  rw [h, map_add, map_one, map_mul, toZModPow_natCast_self_pow, zero_mul, add_zero]

end S_PadicInt_toZModPow_two_pow_eq_one_of_toZMod_eq_one
end P2MW
end

-- merged from Theorems/Thm_PadicInt_toZModPow_two_pow_eq_one_of_toZMod_eq_one.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem PadicInt.toZModPow_two_pow_eq_one_of_toZMod_eq_one {p : ℕ} [hp : Fact p.Prime]
    {z : ℤ_[p]} (hz : PadicInt.toZMod z = 1) :
    PadicInt.toZModPow 2 (z ^ p) = 1 := by p2m_exact_reverting @_root_.P2MW.S_PadicInt_toZModPow_two_pow_eq_one_of_toZMod_eq_one.solution

end
