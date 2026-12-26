module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_ringKrullDim_le_toENat_trdeg_rat_add_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.ringKrullDim_le_toENat_trdeg_rat_add_one
    {L : Type*} [Field L] [Algebra ℚ L] (A : ValuationSubring L) :
    ringKrullDim A ≤ (Cardinal.toENat (Algebra.trdeg ℚ L) : WithBot ℕ∞) + 1 := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_ringKrullDim_le_toENat_trdeg_rat_add_one.solution
