module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_isPGroup_algEquiv_compositum_of_isPGroup

set_option autoImplicit false

theorem solution
    (E F L N : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Field L] [NumberField L]
    [Field N] [NumberField N]
    [Algebra E F] [Algebra E L] [Algebra E N] [Algebra F N] [Algebra L N]
    [IsScalarTower E F N] [IsScalarTower E L N] [IsGalois E F] [IsGalois E L] [IsGalois E N]
    (p : ℕ) [Fact p.Prime] (hF : IsPGroup p (F ≃ₐ[E] F)) (hL : IsPGroup p (L ≃ₐ[E] L))
    (hgen : ∀ σ : N ≃ₐ[E] N, (∀ x : F, σ (algebraMap F N x) = algebraMap F N x) →
      (∀ y : L, σ (algebraMap L N y) = algebraMap L N y) → σ = 1) :
    IsPGroup p (N ≃ₐ[E] N) := by
  intro σ
  obtain ⟨i, hi⟩ := hF (AlgEquiv.restrictNormalHom F σ)
  obtain ⟨j, hj⟩ := hL (AlgEquiv.restrictNormalHom L σ)
  refine ⟨i + j, hgen _ (fun x => ?_) (fun y => ?_)⟩
  · have h1 : AlgEquiv.restrictNormalHom F (σ ^ p ^ (i + j)) = 1 := by
      rw [map_pow, pow_add, pow_mul, hi, one_pow]
    have h2 := AlgEquiv.restrictNormal_commutes (σ ^ p ^ (i + j)) F x
    rw [← h2]
    change algebraMap F N (AlgEquiv.restrictNormalHom F (σ ^ p ^ (i + j)) x) = _
    rw [h1, AlgEquiv.one_apply]
  · have h1 : AlgEquiv.restrictNormalHom L (σ ^ p ^ (i + j)) = 1 := by
      rw [map_pow, pow_add, mul_comm, pow_mul, hj, one_pow]
    have h2 := AlgEquiv.restrictNormal_commutes (σ ^ p ^ (i + j)) L y
    rw [← h2]
    change algebraMap L N (AlgEquiv.restrictNormalHom L (σ ^ p ^ (i + j)) y) = _
    rw [h1, AlgEquiv.one_apply]

end S_NumberField_isPGroup_algEquiv_compositum_of_isPGroup
end P2MW
end

-- merged from Theorems/Thm_NumberField_isPGroup_algEquiv_compositum_of_isPGroup.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem NumberField.isPGroup_algEquiv_compositum_of_isPGroup
    (E F L N : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Field L] [NumberField L]
    [Field N] [NumberField N]
    [Algebra E F] [Algebra E L] [Algebra E N] [Algebra F N] [Algebra L N]
    [IsScalarTower E F N] [IsScalarTower E L N] [IsGalois E F] [IsGalois E L] [IsGalois E N]
    (p : ℕ) [Fact p.Prime] (hF : IsPGroup p (F ≃ₐ[E] F)) (hL : IsPGroup p (L ≃ₐ[E] L))
    (hgen : ∀ σ : N ≃ₐ[E] N, (∀ x : F, σ (algebraMap F N x) = algebraMap F N x) →
      (∀ y : L, σ (algebraMap L N y) = algebraMap L N y) → σ = 1) :
    IsPGroup p (N ≃ₐ[E] N) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_isPGroup_algEquiv_compositum_of_isPGroup.solution

end
