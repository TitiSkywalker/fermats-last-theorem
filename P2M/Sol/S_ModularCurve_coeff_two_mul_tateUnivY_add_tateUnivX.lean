module
public import Mathlib
public import Definitions.Def_ModularCurve_TateSlots
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_coeff_two_mul_tateUnivY_add_tateUnivX

set_option autoImplicit false

open ModularCurve

namespace TatePODE

abbrev R2 := MvPowerSeries (Fin 2) ℤ

def wt (e : Fin 2 →₀ ℕ) : ℤ := (e 0 : ℤ) - (e 1 : ℤ)

theorem wt_single (i k : ℕ) : wt (Finsupp.single 0 i + Finsupp.single 1 k) = (i : ℤ) - k := by
  simp [wt, Finsupp.add_apply]

def D (f : R2) : R2 := fun e => wt e * MvPowerSeries.coeff e f

theorem coeff_D (e : Fin 2 →₀ ℕ) (f : R2) : MvPowerSeries.coeff e (D f) = wt e * MvPowerSeries.coeff e f := rfl

theorem two_mul_choose_two (d : ℕ) : (2 : ℤ) * (d.choose 2 : ℕ) = (d : ℤ) * ((d : ℤ) - 1) := by
  induction d with
  | zero => simp
  | succ n ih =>
    rw [Nat.choose_succ_succ, Nat.choose_one_right]
    push_cast
    linear_combination ih

theorem coeff_two_mul (e : Fin 2 →₀ ℕ) (f : R2) :
    MvPowerSeries.coeff e (2 * f) = 2 * MvPowerSeries.coeff e f := by
  rw [two_mul, map_add, two_mul]

theorem two_mul_Y_add_X : 2 * tateUnivY + tateUnivX = D tateUnivX := by
  ext e
  rw [map_add, coeff_two_mul, coeff_D, tateUnivX_apply, tateUnivY_apply]
  by_cases h : e 0 = e 1
  · rw [if_pos h, if_pos h]
    simp only [wt, h, sub_self]
    ring
  · rw [if_neg h, if_neg h]
    by_cases hlt : e 1 < e 0
    · rw [if_pos hlt, if_pos hlt]
      by_cases hd : e 0 - e 1 ∣ e 1
      · rw [if_pos hd, if_pos hd]
        unfold wt
        have key := two_mul_choose_two (e 0 - e 1)
        have hcast : ((e 0 - e 1 : ℕ) : ℤ) = (e 0 : ℤ) - e 1 := Nat.cast_sub hlt.le
        rw [hcast] at key ⊢
        linear_combination key
      · rw [if_neg hd, if_neg hd]; ring
    · rw [if_neg hlt, if_neg hlt]
      have hle : e 0 ≤ e 1 := not_lt.mp hlt
      by_cases hd : e 1 - e 0 ∣ e 1
      · rw [if_pos hd, if_pos hd]
        unfold wt
        have key := two_mul_choose_two (e 1 - e 0 + 1)
        have hcast : ((e 1 - e 0 : ℕ) : ℤ) = (e 1 : ℤ) - e 0 := Nat.cast_sub hle
        push_cast at key
        rw [hcast] at key ⊢
        linear_combination (-1 : ℤ) * key
      · rw [if_neg hd, if_neg hd]; ring

end TatePODE

open TatePODE in

theorem solution
    (i k : ℕ) :
    MvPowerSeries.coeff (Finsupp.single 0 i + Finsupp.single 1 k) (2 * ModularCurve.tateUnivY + ModularCurve.tateUnivX) =
      ((i : ℤ) - k) * MvPowerSeries.coeff (Finsupp.single 0 i + Finsupp.single 1 k) ModularCurve.tateUnivX := by
  have h := congrArg (MvPowerSeries.coeff (Finsupp.single 0 i + Finsupp.single 1 k)) TatePODE.two_mul_Y_add_X
  rwa [coeff_D, wt_single] at h
