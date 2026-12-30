module
public import Definitions.Def_NumberTheory_DedekindSum
public import P2M.Util
public import P2M.Sol.S_dedekindSum_add_dedekindSum
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic.LinearCombination
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem dedekindSum_add_dedekindSum (h k : ℕ) (hh : 0 < h) (hk : 0 < k) (hhk : Nat.Coprime h k) : dedekindSum h k + dedekindSum k h = ((h : ℚ) / k + (k : ℚ) / h + 1 / ((h : ℚ) * k)) / 12 - 1 / 4 := by p2m_exact_reverting @_root_.P2MW.S_dedekindSum_add_dedekindSum.solution
