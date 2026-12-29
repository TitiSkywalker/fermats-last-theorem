module
public import Mathlib
public import Definitions.Def_GaloisRep_Flat
public import Theorems.Thm_GaloisRep_mem_ratLocalizedAt_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GaloisRep_mem_ratLocalizedAt_iff_padic_norm_le_one

set_option maxHeartbeats 8000000

theorem solution
    (p : ℕ) [Fact p.Prime] (q : ℚ) :
    q ∈ GaloisRep.ratLocalizedAt p ↔ ‖(q : ℚ_[p])‖ ≤ 1 := by
  have hp : p.Prime := Fact.out
  rw [GaloisRep.mem_ratLocalizedAt_iff hp]
  rcases eq_or_ne q 0 with rfl | hq
  · simp [hp.one_lt.ne']

  rw [Padic.norm_le_one_iff_val_nonneg]

  have hval : (↑q : ℚ_[p]).valuation = padicValRat p q := by
    exact_mod_cast Padic.valuation_ratCast (p := p) q
  rw [hval]

  have hcop : Nat.Coprime q.num.natAbs q.den := q.reduced
  have hden : q.den ≠ 0 := q.den_ne_zero
  have hden0 : padicValNat p q.den = 0 ↔ ¬ p ∣ q.den := by
    simp [hden, hp.one_lt.ne']
  constructor
  · intro hnd
    rw [← hden0] at hnd
    have : padicValRat p q = padicValInt p q.num - (0:ℤ) := by
      rw [show padicValRat p q = (padicValInt p q.num : ℤ) - padicValNat p q.den from rfl, hnd]
      ring
    rw [this]; simp
  · intro h0
    intro hpden

    have hpnum : ¬ p ∣ q.num.natAbs := fun hpnum =>
      hp.one_lt.ne' (Nat.eq_one_of_dvd_coprimes hcop hpnum hpden)
    have hnum0 : padicValInt p q.num = 0 := by
      simp [padicValInt, padicValNat.eq_zero_iff, hpnum,
            Rat.num_ne_zero.mpr hq]
    have hdenpos : 1 ≤ padicValNat p q.den :=
      Nat.one_le_iff_ne_zero.mpr (fun h => (hden0.mp h) hpden)
    have : padicValRat p q < 0 := by
      rw [show padicValRat p q = (padicValInt p q.num : ℤ) - padicValNat p q.den from rfl,
          hnum0]
      omega
    linarith
