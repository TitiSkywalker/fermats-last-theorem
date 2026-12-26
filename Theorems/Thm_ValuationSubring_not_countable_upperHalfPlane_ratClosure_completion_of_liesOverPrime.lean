module
public import Definitions.Def_CerednikDrinfeld_DrinfeldUpperHalfPlane
public import Definitions.Def_ValuationSubring_CompletionRatClosure
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_not_countable_upperHalfPlane_ratClosure_completion_of_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open ValuationSubring hiding exists_two_closed_subfields_completion_inf_eq_ratClosure_of_liesOverPrime open CerednikDrinfeld

theorem ValuationSubring.not_countable_upperHalfPlane_ratClosure_completion_of_liesOverPrime
    (r : ℕ) [Fact r.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime r) :
    ¬ (Omega.upperHalfPlane ↥(ratClosure A) A.valuation.Completion).Countable := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_not_countable_upperHalfPlane_ratClosure_completion_of_liesOverPrime.solution
