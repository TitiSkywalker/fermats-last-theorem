module
public import Definitions.Def_CerednikDrinfeld_DrinfeldHolomorphic
public import Definitions.Def_CerednikDrinfeld_MumfordVertexType
public import Definitions.Def_ValuationSubring_CompletionRatClosure
public import Definitions.Def_FLTPrelim_Ramification
public import Theorems.Thm_ValuationSubring_isCompact_ratClosure_inter_closedBall_of_liesOverPrime
public import Theorems.Thm_ValuationSubring_valuation_completion_ratClosure_natCast_pos_and_lt_one_and_rankOne_of_liesOverPrime
public import Theorems.Thm_ValuationSubring_isAlgClosed_completion_of_liesOverPrime
public import Theorems.Thm_CerednikDrinfeld_Omega_isDomain_holRing
public import P2M.Sol.S_CerednikDrinfeld_Omega_gaussNorm_add_eq_max_of_separated_poles
public import Theorems.Thm_CerednikDrinfeld_Omega_affinoid_nonempty_of_exists_finset_cover
public import Theorems.Thm_CerednikDrinfeld_Omega_exists_forall_v_sub_lt_imp_ne_zero_of_mem_holOn
public import Theorems.Thm_CerednikDrinfeld_Omega_exists_pseudoUniformizer_isExhausted_of_isCompact
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_Omega_isDomain_holRing_of_liesOverPrime

set_option autoImplicit false

open CerednikDrinfeld.Omega ValuationSubring

theorem solution
    (r : ℕ) [Fact r.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime r)
    (ϖ : PseudoUniformizer ↥(ratClosure A) A.valuation.Completion) :
    IsDomain ↥(holRing ϖ) := by
  haveI : IsAlgClosed A.valuation.Completion :=
    ValuationSubring.isAlgClosed_completion_of_liesOverPrime r (Fact.out) A hA
  have hrk : ∀ x y : A.valuation.Completion, Valued.v x < 1 → y ≠ 0 → ∃ n : ℕ, Valued.v x ^ n ≤ Valued.v y :=
    (ValuationSubring.valuation_completion_ratClosure_natCast_pos_and_lt_one_and_rankOne_of_liesOverPrime r A hA).2.2
  obtain ⟨ϖ', hϖ', hex, hfin⟩ :=
    exists_pseudoUniformizer_isExhausted_of_isCompact (↥(ratClosure A)) A.valuation.Completion
      (ValuationSubring.isCompact_ratClosure_inter_closedBall_of_liesOverPrime r A hA) ϖ.ϖ ϖ.pos ϖ.lt_one hrk

  rcases ϖ with ⟨w, hw0, hw1, hws⟩
  rcases ϖ' with ⟨w', hw0', hw1', hws'⟩
  dsimp only at hϖ'
  subst hϖ'
  exact isDomain_holRing (↥(ratClosure A)) A.valuation.Completion _ hrk hex hfin
