module

public import Mathlib
public import Definitions.Def_AlgebraicCurve_SemistableModel
public import P2M.Sol.S_AlgebraicGeometry_isProper_and_flat_and_locallyOfFinitePresentation_of_iso_pullback_specMap
public import P2M.Sol.S_AlgebraicGeometry_base_genericPoint_eq_and_bijOn_specialFibre_of_iso_pullback_of_residue_surjective_of_isDiscreteValuationRing
public import P2M.Sol.S_AlgebraicCurve_exists_level_mem_functionField_of_iso_pullback_of_isAlgebraic_min2
public import P2M.Sol.S_AlgebraicGeometry_isDiscreteValuationRing_stalk_of_mem_smoothLocus_of_forall_specializes_eq
public import P2M.Sol.S_AlgebraicGeometry_isDiscreteValuationRing_stalk_of_isPullback_of_isDiscreteValuationRing_stalk
public import P2M.Sol.S_IsLocalRing_mem_range_algebraMap_of_flat_of_isLocalHom
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_exists_valuationSubring_eq_range_stalk_of_iso_pullback_of_mem_smoothLocus_of_isDiscreteValuationRing_of_specializes
attribute [-instance] AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue
attribute [-simp] AlgebraicCurve.ConstantReduction.toRegularProlongation_residue AlgebraicCurve.RegularProlongation.mk.sizeOf_spec AlgebraicCurve.ConstantReduction.toRegularProlongation_integers AlgebraicCurve.RegularProlongation.mk.injEq

set_option autoImplicit false

open AlgebraicCurve IsLocalRing CategoryTheory AlgebraicGeometry

namespace M3aGlue

end M3aGlue

section MainE

open M3aGlue

theorem solution
    {L : Type} [Field L] (A : ValuationSubring L)
    (hrk : ∀ a b : ↥A, a ∈ maximalIdeal ↥A → b ≠ 0 → ∃ n : ℕ, b ∣ a ^ n)
    (hA : (A : Set L) ≠ Set.univ)
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsDiscreteValuationRing A₀]
    (ι : A₀ →+* ↥A) [IsLocalHom ι] (hι : Function.Injective ι)
    (hres : Function.Surjective ((IsLocalRing.residue ↥A).comp ι))
    (halg : ∀ a : ↥A, IsAlgebraic ↥(ι.range) a)
    (X₀ : Scheme.{0}) (toBase₀ : X₀ ⟶ Spec (CommRingCat.of A₀))
    [IsIntegral X₀] [IsProper toBase₀] [Flat toBase₀] [LocallyOfFinitePresentation toBase₀]
    (hn₀ : ∀ y : X₀, IsIntegrallyClosed (X₀.presheaf.stalk y))

    (hO : Function.Bijective (fun a : A₀ => toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a)))

    (hgen₀ : ∀ y : X₀, (toBase₀.base y).asIdeal = ⊥ → y ∈ toBase₀.smoothLocus)

    (hsm₀ : ∀ η₀ : X₀, toBase₀.base η₀ = closedPoint A₀ → (∃ y : X₀, η₀ ⤳ y ∧ y ≠ η₀) → η₀ ∈ toBase₀.smoothLocus)

    (hdim₀ : ∀ η y : X₀, toBase₀.base η = closedPoint A₀ → (∃ z : X₀, η ⤳ z ∧ z ≠ η) → η ⤳ y → y ≠ η →
      ∀ z : X₀, y ⤳ z → z = y)
    (X : Scheme.{0}) (toBase : X ⟶ Spec (CommRingCat.of ↥A))
    (iso : X ≅ Limits.pullback toBase₀ (Spec.map (CommRingCat.ofHom ι)))
    (hiso : iso.hom ≫ Limits.pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom ι)) = toBase)
    [hX : IsIntegral X] :
    let pr := iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))
    ∀ η : X, toBase.base η = closedPoint ↥A → (∃ y : X, η ⤳ y ∧ y ≠ η) →
      ∃ O : ValuationSubring X.functionField,
        O.toSubring = (algebraMap (X.presheaf.stalk η) X.functionField).range ∧
        ∀ (hgen : pr.base (genericPoint X) = genericPoint X₀) (g : X₀.functionField),
          (pr.stalkMap (genericPoint X)).hom
              ((X₀.presheaf.stalkSpecializes (specializes_of_eq hgen)).hom g) ∈ O ↔
            g ∈ (algebraMap (X₀.presheaf.stalk (pr.base η)) X₀.functionField).range := by
  intro pr η hη hηnc
  classical
  obtain ⟨instP, instF, instL⟩ := AlgebraicGeometry.isProper_and_flat_and_locallyOfFinitePresentation_of_iso_pullback_specMap A hrk hA A₀ ι hι hres halg X₀ toBase₀ hn₀ hO hgen₀ hsm₀ X toBase iso hiso
  obtain ⟨hgenpt, hspecial, hinj, hsurj, hspec⟩ := AlgebraicGeometry.base_genericPoint_eq_and_bijOn_specialFibre_of_iso_pullback_of_residue_surjective_of_isDiscreteValuationRing A hrk hA A₀ ι hι hres halg X₀ toBase₀ hn₀ hO hgen₀ hsm₀ X toBase iso hiso

  have hη₀sp : toBase₀.base ((iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base η) = closedPoint A₀ := (hspecial η).1 hη

  have hη₀nc : ∃ y₀ : X₀, (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base η ⤳ y₀ ∧ y₀ ≠ (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base η := by
    obtain ⟨y, hy, hyne⟩ := hηnc
    have hysp : toBase.base y = closedPoint ↥A := by
      have h1 : toBase.base η ⤳ toBase.base y := hy.map toBase.base.hom.continuous
      rw [hη] at h1
      apply PrimeSpectrum.ext
      exact le_antisymm (IsLocalRing.le_maximalIdeal (toBase.base y).isPrime.ne_top)
        ((PrimeSpectrum.le_iff_specializes _ _).2 h1)
    exact ⟨(iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base y, (hspec η y hη hysp).1 hy, fun h => hyne (hinj y η hysp hη h)⟩

  have hη₀gen : ∀ ζ₀ : X₀, ζ₀ ⤳ (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base η → toBase₀.base ζ₀ = closedPoint A₀ → ζ₀ = (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base η := by
    intro ζ₀ hζ₀ hζ₀sp
    by_contra hne
    obtain ⟨y₀, hy₀, hy₀ne⟩ := hη₀nc
    have := hdim₀ ζ₀ ((iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base η) hζ₀sp ⟨_, hζ₀, fun h => hne h.symm⟩ hζ₀ (fun h => hne h.symm) y₀ hy₀
    exact hy₀ne this

  have hη₀sm : (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base η ∈ toBase₀.smoothLocus := by
    obtain ⟨y, hy, hyne⟩ := hηnc
    have hysp : toBase.base y = closedPoint ↥A := by
      have h1 : toBase.base η ⤳ toBase.base y := hy.map toBase.base.hom.continuous
      rw [hη] at h1
      apply PrimeSpectrum.ext
      exact le_antisymm (IsLocalRing.le_maximalIdeal (toBase.base y).isPrime.ne_top)
        ((PrimeSpectrum.le_iff_specializes _ _).2 h1)
    refine hsm₀ _ hη₀sp ⟨(iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base y, (hspec η y hη hysp).1 hy, fun h => hyne (hinj y η hysp hη h)⟩

  obtain ⟨ϖ₀, hϖ₀⟩ := (IsPrincipalIdealRing.principal (maximalIdeal A₀)).principal
  obtain ⟨hDVR₀, h𝔪₀⟩ :=
    AlgebraicGeometry.isDiscreteValuationRing_stalk_of_mem_smoothLocus_of_forall_specializes_eq
      A₀ ϖ₀ hϖ₀ X₀ toBase₀ ((iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base η) hη₀sp hη₀sm hη₀gen

  have hflat_of_inj : ∀ {B : Type} [CommRing B] [IsDomain B] [IsDiscreteValuationRing B] (j : B →+* ↥A),
      Function.Injective j → j.Flat := by
    intro B _ _ _ j hj
    letI : Algebra B ↥A := j.toAlgebra
    haveI : Module.IsTorsionFree B ↥A := by
      refine ⟨fun r hr a b hab => ?_⟩
      have hr0 : r ≠ 0 := by rintro rfl; exact not_isRegular_zero hr
      have : j r * a = j r * b := hab
      exact mul_left_cancel₀ (fun h => hr0 (hj (by rw [h, map_zero]))) this
    have hflat : Module.Flat B ↥A := by
      rw [Module.Flat.flat_iff_torsion_eq_bot_of_isBezout, ← Submodule.isTorsionFree_iff_torsion_eq_bot]
      infer_instance
    exact hflat

  have hXgen : genericPoint X ⤳ η := (genericPoint_spec X).specializes trivial

  have hval : ∀ f : X.functionField,
      f ∈ (algebraMap (X.presheaf.stalk η) X.functionField).range ∨
      f⁻¹ ∈ (algebraMap (X.presheaf.stalk η) X.functionField).range := by
    intro f
    obtain ⟨A₁, _instA₁, _instD₁, _instDVR₁, ι₁', _instL₁', ι₁, _instL₁, hι₁, hcomp, ϖ₁, hϖ₁, X₁, _instI₁, f₁, g₁, hsq,
        e₁, he₁, he₁', hgen1, u, hu⟩ :=
      AlgebraicCurve.exists_level_mem_functionField_of_iso_pullback_of_isAlgebraic_min2 A hrk X toBase A₀ ι hι ϖ₀ hϖ₀ halg X₀ toBase₀ iso hiso ![f]

    have hg₁ : g₁.base ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base η) = (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base η := by
      have h := congrArg (fun k : X ⟶ X₀ => k.base η) he₁'
      simpa only [Scheme.Hom.comp_base, TopCat.comp_app] using h
    have hη₁ : f₁.base ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base η) = closedPoint A₁ := by
      have h1 : ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))) ≫ f₁).base η = (toBase ≫ Spec.map (CommRingCat.ofHom ι₁)).base η := by
        rw [Category.assoc, Limits.pullback.condition, ← Category.assoc, he₁]
      change f₁.base ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base η) = _
      rw [← Scheme.Hom.comp_apply, h1, Scheme.Hom.comp_apply, hη]
      exact Spec_closedPoint (f := CommRingCat.ofHom ι₁)
    have hι₁'inj : Function.Injective ι₁' := by
      intro a b h
      apply hι
      rw [← hcomp, RingHom.comp_apply, RingHom.comp_apply, h]
    have hres₁ : Function.Surjective ((IsLocalRing.residue A₁).comp ι₁') := by
      intro k
      obtain ⟨a₁, rfl⟩ := IsLocalRing.residue_surjective k
      obtain ⟨a₀, ha₀⟩ := hres (IsLocalRing.residue ↥A (ι₁ a₁))
      refine ⟨a₀, ?_⟩
      change IsLocalRing.residue A₁ (ι₁' a₀) = IsLocalRing.residue A₁ a₁
      rw [← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff]
      change IsLocalRing.residue ↥A (ι a₀) = IsLocalRing.residue ↥A (ι₁ a₁) at ha₀
      rw [← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff, ← hcomp, RingHom.comp_apply, ← map_sub] at ha₀
      exact (IsLocalRing.mem_maximalIdeal _).2 (fun hu => (IsLocalRing.mem_maximalIdeal _).1 ha₀ (hu.map ι₁))

    obtain ⟨hDVR0', h𝔪0'⟩ := AlgebraicGeometry.isDiscreteValuationRing_stalk_of_mem_smoothLocus_of_forall_specializes_eq A₀ ϖ₀ hϖ₀ X₀ toBase₀ (g₁.base ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base η))
      (by rw [hg₁]; exact hη₀sp) (by rw [hg₁]; exact hη₀sm) (by rw [hg₁]; exact hη₀gen)
    haveI := hDVR0'
    obtain ⟨instDom1, hDVR1, -⟩ := AlgebraicGeometry.isDiscreteValuationRing_stalk_of_isPullback_of_isDiscreteValuationRing_stalk A₀ ϖ₀ hϖ₀ A₁ ι₁' hι₁'inj hres₁ ϖ₁ hϖ₁ X₀ toBase₀ X₁ f₁ g₁ hsq
      ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base η) hη₁ h𝔪0'
    haveI := hDVR1

    let θ : X₁.functionField →+* X.functionField :=
      ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).stalkMap (genericPoint X)).hom.comp (X₁.presheaf.stalkSpecializes (specializes_of_eq hgen1)).hom
    have hcomm : ∀ r : X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base η),
        θ (algebraMap _ X₁.functionField r) =
        algebraMap (X.presheaf.stalk η) X.functionField (((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).stalkMap η).hom r) := by
      intro r
      change ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).stalkMap (genericPoint X)).hom ((X₁.presheaf.stalkSpecializes (specializes_of_eq hgen1)).hom
        ((X₁.presheaf.stalkSpecializes ((genericPoint_spec X₁).specializes (Set.mem_univ _))).hom r)) =
        (X.presheaf.stalkSpecializes hXgen).hom (((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).stalkMap η).hom r)
      rw [← Scheme.Hom.stalkSpecializes_stalkMap_apply (e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))) (genericPoint X) η hXgen r]
      congr 1
      change (X₁.presheaf.stalkSpecializes ((genericPoint_spec X₁).specializes (Set.mem_univ _)) ≫
        X₁.presheaf.stalkSpecializes (specializes_of_eq hgen1)).hom r = _
      rw [TopCat.Presheaf.stalkSpecializes_comp]
    have hf : f = θ (u 0) := by have h__af := hu 0; simp at h__af; exact h__af
    rcases ValuationRing.isInteger_or_isInteger (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base η)) (u 0) with ⟨r, hr⟩ | ⟨r, hr⟩
    · left
      refine ⟨((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).stalkMap η).hom r, ?_⟩
      rw [← hcomm, hr, hf]
    · right
      refine ⟨((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).stalkMap η).hom r, ?_⟩
      rw [← hcomm, hr, hf, map_inv₀]
  let O : ValuationSubring X.functionField :=
    { (algebraMap (X.presheaf.stalk η) X.functionField).range with mem_or_inv_mem' := hval }
  refine ⟨O, rfl, ?_⟩

  intro hgen0 g
  haveI : Flat pr := by
    haveI : (CommRingCat.ofHom ι).hom.Flat := hflat_of_inj ι hι
    haveI : Flat (Spec.map (CommRingCat.ofHom ι)) := Flat.SpecMap_iff.mpr ‹_›
    change Flat (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι)))
    infer_instance
  let θ₀ : X₀.functionField →+* X.functionField :=
    (pr.stalkMap (genericPoint X)).hom.comp (X₀.presheaf.stalkSpecializes (specializes_of_eq hgen0)).hom
  have hcomm0 : ∀ r : X₀.presheaf.stalk (pr.base η),
      θ₀ (algebraMap _ X₀.functionField r) =
      algebraMap (X.presheaf.stalk η) X.functionField ((pr.stalkMap η).hom r) := by
    intro r
    change (pr.stalkMap (genericPoint X)).hom ((X₀.presheaf.stalkSpecializes (specializes_of_eq hgen0)).hom
      ((X₀.presheaf.stalkSpecializes ((genericPoint_spec X₀).specializes (Set.mem_univ _))).hom r)) =
      (X.presheaf.stalkSpecializes hXgen).hom ((pr.stalkMap η).hom r)
    rw [← Scheme.Hom.stalkSpecializes_stalkMap_apply pr (genericPoint X) η hXgen r]
    congr 1
    change (X₀.presheaf.stalkSpecializes ((genericPoint_spec X₀).specializes (Set.mem_univ _)) ≫
      X₀.presheaf.stalkSpecializes (specializes_of_eq hgen0)).hom r = _
    rw [TopCat.Presheaf.stalkSpecializes_comp]
  change θ₀ g ∈ O ↔ _
  constructor
  · intro hg
    letI algK : Algebra X₀.functionField X.functionField := θ₀.toAlgebra
    letI algN : Algebra (X₀.presheaf.stalk (pr.base η)) X.functionField :=
      (θ₀.comp (algebraMap _ X₀.functionField)).toAlgebra
    haveI : IsScalarTower (X₀.presheaf.stalk (pr.base η)) X₀.functionField X.functionField :=
      IsScalarTower.of_algebraMap_eq (fun r => rfl)
    exact IsLocalRing.mem_range_algebraMap_of_flat_of_isLocalHom (pr.stalkMap η).hom
      (AlgebraicGeometry.Flat.stalkMap pr η) X₀.functionField X.functionField hcomm0 g hg
  · rintro ⟨r, rfl⟩
    change θ₀ (algebraMap _ _ r) ∈ (algebraMap (X.presheaf.stalk η) X.functionField).range
    rw [hcomm0]
    exact ⟨_, rfl⟩

end MainE

end S_AlgebraicGeometry_exists_valuationSubring_eq_range_stalk_of_iso_pullback_of_mem_smoothLocus_of_isDiscreteValuationRing_of_specializes
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_exists_valuationSubring_eq_range_stalk_of_iso_pullback_of_mem_smoothLocus_of_isDiscreteValuationRing_of_specializes.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue
attribute [-simp] AlgebraicCurve.ConstantReduction.toRegularProlongation_residue AlgebraicCurve.RegularProlongation.mk.sizeOf_spec AlgebraicCurve.ConstantReduction.toRegularProlongation_integers AlgebraicCurve.RegularProlongation.mk.injEq

set_option autoImplicit false

open AlgebraicCurve IsLocalRing CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.exists_valuationSubring_eq_range_stalk_of_iso_pullback_of_mem_smoothLocus_of_isDiscreteValuationRing_of_specializes
    {L : Type} [Field L] (A : ValuationSubring L)
    (hrk : ∀ a b : ↥A, a ∈ maximalIdeal ↥A → b ≠ 0 → ∃ n : ℕ, b ∣ a ^ n)
    (hA : (A : Set L) ≠ Set.univ)
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsDiscreteValuationRing A₀]
    (ι : A₀ →+* ↥A) [IsLocalHom ι] (hι : Function.Injective ι)
    (hres : Function.Surjective ((IsLocalRing.residue ↥A).comp ι))
    (halg : ∀ a : ↥A, IsAlgebraic ↥(ι.range) a)
    (X₀ : Scheme.{0}) (toBase₀ : X₀ ⟶ Spec (CommRingCat.of A₀))
    [IsIntegral X₀] [IsProper toBase₀] [Flat toBase₀] [LocallyOfFinitePresentation toBase₀]
    (hn₀ : ∀ y : X₀, IsIntegrallyClosed (X₀.presheaf.stalk y))

    (hO : Function.Bijective (fun a : A₀ => toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a)))

    (hgen₀ : ∀ y : X₀, (toBase₀.base y).asIdeal = ⊥ → y ∈ toBase₀.smoothLocus)

    (hsm₀ : ∀ η₀ : X₀, toBase₀.base η₀ = closedPoint A₀ → (∃ y : X₀, η₀ ⤳ y ∧ y ≠ η₀) → η₀ ∈ toBase₀.smoothLocus)

    (hdim₀ : ∀ η y : X₀, toBase₀.base η = closedPoint A₀ → (∃ z : X₀, η ⤳ z ∧ z ≠ η) → η ⤳ y → y ≠ η →
      ∀ z : X₀, y ⤳ z → z = y)
    (X : Scheme.{0}) (toBase : X ⟶ Spec (CommRingCat.of ↥A))
    (iso : X ≅ Limits.pullback toBase₀ (Spec.map (CommRingCat.ofHom ι)))
    (hiso : iso.hom ≫ Limits.pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom ι)) = toBase)
    [hX : IsIntegral X] :
    let pr := iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))
    ∀ η : X, toBase.base η = closedPoint ↥A → (∃ y : X, η ⤳ y ∧ y ≠ η) →
      ∃ O : ValuationSubring X.functionField,
        O.toSubring = (algebraMap (X.presheaf.stalk η) X.functionField).range ∧
        ∀ (hgen : pr.base (genericPoint X) = genericPoint X₀) (g : X₀.functionField),
          (pr.stalkMap (genericPoint X)).hom
              ((X₀.presheaf.stalkSpecializes (specializes_of_eq hgen)).hom g) ∈ O ↔
            g ∈ (algebraMap (X₀.presheaf.stalk (pr.base η)) X₀.functionField).range := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_valuationSubring_eq_range_stalk_of_iso_pullback_of_mem_smoothLocus_of_isDiscreteValuationRing_of_specializes.solution

end
