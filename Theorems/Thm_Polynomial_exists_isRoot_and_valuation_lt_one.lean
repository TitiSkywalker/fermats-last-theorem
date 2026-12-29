module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Polynomial_exists_isRoot_and_valuation_lt_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Polynomial
theorem Polynomial.exists_isRoot_and_valuation_lt_one {K : Type*} [Field K] [IsAlgClosed K] (A : ValuationSubring K) {f : Polynomial K} (h0 : A.valuation (f.coeff 0) < 1) {n : ℕ} (hn : A.valuation (f.coeff n) = 1) : ∃ r : K, f.IsRoot r ∧ A.valuation r < 1 := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_exists_isRoot_and_valuation_lt_one.solution
