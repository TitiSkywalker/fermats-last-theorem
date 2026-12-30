module
public import Definitions.Def_NumberTheory_DedekindSum
public import Mathlib.Data.Int.ModEq
public import P2M.Util
public import P2M.Sol.S_dedekindSum_of_mul_modEq_one
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic.LinearCombination
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem dedekindSum_of_mul_modEq_one (h h' k : ℕ) (hinv : Nat.ModEq k (h * h') 1) : dedekindSum h' k = dedekindSum h k := by p2m_exact_reverting @_root_.P2MW.S_dedekindSum_of_mul_modEq_one.solution
