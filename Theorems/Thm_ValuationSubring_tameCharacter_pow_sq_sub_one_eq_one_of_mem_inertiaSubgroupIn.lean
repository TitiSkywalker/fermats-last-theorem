module
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_GaloisRep_TameCharacter
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_tameCharacter_pow_sq_sub_one_eq_one_of_mem_inertiaSubgroupIn
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem ValuationSubring.tameCharacter_pow_sq_sub_one_eq_one_of_mem_inertiaSubgroupIn (p : ℕ) [Fact p.Prime]
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime p)
    (π : AlgebraicClosure ℚ) (hπ : π ^ (p ^ 2 - 1) = (p : AlgebraicClosure ℚ))
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hσ : σ ∈ P.inertiaSubgroupIn ℚ) :
    P.tameCharacter π σ ^ (p ^ 2 - 1) = 1 := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_tameCharacter_pow_sq_sub_one_eq_one_of_mem_inertiaSubgroupIn.solution
