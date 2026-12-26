module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_krullDimLE_one_of_isAlgebraic_rat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.krullDimLE_one_of_isAlgebraic_rat
    {L : Type*} [Field L] [Algebra ℚ L] [Algebra.IsAlgebraic ℚ L] (A : ValuationSubring L) :
    Ring.KrullDimLE 1 A := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_krullDimLE_one_of_isAlgebraic_rat.solution
