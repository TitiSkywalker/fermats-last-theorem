module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_algebra_isAlgebraic_zmod_residueField_of_isAlgebraic_rat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ValuationSubring.algebra_isAlgebraic_zmod_residueField_of_isAlgebraic_rat
    (K : Type*) [Field K] [Algebra ℚ K] [Algebra.IsAlgebraic ℚ K]
    (A : ValuationSubring K) (p : ℕ) [Fact p.Prime]
    [Algebra (ZMod p) (IsLocalRing.ResidueField ↥A)] :
    Algebra.IsAlgebraic (ZMod p) (IsLocalRing.ResidueField ↥A) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_algebra_isAlgebraic_zmod_residueField_of_isAlgebraic_rat.solution
