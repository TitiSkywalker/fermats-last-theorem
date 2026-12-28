module

public import Mathlib
public import P2M.Sol.S_AlgHom_liftEquiv_symm_withConv_mul
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HopfAlgebra_exists_finiteFlat_cocomm_withConvEquiv_of_ringEquiv

set_option maxHeartbeats 8000000

open TensorProduct

theorem solution
    (R : Type) [CommRing R] (S : Type) [CommRing S] (φ : R ≃+* S)
    [Algebra R (AlgebraicClosure ℚ)] [Algebra S (AlgebraicClosure ℚ)]
    (hφ : ∀ r, algebraMap R (AlgebraicClosure ℚ) r = algebraMap S (AlgebraicClosure ℚ) (φ r))
    {N : Type} [AddCommGroup N]
    [DistribMulAction (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) N]
    (H : Type) [CommRing H] [HopfAlgebra S H]
    (hHfin : Module.Finite S H) (hHflat : Module.Flat S H)
    (hHcocomm : Coalgebra.IsCocomm S H)
    (eH : WithConv (H →ₐ[S] AlgebraicClosure ℚ) ≃ N)
    (heH_add : ∀ f g, eH (f * g) = eH f + eH g)
    (heH_act : ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
      (f g : WithConv (H →ₐ[S] AlgebraicClosure ℚ)),
      (∀ h : H, g h = σ (f h)) → eH g = σ • (eH f)) :
    ∃ (H' : Type) (_ : CommRing H') (_ : HopfAlgebra R H'),
      Module.Finite R H' ∧ Module.Flat R H' ∧ Coalgebra.IsCocomm R H' ∧
      ∃ e' : WithConv (H' →ₐ[R] AlgebraicClosure ℚ) ≃ N,
        (∀ f g, e' (f * g) = e' f + e' g) ∧
        ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
          (f g : WithConv (H' →ₐ[R] AlgebraicClosure ℚ)),
          (∀ h : H', g h = σ (f h)) → e' g = σ • (e' f) := by
  classical

  letI algSR : Algebra S R := φ.symm.toRingHom.toAlgebra
  haveI towSRK : IsScalarTower S R (AlgebraicClosure ℚ) :=
    IsScalarTower.of_algebraMap_eq (fun s => by
      show algebraMap S (AlgebraicClosure ℚ) s = algebraMap R (AlgebraicClosure ℚ) (φ.symm s)
      rw [hφ (φ.symm s), RingEquiv.apply_symm_apply])
  refine ⟨R ⊗[S] H, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩

  let ι := AlgHom.liftEquiv S R H (AlgebraicClosure ℚ)
  let ιW : WithConv (R ⊗[S] H →ₐ[R] AlgebraicClosure ℚ) ≃
           WithConv (H →ₐ[S] AlgebraicClosure ℚ) :=
    ⟨fun f => WithConv.toConv (ι.symm f.ofConv), fun g => WithConv.toConv (ι g.ofConv),
     fun f => by simp only [WithConv.ofConv_toConv, Equiv.apply_symm_apply],
     fun g => by simp only [WithConv.ofConv_toConv, Equiv.symm_apply_apply]⟩
  have hιW_ofConv : ∀ f, (ιW f).ofConv = ι.symm f.ofConv := fun f => rfl
  have hιW_fn : ∀ (f : WithConv (R ⊗[S] H →ₐ[R] AlgebraicClosure ℚ)) (h : H),
      (ιW f).ofConv h = f.ofConv (1 ⊗ₜ[S] h) := fun f h => rfl
  refine ⟨ιW.trans eH, ?_, ?_⟩
  ·
    intro f g
    simp only [Equiv.trans_apply]
    rw [show ιW (f * g) = ιW f * ιW g from
      AlgHom.liftEquiv_symm_withConv_mul S R H (AlgebraicClosure ℚ) f g]
    exact heH_add _ _
  ·
    intro σ f g hfg
    simp only [Equiv.trans_apply]
    apply heH_act σ (ιW f) (ιW g)
    intro h
    rw [hιW_fn g h, hιW_fn f h]
    exact hfg (1 ⊗ₜ[S] h)

end S_HopfAlgebra_exists_finiteFlat_cocomm_withConvEquiv_of_ringEquiv
end P2MW
end

-- merged from Theorems/Thm_HopfAlgebra_exists_finiteFlat_cocomm_withConvEquiv_of_ringEquiv.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem HopfAlgebra.exists_finiteFlat_cocomm_withConvEquiv_of_ringEquiv
    (R : Type) [CommRing R] (S : Type) [CommRing S] (φ : R ≃+* S)
    [Algebra R (AlgebraicClosure ℚ)] [Algebra S (AlgebraicClosure ℚ)]
    (hφ : ∀ r, algebraMap R (AlgebraicClosure ℚ) r = algebraMap S (AlgebraicClosure ℚ) (φ r))
    {N : Type} [AddCommGroup N]
    [DistribMulAction (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) N]
    (H : Type) [CommRing H] [HopfAlgebra S H]
    (hHfin : Module.Finite S H) (hHflat : Module.Flat S H)
    (hHcocomm : Coalgebra.IsCocomm S H)
    (eH : WithConv (H →ₐ[S] AlgebraicClosure ℚ) ≃ N)
    (heH_add : ∀ f g, eH (f * g) = eH f + eH g)
    (heH_act : ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
      (f g : WithConv (H →ₐ[S] AlgebraicClosure ℚ)),
      (∀ h : H, g h = σ (f h)) → eH g = σ • (eH f)) :
    ∃ (H' : Type) (_ : CommRing H') (_ : HopfAlgebra R H'),
      Module.Finite R H' ∧ Module.Flat R H' ∧ Coalgebra.IsCocomm R H' ∧
      ∃ e' : WithConv (H' →ₐ[R] AlgebraicClosure ℚ) ≃ N,
        (∀ f g, e' (f * g) = e' f + e' g) ∧
        ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
          (f g : WithConv (H' →ₐ[R] AlgebraicClosure ℚ)),
          (∀ h : H', g h = σ (f h)) → e' g = σ • (e' f) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_finiteFlat_cocomm_withConvEquiv_of_ringEquiv.solution

end
