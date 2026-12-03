import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.Tactic.ENatToNat
import Mathlib
import Theorems.Thm_PadicInt_exists_eq_one_add_prime_pow_mul_pow
namespace P2MW.S_Padic_exists_eq_prime_pow_mul_one_add_prime_pow_mul_pow

open Polynomial

namespace Ws26U4

end Ws26U4

namespace Ws26U4

section IntBasic
open PadicInt

variable {p : ℕ} [hp : Fact p.Prime]

end IntBasic

end Ws26U4

namespace Ws26U4
section RatBasic
open Padic
variable {p : ℕ} [hp : Fact p.Prime]

theorem natCast_prime_ne_zero : ((p : ℚ_[p])) ≠ 0 := Nat.cast_ne_zero.mpr hp.out.ne_zero

theorem exists_norm_eq_one_and_eq_zpow_mul {x : ℚ_[p]} (hx : x ≠ 0) :
    ∃ u : ℚ_[p], ‖u‖ = 1 ∧ x = (p : ℚ_[p]) ^ x.valuation * u := by
  refine ⟨(p : ℚ_[p]) ^ (-x.valuation) * x, ?_, ?_⟩
  · rw [norm_mul, norm_p_zpow, neg_neg, norm_eq_zpow_neg_valuation hx, ← zpow_add₀
      (by exact_mod_cast hp.out.pos.ne' : ((p : ℝ)) ≠ 0), add_neg_cancel, zpow_zero]
  · rw [← mul_assoc, ← zpow_add₀ natCast_prime_ne_zero, add_neg_cancel, zpow_zero, one_mul]

end RatBasic
end Ws26U4

open Ws26U4 Padic in
theorem solution {p : ℕ} [hp : Fact p.Prime]
    (hp2 : p ≠ 2) {x : ℚ_[p]} (hx : x ≠ 0) :
    ∃ i < p, ∃ j < p, ∃ y : ℚ_[p], y ≠ 0 ∧
      x = (p : ℚ_[p]) ^ i * (1 + p : ℚ_[p]) ^ j * y ^ p := by
  obtain ⟨u, hu, hxu⟩ := exists_norm_eq_one_and_eq_zpow_mul hx
  set n : ℤ := x.valuation with hn_def
  have hu0 : u ≠ 0 := by
    intro h; rw [h, norm_zero] at hu; exact one_ne_zero hu.symm

  set uInt : ℤ_[p] := ⟨u, le_of_eq hu⟩ with huInt_def
  have huInt_norm : ‖uInt‖ = 1 := hu
  obtain ⟨j, hj, z, hz⟩ := PadicInt.exists_eq_one_add_prime_pow_mul_pow hp2 huInt_norm
  have hz_field : u = (1 + p : ℚ_[p]) ^ j * ((z : ℚ_[p])) ^ p := by
    have := congrArg (fun t : ℤ_[p] => (t : ℚ_[p])) hz
    push_cast at this
    simpa [huInt_def] using this
  have hz0 : (z : ℚ_[p]) ≠ 0 := by
    intro h
    apply hu0
    rw [hz_field, h, zero_pow hp.out.ne_zero, mul_zero]

  have hp0 : (p : ℤ) ≠ 0 := by exact_mod_cast hp.out.ne_zero
  have hppos : (0 : ℤ) < p := by exact_mod_cast hp.out.pos
  set r : ℤ := n % p with hr_def
  have hr0 : 0 ≤ r := Int.emod_nonneg n hp0
  have hrp : r < p := Int.emod_lt_of_pos n hppos
  refine ⟨r.toNat, by omega, j, hj, (p : ℚ_[p]) ^ (n / p) * (z : ℚ_[p]),
    mul_ne_zero (zpow_ne_zero _ natCast_prime_ne_zero) hz0, ?_⟩
  have hsplit : (p : ℚ_[p]) ^ n
      = (p : ℚ_[p]) ^ (r.toNat : ℕ) * ((p : ℚ_[p]) ^ (n / p)) ^ p := by
    have hn : n = (r.toNat : ℤ) + (n / p) * p := by
      rw [Int.toNat_of_nonneg hr0, hr_def, Int.emod_def]
      ring
    conv_lhs => rw [hn, zpow_add₀ natCast_prime_ne_zero, zpow_mul]
    rw [zpow_natCast, zpow_natCast]
  calc x = (p : ℚ_[p]) ^ n * u := hxu
    _ = (p : ℚ_[p]) ^ n * ((1 + p : ℚ_[p]) ^ j * ((z : ℚ_[p])) ^ p) := by rw [← hz_field]
    _ = (p : ℚ_[p]) ^ (r.toNat : ℕ) * (1 + p : ℚ_[p]) ^ j
          * ((p : ℚ_[p]) ^ (n / p) * (z : ℚ_[p])) ^ p := by
        rw [hsplit, mul_pow]
        ring
