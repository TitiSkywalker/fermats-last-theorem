module
public import Definitions.Def_NumberTheory_DedekindSum
public import P2M.Util
public import P2M.Sol.S_dedekindSum_one_left
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic.LinearCombination
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem dedekindSum_one_left (k : ℕ) : dedekindSum 1 k = ((k : ℚ) - 1) * ((k : ℚ) - 2) / (12 * k) := by p2m_exact_reverting @_root_.P2MW.S_dedekindSum_one_left.solution
