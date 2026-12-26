module
public import Definitions.Def_CerednikDrinfeld_QMStructureOnPolarised
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_PolarisedAbelianScheme_QMStructure_iso_of_isPullback_of_isPullback_1

set_option autoImplicit false

open scoped Quaternion
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.PolarisedAbelianScheme

namespace C7QM

end C7QM

open C7QM in
theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {star : ↥Λ → ↥Λ} {β : Fin (2 * 2) → ↥Λ} {d m : ℕ}
    {S S' : Type} [CommRing S] [CommRing S'] (φ : S →+* S')
    {X : PolarisedAbelianScheme 2 d m S} {X₁ X₂ : PolarisedAbelianScheme 2 d m S'}
    {t : QMStructure Λ star β X} {t₁ : QMStructure Λ star β X₁} {t₂ : QMStructure Λ star β X₂}
    (h₁ : QMStructure.IsPullback φ t t₁) (h₂ : QMStructure.IsPullback φ t t₂) :
    QMStructure.Iso t₁ t₂ := by
  obtain ⟨gA, hg, hmul, hP, ⟨epol⟩, hact, hQ⟩ := h₁
  obtain ⟨gA', hg', hmul', hP', ⟨epol'⟩, hact', hQ'⟩ := h₂
  let e : X₁.A ≅ X₂.A := hg.isoIsPullback _ _ hg'
  have he₁ : e.hom ≫ gA' = gA := hg.isoIsPullback_hom_fst _ _ hg'
  have he₂ : e.hom ≫ X₂.f = X₁.f := hg.isoIsPullback_hom_snd _ _ hg'
  refine ⟨e, he₂, ?_, ?_, ?_, ?_, ?_⟩
  · intro T t' x y
    apply hg'.hom_ext
    · rw [Category.assoc, he₁, hmul t' x y, hmul']
      congr 2 <;> exact Subtype.ext (by simp only [Category.assoc, he₁])
    · rw [Category.assoc, he₂, (X₁.L.mul t' x y).2]
      exact ((X₂.L.mul t' _ _).2).symm
  · intro i
    apply hg'.hom_ext
    · rw [Category.assoc, he₁, hP i, hP' i]
    · rw [Category.assoc, he₂, (X₁.P i).2, (X₂.P i).2]
  · intro s
    refine ⟨⊤, TopologicalSpace.Opens.mem_top s, ?_⟩
    have E : (Scheme.Modules.pullback e.hom).obj X₂.pol ≅ X₁.pol :=
      (Scheme.Modules.pullback e.hom).mapIso epol'.symm ≪≫ (Scheme.Modules.pullbackComp e.hom gA').app X.pol ≪≫
        (Scheme.Modules.pullbackCongr he₁).app X.pol ≪≫ epol
    exact ⟨(Scheme.Modules.pullback (X₁.f ⁻¹ᵁ ⊤).ι).mapIso E⟩
  · intro x
    apply hg'.hom_ext
    · rw [Category.assoc, he₁, hact x, Category.assoc, hact' x, ← Category.assoc, he₁]
    · rw [Category.assoc, he₂, t₁.act_over x, Category.assoc, t₂.act_over x, he₂]
  · apply hg'.hom_ext
    · rw [Category.assoc, he₁, hQ, hQ']
    · rw [Category.assoc, he₂, t₁.P.2, t₂.P.2]
