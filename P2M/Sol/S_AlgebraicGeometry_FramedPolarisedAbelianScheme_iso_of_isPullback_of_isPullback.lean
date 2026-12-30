module
public import Definitions.Def_AlgebraicGeometry_FramedPolarisedAbelianScheme
public import Mathlib
public import Theorems.Thm_AlgebraicGeometry_ProjSpace_isPullback_map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_FramedPolarisedAbelianScheme_iso_of_isPullback_of_isPullback

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

attribute [local instance] MvPolynomial.gradedAlgebra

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

theorem iso_of_isPullback_of_isPullback {S S' : Type u} [CommRing S] [CommRing S'] (φ : S →+* S')
    (X : FramedPolarisedAbelianScheme g N n S) (Y Y' : FramedPolarisedAbelianScheme g N n S')
    (h : FramedPolarisedAbelianScheme.IsPullback φ X Y) (h' : FramedPolarisedAbelianScheme.IsPullback φ X Y') :
    FramedPolarisedAbelianScheme.Iso Y Y' := by
  letI : Algebra S S' := φ.toAlgebra
  obtain ⟨gY, hg, hmul, hP, ⟨eY⟩, hproj⟩ := h
  obtain ⟨gY', hg', hmul', hP', ⟨eY'⟩, hproj'⟩ := h'

  let eh : Y.A ⟶ Y'.A := hg'.lift gY Y.f hg.w
  let ei : Y'.A ⟶ Y.A := hg.lift gY' Y'.f hg'.w
  have eh_g : eh ≫ gY' = gY := hg'.lift_fst _ _ _
  have eh_f : eh ≫ Y'.f = Y.f := hg'.lift_snd _ _ _
  have ei_g : ei ≫ gY = gY' := hg.lift_fst _ _ _
  have ei_f : ei ≫ Y.f = Y'.f := hg.lift_snd _ _ _
  let e : Y.A ≅ Y'.A :=
    { hom := eh, inv := ei,
      hom_inv_id := by
        apply hg.hom_ext
        · rw [Category.assoc, ei_g, eh_g, Category.id_comp]
        · rw [Category.assoc, ei_f, eh_f, Category.id_comp]
      inv_hom_id := by
        apply hg'.hom_ext
        · rw [Category.assoc, eh_g, ei_g, Category.id_comp]
        · rw [Category.assoc, eh_f, ei_f, Category.id_comp] }
  have ehom : e.hom = eh := rfl
  have eh_g' : e.hom ≫ gY' = gY := eh_g
  have eh_f' : e.hom ≫ Y'.f = Y.f := eh_f
  refine ⟨e, eh_f, ?_, ?_, ?_, ?_⟩
  ·
    apply (ProjSpace.isPullback_map S S' N).hom_ext
    · rw [Category.assoc, hproj', ← Category.assoc, ehom, eh_g, hproj]
    · rw [Category.assoc, Y'.frame.toProj_π, Y.frame.toProj_π, ehom, eh_f]
  · intro T t x y
    apply hg'.hom_ext
    · rw [Category.assoc, eh_g', hmul t x y, hmul']
      apply mul_val_congr X.L rfl
      · simp only [Category.assoc, eh_g']
      · simp only [Category.assoc, eh_g']
    · rw [Category.assoc, eh_f', (Y.L.mul t x y).2, (Y'.L.mul t _ _).2]
  · intro i
    apply hg'.hom_ext
    · rw [Category.assoc, ehom, eh_g, hP i, hP' i]
    · rw [Category.assoc, ehom, eh_f, (Y.P i).2, (Y'.P i).2]
  · intro p
    refine ⟨⊤, trivial, ⟨(Scheme.Modules.pullback (Y.f ⁻¹ᵁ ⊤).ι).mapIso ?_⟩⟩
    exact (Scheme.Modules.pullback e.hom).mapIso eY'.symm ≪≫ (Scheme.Modules.pullbackComp e.hom gY').app X.pol ≪≫
      (Scheme.Modules.pullbackCongr (by rw [ehom, eh_g] : e.hom ≫ gY' = gY)).app X.pol ≪≫ eY

end FramedIso31

end

theorem solution
    {g N n : ℕ} {S S' : Type} [CommRing S] [CommRing S'] (φ : S →+* S')
    (X : FramedPolarisedAbelianScheme g N n S) (Y Y' : FramedPolarisedAbelianScheme g N n S')
    (h : FramedPolarisedAbelianScheme.IsPullback φ X Y) (h' : FramedPolarisedAbelianScheme.IsPullback φ X Y') :
    FramedPolarisedAbelianScheme.Iso Y Y' :=
  FramedIso31.iso_of_isPullback_of_isPullback φ X Y Y' h h'
