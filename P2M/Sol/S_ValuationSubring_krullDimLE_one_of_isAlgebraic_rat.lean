module
public import Mathlib
public import Theorems.Thm_ValuationSubring_ringKrullDim_le_toENat_trdeg_rat_add_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_krullDimLE_one_of_isAlgebraic_rat

theorem solution
    {L : Type*} [Field L] [Algebra ℚ L] [Algebra.IsAlgebraic ℚ L] (A : ValuationSubring L) :
    Ring.KrullDimLE 1 A := by
  rw [Ring.krullDimLE_iff]
  have h := ValuationSubring.ringKrullDim_le_toENat_trdeg_rat_add_one A
  rw [trdeg_eq_zero, map_zero] at h
  exact h
