module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_RatFunc_trdeg_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

theorem RatFunc.trdeg_eq_one (K : Type u) [Field K] : Algebra.trdeg K (RatFunc K) = 1 := by p2m_exact_reverting @_root_.P2MW.S_RatFunc_trdeg_eq_one.solution
