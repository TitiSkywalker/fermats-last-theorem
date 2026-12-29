module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_QMCanonicalPol
public import Definitions.Def_AlgebraicGeometry_ModulesPullbackMonoidalV2
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_pullback_dual_monoidalV2
public import Theorems.Thm_AlgebraicGeometry_Polarisation_LocIsoOnBase_pullback_of_comp_eq
public import Theorems.Thm_AlgebraicGeometry_Polarisation_LocIsoOnBase_equivalence
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_geomFibreH0Finrank_comp_eq_of_isPullback_of_iso
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_nonempty_iso_of_nonempty_pullback_iso_of_isDiscreteValuationRing
public import Theorems.Thm_AlgebraicGeometry_Polarisation_locIsoOnBase_iff_nonempty_iso_of_field
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_tensor_monoidalV2
public import Theorems.Thm_GoodReductionJacobian_AbelianSchemePropertyBundle_geometricallyIntegral
public import Theorems.Thm_GoodReductionJacobian_AbelianSchemePropertyBundle_baseChange_of_field
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_rosatiCompatible_of_rosatiCompatible_generic_of_isDiscreteValuationRing
attribute [-simp] AlgebraicGeometry.Scheme.Modules.tensorSections_zero_right AlgebraicGeometry.Scheme.Modules.map_unitSection AlgebraicGeometry.Scheme.Modules.tensorSectionsBilin_apply AlgebraicGeometry.Scheme.Modules.tensorPowSection_zero AlgebraicGeometry.Scheme.Modules.tensorSections_zero_left AlgebraicGeometry.Scheme.Modules.tensorPow_zero AlgebraicGeometry.Scheme.Modules.tensorPow_succ AlgebraicGeometry.Scheme.Modules.pullbackLocalSection_neg AlgebraicGeometry.Scheme.Modules.pullbackLocalSection_zero AlgebraicGeometry.Scheme.Modules.pullbackLocalSection_sub AlgebraicGeometry.Scheme.Modules.pullbackLocalSection_add RegularLocalRingQuotientAscent.dualNumberFst_apply AlgebraicGeometry.schemeFibreEndo_snd AlgebraicGeometry.schemeFibreEndo_fst

open scoped TensorProduct
p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry CerednikDrinfeld CerednikDrinfeld.QM NeronModelInfra GoodReductionJacobian AlgebraicGeometry.Polarisation"

universe u v

noncomputable section

namespace P2mKcCanonPolBCSol

theorem isPullback_of_lift {C : Type*} [Category C] {A A' B B' T T₁ : C} {f : A ⟶ B} {f' : A' ⟶ B'} {gA : A' ⟶ A}
    {b : B' ⟶ B} (hg : IsPullback gA f' f b) (ι'' : T ⟶ B') (ι₁ : T₁ ⟶ B) (j : T ⟶ T₁) (hbase : ι'' ≫ b = j ≫ ι₁)
    [HasPullback f' ι''] [HasPullback f ι₁]
    (u₁ : pullback f' ι'' ⟶ pullback f ι₁) (h1 : u₁ ≫ pullback.fst f ι₁ = pullback.fst f' ι'' ≫ gA)
    (h2 : u₁ ≫ pullback.snd f ι₁ = pullback.snd f' ι'' ≫ j) :
    IsPullback u₁ (pullback.snd f' ι'') (pullback.snd f ι₁) j := by
  have big := (IsPullback.of_hasPullback f' ι'').paste_horiz hg
  rw [← h1, hbase] at big
  exact IsPullback.of_right big h2 (IsPullback.of_hasPullback f ι₁)

variable {S : Type u} [CommRing S] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of S)}

theorem mul_val_congr (L : RelativeGroupLaw S f) {T : Scheme.{u}} {t t' : T ⟶ Spec (CommRingCat.of S)} (h : t = t')
    (P Q : SchemeHomOver t f) (P' Q' : SchemeHomOver t' f) (hP : P.1 = P'.1) (hQ : Q.1 = Q'.1) :
    (L.mul t P Q).1 = (L.mul t' P' Q').1 := by
  subst h
  obtain ⟨P, hP0⟩ := P; obtain ⟨Q, hQ0⟩ := Q; obtain ⟨P', hP1⟩ := P'; obtain ⟨Q', hQ1⟩ := Q'
  simp only at hP hQ
  subst hP; subst hQ
  rfl

theorem locIsoOnBase_of_iso {R : Type u} [CommRing R] {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of R))
    {M M' : X.Modules} (e : M ≅ M') : LocIsoOnBase g M M' :=
  fun _ => ⟨⊤, trivial, ⟨(Scheme.Modules.pullback (g ⁻¹ᵁ ⊤).ι).mapIso e⟩⟩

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

include hom in

theorem addMor_comp :
    addMor f' L' ≫ u = pullback.map f' f' f f u u ψ hu.symm hu.symm ≫ addMor f L := by
  have lhs := hom _ (pullback.fst f' f' ≫ f') ⟨pullback.fst f' f', rfl⟩ ⟨pullback.snd f' f', pullback.condition.symm⟩
  have rhs := congrArg Subtype.val
    (L.mul_natural (pullback.fst f f ≫ f) (pullback.map f' f' f f u u ψ hu.symm hu.symm ≫ pullback.fst f f ≫ f)
      (pullback.map f' f' f f u u ψ hu.symm hu.symm) rfl ⟨pullback.fst f f, rfl⟩ ⟨pullback.snd f f, pullback.condition.symm⟩)
  simp only [GoodReductionJacobian.schemeHomOverComp_coe] at rhs
  rw [addMor, addMor, lhs, rhs]
  refine mul_val_congr L ?_ _ _ _ _ ?_ ?_
  · simp only [Category.assoc, pullback.lift_fst_assoc, hu]
  · simp only [GoodReductionJacobian.schemeHomOverComp_coe, pullback.lift_fst]
  · simp only [GoodReductionJacobian.schemeHomOverComp_coe, pullback.lift_snd]

include hom in
theorem nonempty_mumfordBundleIso (𝓛 : A.Modules) (hinv : Scheme.Modules.IsInvertible 𝓛) :
    Nonempty (mumfordBundle f' L' ((Scheme.Modules.pullback u).obj 𝓛) ≅
      (Scheme.Modules.pullback (pullback.map f' f' f f u u ψ hu.symm hu.symm)).obj (mumfordBundle f L 𝓛)) := by
  let pp : pullback f' f' ⟶ pullback f f := pullback.map f' f' f f u u ψ hu.symm hu.symm
  have hadd : addMor f' L' ≫ u = pp ≫ addMor f L := addMor_comp L L' ψ u hu hom
  have hfst : pullback.fst f' f' ≫ u = pp ≫ pullback.fst f f := by simp only [pp, pullback.lift_fst]
  have hsnd : pullback.snd f' f' ≫ u = pp ≫ pullback.snd f f := by simp only [pp, pullback.lift_snd]
  obtain ⟨D⟩ := hinv.pullback_dual_monoidalV2 u
  let J1 : (Scheme.Modules.pullback (addMor f' L')).obj ((Scheme.Modules.pullback u).obj 𝓛) ≅
      (Scheme.Modules.pullback pp).obj ((Scheme.Modules.pullback (addMor f L)).obj 𝓛) :=
    (Scheme.Modules.pullbackComp (addMor f' L') u).app 𝓛 ≪≫ (Scheme.Modules.pullbackCongr hadd).app 𝓛 ≪≫
      ((Scheme.Modules.pullbackComp pp (addMor f L)).app 𝓛).symm
  let J2 : (Scheme.Modules.pullback (pullback.fst f' f')).obj (Scheme.Modules.dual ((Scheme.Modules.pullback u).obj 𝓛)) ≅
      (Scheme.Modules.pullback pp).obj ((Scheme.Modules.pullback (pullback.fst f f)).obj (Scheme.Modules.dual 𝓛)) :=
    (Scheme.Modules.pullback (pullback.fst f' f')).mapIso D.symm ≪≫
      (Scheme.Modules.pullbackComp (pullback.fst f' f') u).app _ ≪≫ (Scheme.Modules.pullbackCongr hfst).app _ ≪≫
        ((Scheme.Modules.pullbackComp pp (pullback.fst f f)).app _).symm
  let J3 : (Scheme.Modules.pullback (pullback.snd f' f')).obj (Scheme.Modules.dual ((Scheme.Modules.pullback u).obj 𝓛)) ≅
      (Scheme.Modules.pullback pp).obj ((Scheme.Modules.pullback (pullback.snd f f)).obj (Scheme.Modules.dual 𝓛)) :=
    (Scheme.Modules.pullback (pullback.snd f' f')).mapIso D.symm ≪≫
      (Scheme.Modules.pullbackComp (pullback.snd f' f') u).app _ ≪≫ (Scheme.Modules.pullbackCongr hsnd).app _ ≪≫
        ((Scheme.Modules.pullbackComp pp (pullback.snd f f)).app _).symm
  exact ⟨(J1 ⊗ᵢ (J2 ⊗ᵢ J3)) ≪≫
    whiskerLeftIso _ (Scheme.Modules.pullbackTensorObjIso pp _ _).symm ≪≫
      (Scheme.Modules.pullbackTensorObjIso pp _ _).symm⟩

end Hom

end P2mKcCanonPolBCSol
p2m_reactivate "P2MW.S_GoodReductionJacobian_RelativeGroupLaw_rosatiCompatible_of_rosatiCompatible_generic_of_isDiscreteValuationRing.P2mKcCanonPolBCSol"

namespace GenToModelHelpers

p2m_open "CategoryTheory.MonoidalCategory"

noncomputable def isoOfTensorIsoUnit {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] {A B D : C}
    (eB : A ⊗ B ≅ 𝟙_ C) (eD : A ⊗ D ≅ 𝟙_ C) : B ≅ D :=
  (λ_ B).symm ≪≫ whiskerRightIso ((β_ D A ≪≫ eD).symm) B ≪≫ α_ D A B ≪≫ whiskerLeftIso D eB ≪≫ ρ_ D

theorem nonempty_dual_iso {X : Scheme.{0}} {M M' : X.Modules} (hM : Scheme.Modules.IsInvertible M)
    (hM' : Scheme.Modules.IsInvertible M') (e : M ≅ M') : Nonempty (Scheme.Modules.dual M ≅ Scheme.Modules.dual M') := by
  obtain ⟨-, ⟨eM⟩⟩ := Scheme.Modules.IsInvertible.dual_monoidalV2 hM
  obtain ⟨-, ⟨eM'⟩⟩ := Scheme.Modules.IsInvertible.dual_monoidalV2 hM'
  exact ⟨(isoOfTensorIsoUnit eM' ((e.symm ⊗ᵢ Iso.refl _) ≪≫ eM)).symm⟩

theorem isInvertible_mumfordBundle {S : Type} [CommRing S] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of S))
    (L : RelativeGroupLaw S f) {𝓛 : A.Modules} (h𝓛 : Scheme.Modules.IsInvertible 𝓛) :
    Scheme.Modules.IsInvertible (mumfordBundle f L 𝓛) := by
  obtain ⟨hd, -⟩ := Scheme.Modules.IsInvertible.dual_monoidalV2 h𝓛
  exact Scheme.Modules.IsInvertible.tensor_monoidalV2 (h𝓛.pullback _)
    (Scheme.Modules.IsInvertible.tensor_monoidalV2 (hd.pullback _) (hd.pullback _))

theorem nonempty_mumfordBundle_congr {S : Type} [CommRing S] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of S))
    (L : RelativeGroupLaw S f) {𝓛 𝓛' : A.Modules} (h𝓛 : Scheme.Modules.IsInvertible 𝓛) (h𝓛' : Scheme.Modules.IsInvertible 𝓛')
    (e : 𝓛 ≅ 𝓛') : Nonempty (mumfordBundle f L 𝓛 ≅ mumfordBundle f L 𝓛') := by
  obtain ⟨eD⟩ := nonempty_dual_iso h𝓛 h𝓛' e
  exact ⟨(Scheme.Modules.pullback _).mapIso e ⊗ᵢ ((Scheme.Modules.pullback _).mapIso eD ⊗ᵢ (Scheme.Modules.pullback _).mapIso eD)⟩

end GenToModelHelpers
p2m_reactivate "P2MW.S_GoodReductionJacobian_RelativeGroupLaw_rosatiCompatible_of_rosatiCompatible_generic_of_isDiscreteValuationRing.P2mKcCanonPolBCSol"

section MainSolution

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.Polarisation"
theorem solution
    (R : Type) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (KK : Type) [Field KK] [Algebra R KK] [IsFractionRing R KK]
    {A AK : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of R)) (L : RelativeGroupLaw R f) (hc : L.IsCommutative)
    (hA : AbelianSchemePropertyBundle R f)
    (fK : AK ⟶ Spec (CommRingCat.of KK)) (LK : RelativeGroupLaw KK fK) (gK : AK ⟶ A) (hgK : IsPullback gK fK f (Spec.map (CommRingCat.ofHom (algebraMap R KK))))
    (hgK_mul : ∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of KK)) (P Q : SchemeHomOver t' fK),
      (LK.mul t' P Q).1 ≫ gK =
        (L.mul (t' ≫ Spec.map (CommRingCat.ofHom (algebraMap R KK)))
          ⟨P.1 ≫ gK, by rw [Category.assoc, hgK.w, ← Category.assoc, P.2]⟩
          ⟨Q.1 ≫ gK, by rw [Category.assoc, hgK.w, ← Category.assoc, Q.2]⟩).1)
    {I : Type} (ι : I → (A ⟶ A)) (hι : ∀ b, ι b ≫ f = f) (ιK : I → (AK ⟶ AK)) (hιK : ∀ b, ιK b ≫ fK = fK)
    (hgι : ∀ b, ιK b ≫ gK = gK ≫ ι b) (star : I → I)
    (𝓛 : A.Modules) (h𝓛 : Scheme.Modules.IsInvertible 𝓛)
    (𝓛K : AK.Modules) (hiso : Nonempty ((Scheme.Modules.pullback gK).obj 𝓛 ≅ 𝓛K))
    (hros : RosatiCompatible fK LK 𝓛K ιK hιK star) :
    RosatiCompatible f L 𝓛 ι hι star := by
  intro b

  let ψ := Spec.map (CommRingCat.ofHom (algebraMap R KK))
  have hu : gK ≫ f = fK ≫ ψ := hgK.w
  have hom : ∀ (T : Scheme.{0}) (t' : T ⟶ Spec (CommRingCat.of KK)) (P Q : SchemeHomOver t' fK),
      (LK.mul t' P Q).1 ≫ gK =
        (L.mul (t' ≫ ψ)
          ⟨P.1 ≫ gK, by rw [Category.assoc, hu, ← Category.assoc, P.2]⟩
          ⟨Q.1 ≫ gK, by rw [Category.assoc, hu, ← Category.assoc, Q.2]⟩).1 :=
    fun T t' P Q => hgK_mul t' P Q
  let p₁ := pullback.fst f f
  let p₂ := pullback.snd f f
  let q₁ := pullback.fst fK fK
  let q₂ := pullback.snd fK fK
  let pp : pullback fK fK ⟶ pullback f f := pullback.map fK fK f f gK gK ψ hu.symm hu.symm
  let Λ := mumfordBundle f L 𝓛
  let ΛK := mumfordBundle fK LK 𝓛K
  let m : pullback f f ⟶ pullback f f :=
    pullback.lift p₁ (p₂ ≫ ι b) (by rw [Category.assoc, hι]; exact pullback.condition)
  let n : pullback f f ⟶ pullback f f :=
    pullback.lift (p₁ ≫ ι (star b)) p₂ (by rw [Category.assoc, hι]; exact pullback.condition)
  let m' : pullback fK fK ⟶ pullback fK fK :=
    pullback.lift q₁ (q₂ ≫ ιK b) (by rw [Category.assoc, hιK]; exact pullback.condition)
  let n' : pullback fK fK ⟶ pullback fK fK :=
    pullback.lift (q₁ ≫ ιK (star b)) q₂ (by rw [Category.assoc, hιK]; exact pullback.condition)
  have hm : m' ≫ pp = pp ≫ m := by
    apply pullback.hom_ext
    · simp only [m, m', pp, p₁, q₁, q₂, Category.assoc, pullback.lift_fst, pullback.lift_fst_assoc]
    · simp only [m, m', pp, p₂, q₁, q₂, Category.assoc, pullback.lift_snd, pullback.lift_snd_assoc, hgι]
  have hn : n' ≫ pp = pp ≫ n := by
    apply pullback.hom_ext
    · simp only [n, n', pp, p₁, q₁, q₂, Category.assoc, pullback.lift_fst, pullback.lift_fst_assoc, hgι]
    · simp only [n, n', pp, p₂, q₁, q₂, Category.assoc, pullback.lift_snd, pullback.lift_snd_assoc]

  have hΛ : Scheme.Modules.IsInvertible Λ := GenToModelHelpers.isInvertible_mumfordBundle f L h𝓛
  have hgK𝓛 : Scheme.Modules.IsInvertible ((Scheme.Modules.pullback gK).obj 𝓛) := h𝓛.pullback gK
  have h𝓛K : Scheme.Modules.IsInvertible 𝓛K := by
    obtain ⟨e⟩ := hiso
    exact ⟨fun x => by
      obtain ⟨U, hx, ⟨t⟩⟩ := hgK𝓛.exists_trivialization x
      exact ⟨U, hx, ⟨((Scheme.Modules.pullback U.ι).mapIso e).symm ≪≫ t⟩⟩⟩

  obtain ⟨eΛ1⟩ := GenToModelHelpers.nonempty_mumfordBundle_congr fK LK h𝓛K hgK𝓛 hiso.some.symm
  obtain ⟨eΛ2⟩ := P2mKcCanonPolBCSol.nonempty_mumfordBundleIso L LK ψ gK hu hom 𝓛 h𝓛
  let eΛ : ΛK ≅ (Scheme.Modules.pullback pp).obj Λ := eΛ1 ≪≫ eΛ2

  obtain ⟨e0⟩ := (AlgebraicGeometry.Polarisation.locIsoOnBase_iff_nonempty_iso_of_field (q₁ ≫ fK) _ _).mp (hros b)
  let eM : (Scheme.Modules.pullback pp).obj ((Scheme.Modules.pullback m).obj Λ) ≅ (Scheme.Modules.pullback m').obj ΛK :=
    (Scheme.Modules.pullbackComp pp m).app Λ ≪≫ (Scheme.Modules.pullbackCongr hm.symm).app Λ ≪≫
      ((Scheme.Modules.pullbackComp m' pp).app Λ).symm ≪≫ (Scheme.Modules.pullback m').mapIso eΛ.symm
  let eN : (Scheme.Modules.pullback pp).obj ((Scheme.Modules.pullback n).obj Λ) ≅ (Scheme.Modules.pullback n').obj ΛK :=
    (Scheme.Modules.pullbackComp pp n).app Λ ≪≫ (Scheme.Modules.pullbackCongr hn.symm).app Λ ≪≫
      ((Scheme.Modules.pullbackComp n' pp).app Λ).symm ≪≫ (Scheme.Modules.pullback n').mapIso eΛ.symm
  have h : Nonempty ((Scheme.Modules.pullback pp).obj ((Scheme.Modules.pullback m).obj Λ) ≅
      (Scheme.Modules.pullback pp).obj ((Scheme.Modules.pullback n).obj Λ)) := ⟨eM ≪≫ e0 ≪≫ eN.symm⟩

  have hPP₀ : IsPullback pp q₂ p₂ gK :=
    P2mKcCanonPolBCSol.isPullback_of_lift hgK fK f gK hu.symm pp
      (by simp only [pp, pullback.lift_fst]) (by simp only [pp, pullback.lift_snd])
  have hPP : IsPullback pp (q₁ ≫ fK) (p₁ ≫ f) ψ := by
    rw [show q₁ ≫ fK = q₂ ≫ fK from pullback.condition, show p₁ ≫ f = p₂ ≫ f from pullback.condition]
    exact hPP₀.paste_vert hgK

  haveI : Smooth f := hA.smooth
  haveI : IsProper f := hA.proper
  haveI : GeometricallyIrreducible f := by
    rw [GeometricallyIrreducible.iff_geometricallyIrreducible_fiber]
    intro s
    have hAs := hA.baseChange_of_field ((Spec (CommRingCat.of R)).fromSpecResidueField s)
    haveI hGI : GeometricallyIntegral (pullback.snd f ((Spec (CommRingCat.of R)).fromSpecResidueField s)) :=
      hAs.geometricallyIntegral
    show GeometricallyIrreducible (pullback.snd f ((Spec (CommRingCat.of R)).fromSpecResidueField s))
    infer_instance
  haveI : GeometricallyIrreducible (p₁ ≫ f) := GeometricallyIrreducible.comp p₁ f
  have hirr : ∀ s : ↥(Spec (CommRingCat.of R)), IsIrreducible ((p₁ ≫ f).base ⁻¹' {s}) := fun s =>
    (p₁ ≫ f).isIrreducible_preimage (p₁ ≫ f).isOpenMap isIrreducible_singleton
  obtain ⟨eFinal⟩ := Scheme.Modules.IsInvertible.nonempty_iso_of_nonempty_pullback_iso_of_isDiscreteValuationRing
    R KK (p₁ ≫ f) inferInstance hirr (q₁ ≫ fK) pp hPP _ _ (hΛ.pullback m) (hΛ.pullback n) h
  exact P2mKcCanonPolBCSol.locIsoOnBase_of_iso _ eFinal
end MainSolution
p2m_reactivate "P2MW.S_GoodReductionJacobian_RelativeGroupLaw_rosatiCompatible_of_rosatiCompatible_generic_of_isDiscreteValuationRing.P2mKcCanonPolBCSol"
