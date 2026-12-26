module
public import Mathlib
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_exists_algEquiv_smul_eq_of_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Pointwise
theorem ValuationSubring.exists_algEquiv_smul_eq_of_liesOverPrime {q : ℕ} (hq : q.Prime) (A A₀ : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime q) (hA₀ : A₀.LiesOverPrime q) : ∃ g : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ), g • A = A₀ := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_algEquiv_smul_eq_of_liesOverPrime.solution
