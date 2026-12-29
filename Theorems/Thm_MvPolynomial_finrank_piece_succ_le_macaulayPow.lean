module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_HilbertFunctor
public import Definitions.Def_Nat_MacaulayPow
public import P2M.Util
public import P2M.Sol.S_MvPolynomial_finrank_piece_succ_le_macaulayPow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MvPolynomial AlgebraicGeometry.HilbertFunctor

theorem MvPolynomial.finrank_piece_succ_le_macaulayPow
    (n d : ℕ) (hd : 1 ≤ d) (K : Type) [Field K] (J : Ideal (MvPolynomial (Fin (n + 1)) K))
    (hJ : ∀ p ∈ J, ∀ i : ℕ, homogeneousComponent i p ∈ J) :
    Module.finrank K (piece J (d + 1)) ≤ Nat.macaulayPow d (Module.finrank K (piece J d)) := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_finrank_piece_succ_le_macaulayPow.solution
