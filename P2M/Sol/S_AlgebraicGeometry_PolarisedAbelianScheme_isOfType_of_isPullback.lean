module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_QMCanonicalPol
public import Definitions.Def_AlgebraicGeometry_ModulesPullbackMonoidalV2
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
public import Definitions.Def_AlgebraicGeometry_ThetaAdaptedFrame
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_pullback_dual_monoidalV2
public import Theorems.Thm_AlgebraicGeometry_Polarisation_LocIsoOnBase_pullback_of_comp_eq
public import Theorems.Thm_AlgebraicGeometry_Polarisation_LocIsoOnBase_equivalence
public import Theorems.Thm_AlgebraicGeometry_Polarisation_memKernel_iff_memKernel_comp_of_isPullback
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_PolarisedAbelianScheme_isOfType_of_isPullback

set_option autoImplicit false

attribute [local instance] MvPolynomial.gradedAlgebra

open scoped TensorProduct BigOperators
p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry CerednikDrinfeld CerednikDrinfeld.QM NeronModelInfra GoodReductionJacobian AlgebraicGeometry.Polarisation"

universe u v

noncomputable section

namespace RSBCKit

variable {S : Type u} [CommRing S] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of S)}

theorem mul_val_congr (L : RelativeGroupLaw S f) {T : Scheme.{u}} {t t' : T ⟶ Spec (CommRingCat.of S)} (h : t = t')
    (P Q : SchemeHomOver t f) (P' Q' : SchemeHomOver t' f) (hP : P.1 = P'.1) (hQ : Q.1 = Q'.1) :
    (L.mul t P Q).1 = (L.mul t' P' Q').1 := by
  subst h
  obtain ⟨P, hP0⟩ := P; obtain ⟨Q, hQ0⟩ := Q; obtain ⟨P', hP1⟩ := P'; obtain ⟨Q', hQ1⟩ := Q'
  simp only at hP hQ
  subst hP; subst hQ
  rfl

variable {S' : Type u} [CommRing S'] {A' : Scheme.{u}} {f' : A' ⟶ Spec (CommRingCat.of S')}

def pushAlong (ψ : Spec (CommRingCat.of S') ⟶ Spec (CommRingCat.of S)) (u : A' ⟶ A) (hu : u ≫ f = f' ≫ ψ)
    {T : Scheme.{u}} (t' : T ⟶ Spec (CommRingCat.of S')) (P : SchemeHomOver t' f') : SchemeHomOver (t' ≫ ψ) f :=
  ⟨P.1 ≫ u, by rw [Category.assoc, hu, ← Category.assoc, P.2]⟩

@[scoped simp] theorem pushAlong_val (ψ : Spec (CommRingCat.of S') ⟶ Spec (CommRingCat.of S)) (u : A' ⟶ A)
    (hu : u ≫ f = f' ≫ ψ) {T : Scheme.{u}} (t' : T ⟶ Spec (CommRingCat.of S')) (P : SchemeHomOver t' f') :
    (pushAlong ψ u hu t' P).1 = P.1 ≫ u := rfl

section Hom

variable (L : RelativeGroupLaw S f) (L' : RelativeGroupLaw S' f')
  (ψ : Spec (CommRingCat.of S') ⟶ Spec (CommRingCat.of S)) (u : A' ⟶ A) (hu : u ≫ f = f' ≫ ψ)
  (hom : ∀ (T : Scheme.{u}) (t' : T ⟶ Spec (CommRingCat.of S')) (P Q : SchemeHomOver t' f'),
    (L'.mul t' P Q).1 ≫ u =
      (L.mul (t' ≫ ψ)
        ⟨P.1 ≫ u, by rw [Category.assoc, hu, ← Category.assoc, P.2]⟩
        ⟨Q.1 ≫ u, by rw [Category.assoc, hu, ← Category.assoc, Q.2]⟩).1)

def pushHom {T : Scheme.{u}} (t' : T ⟶ Spec (CommRingCat.of S')) :
    letI := L'.pointGroup t'
    letI := L.pointGroup (t' ≫ ψ)
    SchemeHomOver t' f' →* SchemeHomOver (t' ≫ ψ) f :=
  letI := L'.pointGroup t'
  letI := L.pointGroup (t' ≫ ψ)
  MonoidHom.mk' (fun P => pushAlong ψ u hu t' P) (fun P Q => Subtype.ext (hom T t' P Q))

include hom in
theorem pushAlong_one {T : Scheme.{u}} (t' : T ⟶ Spec (CommRingCat.of S')) :
    pushAlong ψ u hu t' (L'.one t') = L.one (t' ≫ ψ) := by
  letI := L'.pointGroup t'
  letI := L.pointGroup (t' ≫ ψ)
  exact map_one (pushHom L L' ψ u hu hom t')

include hom in

theorem one_val_comp {T : Scheme.{u}} (t' : T ⟶ Spec (CommRingCat.of S')) :
    (L'.one t').1 ≫ u = (L.one (t' ≫ ψ)).1 :=
  congrArg Subtype.val (pushAlong_one L L' ψ u hu hom t')

end Hom

end RSBCKit
p2m_reactivate "P2MW.S_AlgebraicGeometry_PolarisedAbelianScheme_isOfType_of_isPullback.RSBCKit"

end
p2m_reactivate "P2MW.S_AlgebraicGeometry_PolarisedAbelianScheme_isOfType_of_isPullback.RSBCKit"

namespace OTBC

theorem specMap_comp' {A B C : Type} [CommRing A] [CommRing B] [CommRing C] (a : B →+* C) (b : A →+* B) :
    Spec.map (CommRingCat.ofHom a) ≫ Spec.map (CommRingCat.ofHom b) = Spec.map (CommRingCat.ofHom (a.comp b)) := by
  rw [← Spec.map_comp, ← CommRingCat.ofHom_comp]

variable {S : Type} [CommRing S] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of S)}

theorem one_val_congr (L : RelativeGroupLaw S f) {T : Scheme.{0}} {t t' : T ⟶ Spec (CommRingCat.of S)} (h : t = t') :
    (L.one t).1 = (L.one t').1 := by
  subst h; rfl

theorem memKernel_congr (L : RelativeGroupLaw S f) (𝓛 : A.Modules) {R : Type} [CommRing R]
    {t t' : Spec (CommRingCat.of R) ⟶ Spec (CommRingCat.of S)} (h : t = t')
    (x : SchemeHomOver t f) (x' : SchemeHomOver t' f) (hx : x.1 = x'.1) :
    MemKernel f L 𝓛 t x ↔ MemKernel f L 𝓛 t' x' := by
  subst h
  obtain ⟨x, hx0⟩ := x; obtain ⟨x', hx1⟩ := x'
  simp only at hx
  subst hx
  rfl

end OTBC
p2m_reactivate "P2MW.S_AlgebraicGeometry_PolarisedAbelianScheme_isOfType_of_isPullback.RSBCKit"

theorem solution
    {g d n : ℕ} (δ : Fin g → ℕ) {S S' : Type} [CommRing S] [CommRing S'] (φ : S →+* S')
    (u : PolarisedAbelianScheme g d n S) (u' : PolarisedAbelianScheme g d n S')
    (h : PolarisedAbelianScheme.IsPullback φ u u') (hu : PolarisedAbelianScheme.IsOfType δ u) :
    PolarisedAbelianScheme.IsOfType δ u' := by
  classical
  obtain ⟨gA, hg, hmul, -, ⟨epol⟩⟩ := h
  obtain ⟨S₁, _, _, hff, het, x, ⟨hx0, hxadd⟩, hdist, hK⟩ := hu
  letI algS' : Algebra S S' := φ.toAlgebra
  haveI := hff
  haveI := het
  let ι : S₁ →+* S' ⊗[S] S₁ := (Algebra.TensorProduct.includeRight (R := S) (A := S') (B := S₁)).toRingHom
  have hbase : (algebraMap S' (S' ⊗[S] S₁)).comp φ = ι.comp (algebraMap S S₁) := by
    ext s
    change algebraMap S' (S' ⊗[S] S₁) (algebraMap S S' s) =
      Algebra.TensorProduct.includeRight (R := S) (A := S') (B := S₁) (algebraMap S S₁ s)
    rw [AlgHom.commutes, ← IsScalarTower.algebraMap_apply]
  have hbase' : Spec.map (CommRingCat.ofHom ι) ≫ Spec.map (CommRingCat.ofHom (algebraMap S S₁)) =
      Spec.map (CommRingCat.ofHom (algebraMap S' (S' ⊗[S] S₁))) ≫ Spec.map (CommRingCat.ofHom φ) := by
    rw [OTBC.specMap_comp', OTBC.specMap_comp', hbase]

  let x' : PolarisedAbelianScheme.typeGroup δ →
      SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap S' (S' ⊗[S] S₁)))) u'.f := fun hh =>
    ⟨hg.lift (Spec.map (CommRingCat.ofHom ι) ≫ (x hh).1) (Spec.map (CommRingCat.ofHom (algebraMap S' (S' ⊗[S] S₁))))
      (by rw [Category.assoc, (x hh).2, hbase']), hg.lift_snd _ _ _⟩
  have hx'g : ∀ hh, (x' hh).1 ≫ gA = Spec.map (CommRingCat.ofHom ι) ≫ (x hh).1 := fun hh => hg.lift_fst _ _ _
  have hom : ∀ (T : Scheme.{0}) (t' : T ⟶ Spec (CommRingCat.of S')) (P Q : SchemeHomOver t' u'.f),
      (u'.L.mul t' P Q).1 ≫ gA =
        (u.L.mul (t' ≫ Spec.map (CommRingCat.ofHom φ))
          ⟨P.1 ≫ gA, by rw [Category.assoc, hg.w, ← Category.assoc, P.2]⟩
          ⟨Q.1 ≫ gA, by rw [Category.assoc, hg.w, ← Category.assoc, Q.2]⟩).1 := fun T t' P Q => hmul t' P Q
  refine ⟨S' ⊗[S] S₁, inferInstance, inferInstance, inferInstance, inferInstance, x', ⟨?_, ?_⟩, ?_, ?_⟩
  ·
    apply Subtype.ext
    apply hg.hom_ext
    · rw [hx'g, hx0, RSBCKit.one_val_comp u.L u'.L (Spec.map (CommRingCat.ofHom φ)) gA hg.w hom]
      have := congrArg Subtype.val (u.L.one_natural (Spec.map (CommRingCat.ofHom (algebraMap S S₁)))
        (Spec.map (CommRingCat.ofHom ι) ≫ Spec.map (CommRingCat.ofHom (algebraMap S S₁))) (Spec.map (CommRingCat.ofHom ι)) rfl)
      rw [GoodReductionJacobian.schemeHomOverComp_coe] at this
      rw [this]
      exact OTBC.one_val_congr u.L hbase'
    · rw [(x' 0).2, (u'.L.one _).2]
  ·
    intro hh hh'
    apply Subtype.ext
    apply hg.hom_ext
    · rw [hx'g, hxadd, hom]
      have := congrArg Subtype.val (u.L.mul_natural (Spec.map (CommRingCat.ofHom (algebraMap S S₁)))
        (Spec.map (CommRingCat.ofHom ι) ≫ Spec.map (CommRingCat.ofHom (algebraMap S S₁))) (Spec.map (CommRingCat.ofHom ι)) rfl
        (x hh) (x hh'))
      rw [GoodReductionJacobian.schemeHomOverComp_coe] at this
      rw [this]
      exact RSBCKit.mul_val_congr u.L hbase' _ _ _ _
        (by rw [GoodReductionJacobian.schemeHomOverComp_coe]; exact (hx'g hh).symm)
        (by rw [GoodReductionJacobian.schemeHomOverComp_coe]; exact (hx'g hh').symm)
    · rw [(x' _).2, (u'.L.mul _ _ _).2]
  ·
    intro k _ _ sk hh hh' heq
    apply hdist k (sk.comp ι) hh hh'
    have := congrArg (· ≫ gA) heq
    simp only [Category.assoc, hx'g] at this
    rw [← OTBC.specMap_comp', Category.assoc, Category.assoc]
    exact this
  ·
    intro R _ _ y
    letI algS₁R : Algebra S₁ R := ((algebraMap (S' ⊗[S] S₁) R).comp ι).toAlgebra
    have hMK := AlgebraicGeometry.Polarisation.memKernel_iff_memKernel_comp_of_isPullback φ hg u.L u'.L
      (fun t' P Q => hmul t' P Q) u.pol u.pol_isInvertible u'.pol epol _ y
    have ht : Spec.map (CommRingCat.ofHom ((algebraMap (S' ⊗[S] S₁) R).comp (algebraMap S' (S' ⊗[S] S₁)))) ≫
        Spec.map (CommRingCat.ofHom φ) =
        Spec.map (CommRingCat.ofHom ((algebraMap S₁ R).comp (algebraMap S S₁))) := by
      rw [OTBC.specMap_comp']
      congr 2
      change ((algebraMap (S' ⊗[S] S₁) R).comp (algebraMap S' (S' ⊗[S] S₁))).comp φ =
        ((algebraMap (S' ⊗[S] S₁) R).comp ι).comp (algebraMap S S₁)
      rw [RingHom.comp_assoc, RingHom.comp_assoc, hbase]
    rw [hMK, OTBC.memKernel_congr u.L u.pol ht _ ⟨y.1 ≫ gA, by rw [Category.assoc, hg.w, ← Category.assoc, y.2, ht]⟩ rfl,
      hK R ⟨y.1 ≫ gA, _⟩]
    refine exists_congr fun m => exists_congr fun r => and_congr_right fun _ => forall_congr' fun j =>
      exists_congr fun hh => ?_
    constructor
    · intro H
      apply hg.hom_ext
      · rw [Category.assoc, H, Category.assoc, hx'g, ← Category.assoc, OTBC.specMap_comp']
      · rw [Category.assoc, y.2, Category.assoc, (x' hh).2, OTBC.specMap_comp', OTBC.specMap_comp']
    · intro H
      have := congrArg (· ≫ gA) H
      simp only [Category.assoc, hx'g] at this
      rw [this, ← Category.assoc, OTBC.specMap_comp']
