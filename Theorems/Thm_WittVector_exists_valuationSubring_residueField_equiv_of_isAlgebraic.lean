module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_WittVector_exists_valuationSubring_residueField_equiv_of_isAlgebraic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WittVector.exists_valuationSubring_residueField_equiv_of_isAlgebraic (p : ℕ) [Fact p.Prime] (k : Type*) [Field k] [IsAlgClosed k] [CharP k p] (Ω : Type*) [Field Ω] [Algebra (WittVector p k) Ω] [FaithfulSMul (WittVector p k) Ω] [Algebra.IsAlgebraic (WittVector p k) Ω] : ∃ (V : ValuationSubring Ω) (hV : ∀ a : WittVector p k, algebraMap (WittVector p k) Ω a ∈ V) (φ : k ≃+* IsLocalRing.ResidueField V), (∀ a ∈ IsLocalRing.maximalIdeal (WittVector p k), algebraMap (WittVector p k) Ω a ∈ V.nonunits) ∧ ∀ a : WittVector p k, φ (a.coeff 0) = IsLocalRing.residue V ⟨algebraMap (WittVector p k) Ω a, hV a⟩ := by p2m_exact_reverting @_root_.P2MW.S_WittVector_exists_valuationSubring_residueField_equiv_of_isAlgebraic.solution
