module
public import Definitions.Def_GaloisRep_TameCharacter
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_EllipticCurve_FrobeniusTrace
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_tameCharacter_conj_of_isFrobeniusAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.tameCharacter_conj_of_isFrobeniusAt
    (P : ValuationSubring (AlgebraicClosure ℚ)) (π : AlgebraicClosure ℚ) {m p : ℕ} (hm : 0 < m)
    (hπ : π ^ m = p) {φ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ} (hφ : P.IsFrobeniusAt φ p)
    (hσ : σ ∈ P.inertiaSubgroupIn ℚ) :
    P.tameCharacter π (φ * σ * φ⁻¹) = P.tameCharacter π σ ^ p := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_tameCharacter_conj_of_isFrobeniusAt.solution
