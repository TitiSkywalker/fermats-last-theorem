module

public import Mathlib
public import Definitions.Def_GaloisRep_Flat
public import P2M.Sol.S_HopfAlgebra_exists_cocomm_normOneTorus_generators_and_points
public import P2M.Sol.S_HopfAlgebra_exists_finite_nTorsion_quotient_of_normOneTorus_generators
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HopfAlgebra_exists_finite_cocomm_generated_normOneTorusNTorsion

open scoped TensorProduct

theorem solution
    (K : Type) [Field K] [CharZero K] (c : K) (hc : c ≠ 0) (hnsq : ¬ IsSquare c)
    (n : ℕ) [Fact n.Prime]
    (δ : AlgebraicClosure K) (hδ : δ * δ = algebraMap K (AlgebraicClosure K) c) :
    ∃ (A : Type) (_ : CommRing A) (_ : HopfAlgebra K A),
      Module.Finite K A ∧ Coalgebra.IsCocomm K A ∧
      ∃ (u v : A),
        (u ^ 2 - algebraMap K A c * v ^ 2 = 1) ∧
        (Coalgebra.comul (R := K) u = u ⊗ₜ[K] u + c • (v ⊗ₜ[K] v)) ∧
        (Coalgebra.comul (R := K) v = u ⊗ₜ[K] v + v ⊗ₜ[K] u) ∧
        (∀ f : A →ₐ[K] AlgebraicClosure K, (f u + f v * δ) ^ n = 1) ∧
        (∀ (w z : AlgebraicClosure K),
          w ^ 2 - algebraMap K (AlgebraicClosure K) c * z ^ 2 = 1 →
          (w + z * δ) ^ n = 1 →
          ∃! f : A →ₐ[K] AlgebraicClosure K, f u = w ∧ f v = z) := by
  obtain ⟨B, iCR, iHA, _hCC, u, v, hrel, hcu, hcv, hliftB⟩ :=
    HopfAlgebra.exists_cocomm_normOneTorus_generators_and_points K c hc hnsq n δ hδ
  letI := iCR; letI := iHA
  exact HopfAlgebra.exists_finite_nTorsion_quotient_of_normOneTorus_generators
    K c hc hnsq n δ hδ B u v hrel hcu hcv hliftB

end S_HopfAlgebra_exists_finite_cocomm_generated_normOneTorusNTorsion
end P2MW
end

-- merged from Theorems/Thm_HopfAlgebra_exists_finite_cocomm_generated_normOneTorusNTorsion.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct in
theorem HopfAlgebra.exists_finite_cocomm_generated_normOneTorusNTorsion
    (K : Type) [Field K] [CharZero K] (c : K) (hc : c ≠ 0) (hnsq : ¬ IsSquare c)
    (n : ℕ) [Fact n.Prime]
    (δ : AlgebraicClosure K) (hδ : δ * δ = algebraMap K (AlgebraicClosure K) c) :
    ∃ (A : Type) (_ : CommRing A) (_ : HopfAlgebra K A),
      Module.Finite K A ∧ Coalgebra.IsCocomm K A ∧
      ∃ (u v : A),
        (u ^ 2 - algebraMap K A c * v ^ 2 = 1) ∧
        (Coalgebra.comul (R := K) u = u ⊗ₜ[K] u + c • (v ⊗ₜ[K] v)) ∧
        (Coalgebra.comul (R := K) v = u ⊗ₜ[K] v + v ⊗ₜ[K] u) ∧
        (∀ f : A →ₐ[K] AlgebraicClosure K, (f u + f v * δ) ^ n = 1) ∧
        (∀ (w z : AlgebraicClosure K),
          w ^ 2 - algebraMap K (AlgebraicClosure K) c * z ^ 2 = 1 →
          (w + z * δ) ^ n = 1 →
          ∃! f : A →ₐ[K] AlgebraicClosure K, f u = w ∧ f v = z) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_finite_cocomm_generated_normOneTorusNTorsion.solution

end
