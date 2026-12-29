module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_HahnSeries_isAlgClosed_rat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem HahnSeries.isAlgClosed_rat {K : Type*} [Field K] [IsAlgClosed K] :
    IsAlgClosed (HahnSeries ℚ K) := by p2m_exact_reverting @_root_.P2MW.S_HahnSeries_isAlgClosed_rat.solution
