module
public import Mathlib
public import Definitions.Def_GaloisRep_TameCharacter
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_tameCharacter_eq_tameCharacter_of_pow_sq_sub_one_eq_of_mem_inertiaSubgroupIn
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ValuationSubring.tameCharacter_eq_tameCharacter_of_pow_sq_sub_one_eq_of_mem_inertiaSubgroupIn
    (q : ℕ) [Fact q.Prime] (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime q)
    (π π' : AlgebraicClosure ℚ) (hπ : π ^ (q ^ 2 - 1) = (q : AlgebraicClosure ℚ))
    (hπ' : π' ^ (q ^ 2 - 1) = (q : AlgebraicClosure ℚ))
    (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hτ : τ ∈ P.inertiaSubgroupIn ℚ) :
    P.tameCharacter π τ = P.tameCharacter π' τ := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_tameCharacter_eq_tameCharacter_of_pow_sq_sub_one_eq_of_mem_inertiaSubgroupIn.solution
