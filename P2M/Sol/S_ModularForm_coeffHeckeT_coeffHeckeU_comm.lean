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
namespace P2MW.S_ModularForm_coeffHeckeT_coeffHeckeU_comm

set_option autoImplicit false

namespace M4cP1W2

open ModularForm

theorem coeffHeckeT_coeffHeckeU_comm (k : ℤ) {p q : ℕ} (hpq : Nat.Coprime p q) (a : ℕ → ℂ) :
    coeffHeckeT k p (coeffHeckeU q a) = coeffHeckeU q (coeffHeckeT k p a) := by
  funext n
  simp only [coeffHeckeT_apply, coeffHeckeU_apply]
  have hiff : p ∣ n * q ↔ p ∣ n := hpq.dvd_mul_right
  by_cases hpn : p ∣ n
  · rw [if_pos hpn, if_pos (hiff.mpr hpn), Nat.mul_right_comm, Nat.div_mul_right_comm hpn]
  · rw [if_neg hpn, if_neg (fun h => hpn (hiff.mp h)), Nat.mul_right_comm]

end M4cP1W2

theorem solution (k : ℤ) {p q : ℕ} (hpq : Nat.Coprime p q) (a : ℕ → ℂ) : ModularForm.coeffHeckeT k p (ModularForm.coeffHeckeU q a) = ModularForm.coeffHeckeU q (ModularForm.coeffHeckeT k p a) :=
  M4cP1W2.coeffHeckeT_coeffHeckeU_comm k hpq a
