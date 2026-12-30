module

public import Mathlib
public import P2M.Sol.S_ValuationSubring_ringKrullDim_le_toENat_trdeg_rat_add_one
public import P2M.Util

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

end S_ValuationSubring_krullDimLE_one_of_isAlgebraic_rat
end P2MW
end

-- merged from Theorems/Thm_ValuationSubring_krullDimLE_one_of_isAlgebraic_rat.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.krullDimLE_one_of_isAlgebraic_rat
    {L : Type*} [Field L] [Algebra ℚ L] [Algebra.IsAlgebraic ℚ L] (A : ValuationSubring L) :
    Ring.KrullDimLE 1 A := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_krullDimLE_one_of_isAlgebraic_rat.solution

end
