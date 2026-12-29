module
public import Mathlib
public import Definitions.Def_ValuationSubring_ReduceAt
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_exists_pow_pow_eq_self_residueField_of_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

theorem ValuationSubring.exists_pow_pow_eq_self_residueField_of_liesOverPrime
    (A : ValuationSubring (AlgebraicClosure ℚ)) {q : ℕ} (hq : q.Prime) (hA : A.LiesOverPrime q)
    (a : IsLocalRing.ResidueField A) :
    ∃ r : ℕ, 0 < r ∧ a ^ q ^ r = a := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_pow_pow_eq_self_residueField_of_liesOverPrime.solution
