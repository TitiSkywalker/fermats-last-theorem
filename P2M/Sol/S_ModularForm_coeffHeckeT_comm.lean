module
public import Mathlib.Data.Nat.GCD.Basic
public import Mathlib.Data.Complex.Basic
public import Mathlib.Algebra.Lie.OfAssociative
public import Mathlib.Algebra.Algebra.Rat
public import Definitions.Def_ModularForm_HeckeOperator
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularForm_coeffHeckeT_comm

set_option autoImplicit false

namespace M4cP1W2

open ModularForm

theorem coeffHeckeT_comm (k : ℤ) {p q : ℕ} (hpq : Nat.Coprime p q) (a : ℕ → ℂ) :
    coeffHeckeT k p (coeffHeckeT k q a) = coeffHeckeT k q (coeffHeckeT k p a) := by
  funext n
  simp only [coeffHeckeT_apply]
  have hq : q ∣ n * p ↔ q ∣ n := hpq.symm.dvd_mul_right
  have hp : p ∣ n * q ↔ p ∣ n := hpq.dvd_mul_right
  have hpq' : ∀ {m : ℕ}, p ∣ m → (q ∣ m / p ↔ p * q ∣ m) := fun h =>
    Nat.dvd_div_iff_mul_dvd h
  have hqp' : ∀ {m : ℕ}, q ∣ m → (p ∣ m / q ↔ q * p ∣ m) := fun h =>
    Nat.dvd_div_iff_mul_dvd h
  by_cases hpn : p ∣ n <;> by_cases hqn : q ∣ n
  ·
    have hpqn : p * q ∣ n := hpq.mul_dvd_of_dvd_of_dvd hpn hqn
    rw [if_pos (hq.mpr hqn), if_pos hpn, if_pos ((hpq' hpn).mpr hpqn), if_pos (hp.mpr hpn),
      if_pos hqn, if_pos ((hqp' hqn).mpr (mul_comm p q ▸ hpqn)),
      Nat.mul_right_comm, Nat.div_mul_right_comm hqn, Nat.div_mul_right_comm hpn,
      Nat.div_div_eq_div_mul, Nat.div_div_eq_div_mul, mul_comm q p]
    ring
  ·
    have h1 : ¬ q ∣ n / p := fun h => hqn (Nat.dvd_trans (Nat.dvd_mul_left q p) ((hpq' hpn).mp h))
    rw [if_neg (fun h => hqn (hq.mp h)), if_pos hpn, if_neg h1, if_pos (hp.mpr hpn), if_neg hqn,
      Nat.mul_right_comm, Nat.div_mul_right_comm hpn]
    ring
  ·
    have h1 : ¬ p ∣ n / q := fun h => hpn (Nat.dvd_trans (Nat.dvd_mul_left p q) ((hqp' hqn).mp h))
    rw [if_pos (hq.mpr hqn), if_neg hpn, if_neg (fun h => hpn (hp.mp h)), if_pos hqn, if_neg h1,
      Nat.mul_right_comm, Nat.div_mul_right_comm hqn]
    ring
  ·
    rw [if_neg (fun h => hqn (hq.mp h)), if_neg hpn, if_neg (fun h => hpn (hp.mp h)), if_neg hqn,
      Nat.mul_right_comm]

end M4cP1W2

theorem solution (k : ℤ) {p q : ℕ} (hpq : Nat.Coprime p q) (a : ℕ → ℂ) : ModularForm.coeffHeckeT k p (ModularForm.coeffHeckeT k q a) = ModularForm.coeffHeckeT k q (ModularForm.coeffHeckeT k p a) :=
  M4cP1W2.coeffHeckeT_comm k hpq a
