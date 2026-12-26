module
public import Definitions.Def_AlgebraicGeometry_ThetaAdaptedFrame
public import Theorems.Thm_AlgebraicGeometry_ProjSpace_isPullback_map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_FramedPolarisedAbelianScheme_iso_symm

set_option autoImplicit false

attribute [local instance] MvPolynomial.gradedAlgebra

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.Polarisation
open scoped BigOperators TensorProduct

noncomputable section

namespace FramedIso31

universe u

variable {g N n : ℕ}

theorem mul_val_congr {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)
    {T : Scheme.{u}} {t₁ t₂ : T ⟶ Spec (CommRingCat.of R)} (ht : t₁ = t₂) (P₁ Q₁ : SchemeHomOver t₁ f)
    (P₂ Q₂ : SchemeHomOver t₂ f) (hP : P₁.1 = P₂.1) (hQ : Q₁.1 = Q₂.1) :
    (L.mul t₁ P₁ Q₁).1 = (L.mul t₂ P₂ Q₂).1 := by
  subst ht
  cases Subtype.ext hP
  cases Subtype.ext hQ
  rfl

noncomputable def restrictPolIso {S : Type u} [CommRing S] {A A' : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of S)}
    {f' : A' ⟶ Spec (CommRingCat.of S)} (k : A' ⟶ A) (hk : k ≫ f = f') (U : (Spec (CommRingCat.of S)).Opens)
    (M M' : A.Modules)
    (e : (Scheme.Modules.pullback (f ⁻¹ᵁ U).ι).obj M ≅ (Scheme.Modules.pullback (f ⁻¹ᵁ U).ι).obj M') :
    (Scheme.Modules.pullback (f' ⁻¹ᵁ U).ι).obj ((Scheme.Modules.pullback k).obj M) ≅
      (Scheme.Modules.pullback (f' ⁻¹ᵁ U).ι).obj ((Scheme.Modules.pullback k).obj M') := by
  have hle : f' ⁻¹ᵁ U ≤ k ⁻¹ᵁ (f ⁻¹ᵁ U) := by
    rw [← Scheme.Hom.comp_preimage, hk]
  let r := k.resLE (f ⁻¹ᵁ U) (f' ⁻¹ᵁ U) hle
  have hr : r ≫ (f ⁻¹ᵁ U).ι = (f' ⁻¹ᵁ U).ι ≫ k := Scheme.Hom.resLE_comp_ι _ _
  refine ((Scheme.Modules.pullbackComp (f' ⁻¹ᵁ U).ι k).app M) ≪≫
    (Scheme.Modules.pullbackCongr hr.symm).app M ≪≫ ((Scheme.Modules.pullbackComp r (f ⁻¹ᵁ U).ι).app M).symm ≪≫
    (Scheme.Modules.pullback r).mapIso e ≪≫ ((Scheme.Modules.pullbackComp r (f ⁻¹ᵁ U).ι).app M') ≪≫
    (Scheme.Modules.pullbackCongr hr).app M' ≪≫ ((Scheme.Modules.pullbackComp (f' ⁻¹ᵁ U).ι k).app M').symm

theorem iso_symm {S : Type u} [CommRing S] (X X' : FramedPolarisedAbelianScheme g N n S)
    (h : FramedPolarisedAbelianScheme.Iso X X') : FramedPolarisedAbelianScheme.Iso X' X := by
  obtain ⟨e, he, hproj, hmul, hP, hpol⟩ := h
  have he' : e.inv ≫ X.f = X'.f := by rw [Iso.inv_comp_eq, he]
  refine ⟨e.symm, he', ?_, ?_, ?_, ?_⟩
  · rw [Iso.symm_hom, Iso.inv_comp_eq, hproj]
  · intro T t x y
    have key := hmul t ⟨x.1 ≫ e.symm.hom, by rw [Category.assoc]; erw [he']; exact x.2⟩
      ⟨y.1 ≫ e.symm.hom, by rw [Category.assoc]; erw [he']; exact y.2⟩
    have key' : (X.L.mul t ⟨x.1 ≫ e.symm.hom, by rw [Category.assoc]; erw [he']; exact x.2⟩
        ⟨y.1 ≫ e.symm.hom, by rw [Category.assoc]; erw [he']; exact y.2⟩).1 ≫ e.hom = (X'.L.mul t x y).1 := by
      rw [key]
      apply mul_val_congr X'.L rfl <;> simp
    calc (X'.L.mul t x y).1 ≫ e.symm.hom
        = ((X.L.mul t ⟨x.1 ≫ e.symm.hom, by rw [Category.assoc]; erw [he']; exact x.2⟩
            ⟨y.1 ≫ e.symm.hom, by rw [Category.assoc]; erw [he']; exact y.2⟩).1 ≫ e.hom) ≫ e.symm.hom := by rw [key']
      _ = _ := by simp
  · intro i
    rw [Iso.symm_hom, ← hP i, Category.assoc, Iso.hom_inv_id, Category.comp_id]
  · intro p
    obtain ⟨U, hpU, ⟨eU⟩⟩ := hpol p
    refine ⟨U, hpU, ⟨?_⟩⟩
    have r := restrictPolIso e.inv he' U _ _ eU
    refine ?_ ≪≫ r.symm ≪≫ ?_
    · exact Iso.refl _
    · refine ((Scheme.Modules.pullback (X'.f ⁻¹ᵁ U).ι).mapIso ?_)
      exact ((Scheme.Modules.pullbackComp e.inv e.hom).app X'.pol) ≪≫
        (Scheme.Modules.pullbackCongr e.inv_hom_id).app X'.pol ≪≫ (Scheme.Modules.pullbackId X'.A).app X'.pol

end FramedIso31

end

theorem solution
    {g N n : ℕ} {S : Type} [CommRing S] (X X' : FramedPolarisedAbelianScheme g N n S)
    (h : FramedPolarisedAbelianScheme.Iso X X') : FramedPolarisedAbelianScheme.Iso X' X :=
  FramedIso31.iso_symm X X' h
