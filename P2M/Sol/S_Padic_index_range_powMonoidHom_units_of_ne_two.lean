module

public import Mathlib
public import Theorems.Thm_Padic_exists_eq_prime_pow_mul_one_add_prime_pow_mul_pow
public import Theorems.Thm_Padic_dvd_of_prime_zpow_mul_one_add_prime_zpow_eq_pow
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Padic_index_range_powMonoidHom_units_of_ne_two

open Polynomial

namespace Ws26U4

end Ws26U4

namespace Ws26U4

section IntBasic
open PadicInt

variable {p : ℕ} [hp : Fact p.Prime]

theorem toZMod_natCast_self : toZMod (p : ℤ_[p]) = 0 := by
  rw [map_natCast, ZMod.natCast_self]

theorem norm_eq_one_of_toZMod_ne_zero {z : ℤ_[p]} (hz : toZMod z ≠ 0) : ‖z‖ = 1 := by
  rcases lt_or_eq_of_le (norm_le_one z) with h | h
  · exfalso
    apply hz
    rw [← RingHom.mem_ker, ker_toZMod, IsLocalRing.mem_maximalIdeal, mem_nonunits]
    exact h
  · exact h

theorem norm_eq_one_of_toZMod_eq_one {z : ℤ_[p]} (hz : toZMod z = 1) : ‖z‖ = 1 :=
  norm_eq_one_of_toZMod_ne_zero (by rw [hz]; exact one_ne_zero)

theorem toZMod_one_add_prime : toZMod (1 + p : ℤ_[p]) = 1 := by
  rw [map_add, map_one, toZMod_natCast_self, add_zero]

end IntBasic

end Ws26U4

namespace Ws26U4
section RatBasic
open Padic
variable {p : ℕ} [hp : Fact p.Prime]

theorem natCast_prime_ne_zero : ((p : ℚ_[p])) ≠ 0 := Nat.cast_ne_zero.mpr hp.out.ne_zero

theorem coe_one_add_prime : ((1 + p : ℤ_[p]) : ℚ_[p]) = 1 + p := by push_cast; rfl

theorem norm_one_add_prime : ‖(1 + p : ℚ_[p])‖ = 1 := by
  rw [← coe_one_add_prime]
  exact norm_eq_one_of_toZMod_eq_one toZMod_one_add_prime

theorem one_add_prime_ne_zero : (1 + p : ℚ_[p]) ≠ 0 := by
  intro h
  have h1 := norm_one_add_prime (p := p)
  rw [h, norm_zero] at h1
  exact zero_ne_one h1

end RatBasic
end Ws26U4

namespace Ws26U4
section Count
open Padic
variable {p : ℕ} [hp : Fact p.Prime]

noncomputable def primeUnit (p : ℕ) [Fact p.Prime] : (ℚ_[p])ˣ :=
  Units.mk0 (p : ℚ_[p]) natCast_prime_ne_zero

noncomputable def oneAddPrimeUnit (p : ℕ) [Fact p.Prime] : (ℚ_[p])ˣ :=
  Units.mk0 (1 + p : ℚ_[p]) one_add_prime_ne_zero

theorem mem_range_powMonoidHom_iff (w : (ℚ_[p])ˣ) :
    w ∈ (powMonoidHom p : (ℚ_[p])ˣ →* (ℚ_[p])ˣ).range
      ↔ ∃ y : ℚ_[p], y ≠ 0 ∧ y ^ p = (w : ℚ_[p]) := by
  constructor
  · rintro ⟨v, hv⟩
    refine ⟨(v : ℚ_[p]), v.ne_zero, ?_⟩
    rw [← Units.val_pow_eq_pow_val]
    exact congrArg Units.val hv
  · rintro ⟨y, hy0, hy⟩
    refine ⟨Units.mk0 y hy0, Units.ext ?_⟩
    rw [powMonoidHom_apply, Units.val_pow_eq_pow_val, Units.val_mk0, hy]

noncomputable def kummerEnum (ij : Fin p × Fin p) :
    (ℚ_[p])ˣ ⧸ (powMonoidHom p : (ℚ_[p])ˣ →* (ℚ_[p])ˣ).range :=
  ((primeUnit p ^ (ij.1 : ℕ) * oneAddPrimeUnit p ^ (ij.2 : ℕ) : (ℚ_[p])ˣ) :
    (ℚ_[p])ˣ ⧸ (powMonoidHom p : (ℚ_[p])ˣ →* (ℚ_[p])ˣ).range)

theorem val_primeUnit_pow_mul_oneAddPrimeUnit_pow (i j : ℕ) :
    ((primeUnit p ^ i * oneAddPrimeUnit p ^ j : (ℚ_[p])ˣ) : ℚ_[p])
      = (p : ℚ_[p]) ^ i * (1 + p : ℚ_[p]) ^ j := by
  rw [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
  simp [primeUnit, oneAddPrimeUnit]

theorem kummerEnum_injective : Function.Injective (kummerEnum (p := p)) := by
  intro ij₁ ij₂ h
  rw [kummerEnum, kummerEnum, QuotientGroup.eq, mem_range_powMonoidHom_iff] at h
  obtain ⟨y, hy0, hy⟩ := h
  have hrel : (p : ℚ_[p]) ^ (((ij₂.1 : ℕ) : ℤ) - ((ij₁.1 : ℕ) : ℤ))
      * (1 + p : ℚ_[p]) ^ (((ij₂.2 : ℕ) : ℤ) - ((ij₁.2 : ℕ) : ℤ)) = y ^ p := by
    rw [hy, Units.val_mul, Units.val_inv_eq_inv_val, val_primeUnit_pow_mul_oneAddPrimeUnit_pow,
      val_primeUnit_pow_mul_oneAddPrimeUnit_pow, zpow_sub₀ natCast_prime_ne_zero,
      zpow_sub₀ one_add_prime_ne_zero, zpow_natCast, zpow_natCast, zpow_natCast, zpow_natCast,
      mul_inv, div_eq_mul_inv, div_eq_mul_inv]
    ring
  obtain ⟨hi, hj⟩ := Padic.dvd_of_prime_zpow_mul_one_add_prime_zpow_eq_pow hrel
  have hi1 : (ij₁.1 : ℕ) < p := ij₁.1.isLt
  have hi2 : (ij₂.1 : ℕ) < p := ij₂.1.isLt
  have hj1 : (ij₁.2 : ℕ) < p := ij₁.2.isLt
  have hj2 : (ij₂.2 : ℕ) < p := ij₂.2.isLt
  have hi0 := Int.eq_zero_of_abs_lt_dvd hi (abs_sub_lt_iff.mpr ⟨by omega, by omega⟩)
  have hj0 := Int.eq_zero_of_abs_lt_dvd hj (abs_sub_lt_iff.mpr ⟨by omega, by omega⟩)
  have h1 : ij₁.1 = ij₂.1 := Fin.ext (by omega)
  have h2 : ij₁.2 = ij₂.2 := Fin.ext (by omega)
  exact Prod.ext h1 h2

theorem kummerEnum_surjective (hp2 : p ≠ 2) : Function.Surjective (kummerEnum (p := p)) := by
  intro c
  obtain ⟨w, rfl⟩ := QuotientGroup.mk_surjective c
  obtain ⟨i, hi, j, hj, y, hy0, hy⟩ :=
    Padic.exists_eq_prime_pow_mul_one_add_prime_pow_mul_pow hp2 w.ne_zero
  refine ⟨(⟨i, hi⟩, ⟨j, hj⟩), ?_⟩
  rw [kummerEnum, QuotientGroup.eq, mem_range_powMonoidHom_iff]
  refine ⟨y, hy0, ?_⟩
  rw [Units.val_mul, Units.val_inv_eq_inv_val, val_primeUnit_pow_mul_oneAddPrimeUnit_pow, hy,
    ← mul_assoc, inv_mul_cancel₀ (mul_ne_zero (pow_ne_zero _ natCast_prime_ne_zero)
      (pow_ne_zero _ one_add_prime_ne_zero)), one_mul]

end Count
end Ws26U4

open Ws26U4 in
theorem solution {p : ℕ} [hp : Fact p.Prime] (hp2 : p ≠ 2) :
    ((powMonoidHom p : (ℚ_[p])ˣ →* (ℚ_[p])ˣ).range).index = p ^ 2 := by
  have hbij : Function.Bijective (kummerEnum (p := p)) :=
    ⟨kummerEnum_injective, kummerEnum_surjective hp2⟩
  rw [Subgroup.index_eq_card, ← Nat.card_eq_of_bijective _ hbij, Nat.card_prod, Nat.card_fin,
    pow_two]

end S_Padic_index_range_powMonoidHom_units_of_ne_two
end P2MW
end

-- merged from Theorems/Thm_Padic_index_range_powMonoidHom_units_of_ne_two.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Padic.index_range_powMonoidHom_units_of_ne_two {p : ℕ} [hp : Fact p.Prime] (hp2 : p ≠ 2) :
    ((powMonoidHom p : (ℚ_[p])ˣ →* (ℚ_[p])ˣ).range).index = p ^ 2 := by p2m_exact_reverting @_root_.P2MW.S_Padic_index_range_powMonoidHom_units_of_ne_two.solution

end
