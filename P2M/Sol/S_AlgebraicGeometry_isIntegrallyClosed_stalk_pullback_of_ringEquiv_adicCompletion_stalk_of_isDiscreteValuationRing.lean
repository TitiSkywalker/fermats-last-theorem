module

public import Mathlib
public import Definitions.Def_AlgebraicCurve_SemistableModel
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_AdicCompletionLocalRing
public import Theorems.Thm_AlgebraicCurve_exists_level_mem_functionField_of_iso_pullback_of_isAlgebraic_min
public import Theorems.Thm_AlgebraicCurve_flat_fst_and_forall_isPrime_eq_comap_maximalIdeal_of_isPullback_of_ringEquiv_adicCompletion_stalk_min
public import Theorems.Thm_AlgebraicCurve_isNoetherianRing_stalk_and_two_le_ringKrullDim_and_exists_eq_mul_pow_of_isPullback_of_ringEquiv_adicCompletion_stalk_min
public import Theorems.Thm_AlgebraicCurve_forall_exists_not_isUnit_sub_germ_and_maximalIdeal_le_map_sup_span_of_isPullback_of_ringEquiv_adicCompletion_stalk_min
public import Theorems.Thm_IsLocalRing_exists_ringEquiv_adicCompletion_uvCrossingModel_of_isLocalHom_of_layer
public import Theorems.Thm_ModularCurve_UVCrossingModel_isIntegrallyClosed_of_uniformizer_pow
public import P2M.Sol.S_IsIntegrallyClosed_isDomain_and_isIntegrallyClosed_of_flat_of_isLocalHom
public import P2M.Sol.S_IsLocalRing_mem_range_algebraMap_of_flat_of_isLocalHom
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_isIntegrallyClosed_stalk_pullback_of_ringEquiv_adicCompletion_stalk_of_isDiscreteValuationRing
attribute [-instance] AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue instTopologicallyFGOfFiniteType
attribute [-simp] AlgebraicCurve.ConstantReduction.toRegularProlongation_residue AlgebraicCurve.RegularProlongation.mk.sizeOf_spec AlgebraicCurve.ConstantReduction.toRegularProlongation_integers AlgebraicCurve.RegularProlongation.mk.injEq

set_option autoImplicit false

open AlgebraicCurve IsLocalRing CategoryTheory AlgebraicGeometry ModularCurve ModularCurve.UVCrossingModel

namespace M3aGlue

theorem isUnit_germ_appTop_iff {R : Type} [CommRing R] {X : Scheme.{0}}
    (f : X ⟶ Spec (CommRingCat.of R)) (y : X) (a : R) :
    IsUnit ((X.presheaf.germ ⊤ y trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a))) ↔
      a ∉ (f.base y).asIdeal := by

  have h1 : (X.presheaf.germ ⊤ y trivial).hom (f.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a)) =
      (f.stalkMap y).hom (((Spec (CommRingCat.of R)).presheaf.germ ⊤ (f.base y) trivial).hom
        ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a)) := by
    have h := Scheme.Hom.germ_stalkMap f ⊤ y trivial
    have h' := congrArg (fun g => g.hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a)) h
    simp only [RingHom.comp_apply] at h'
    exact h'.symm
  have h2 : ((Spec (CommRingCat.of R)).presheaf.germ ⊤ (f.base y) trivial).hom
      ((Scheme.ΓSpecIso (CommRingCat.of R)).inv a) = (StructureSheaf.toStalk R (f.base y)).hom a := by
    have h := congrArg (fun g => g.hom a) (StructureSheaf.algebraMap_germ (R := R) ⊤ (f.base y) trivial)
    simp only [CommRingCat.hom_comp] at h
    rw [Scheme.ΓSpecIso_inv]
    exact h
  rw [h1, h2]

  have hloc : IsLocalHom (f.stalkMap y).hom :=
    Scheme.Hom.instIsLocalHomCarrierStalkCommRingCatPresheafCoeContinuousMapCarrierCarrierHomTopCatBaseRingHomHomStalkMap f y
  have h3 : IsUnit ((f.stalkMap y).hom ((StructureSheaf.toStalk R (f.base y)).hom a)) ↔
      IsUnit ((StructureSheaf.toStalk R (f.base y)).hom a) :=
    ⟨fun hu => hloc.map_nonunit _ hu, fun hu => hu.map _⟩
  rw [h3, ← StructureSheaf.stalkAlgebra_map]

  have h4 : algebraMap R ((Spec.structureSheaf R).presheaf.stalk (f.base y)) a =
      StructureSheaf.stalkIso R (f.base y) (algebraMap R (Localization.AtPrime (f.base y).asIdeal) a) :=
    ((StructureSheaf.stalkIso R (f.base y)).commutes a).symm
  rw [h4]
  have h5 : IsUnit (StructureSheaf.stalkIso R (f.base y) (algebraMap R (Localization.AtPrime (f.base y).asIdeal) a)) ↔
      IsUnit (algebraMap R (Localization.AtPrime (f.base y).asIdeal) a) :=
    ⟨fun hu => by simpa using hu.map (StructureSheaf.stalkIso R (f.base y)).symm, fun hu => hu.map _⟩
  rw [h5, IsLocalization.AtPrime.isUnit_to_map_iff (Localization.AtPrime (f.base y).asIdeal) (f.base y).asIdeal]
  rfl

end M3aGlue

namespace M3aGlue

theorem mem_range_of_isIntegrallyClosed_level
    {R₁ R K₁ K : Type*} [CommRing R₁] [IsDomain R₁] [CommRing R] [IsDomain R] [Field K₁] [Field K]
    [Algebra R₁ K₁] [IsFractionRing R₁ K₁] [Algebra R K] [IsFractionRing R K]
    [Algebra K₁ K] [Algebra R₁ K] [IsScalarTower R₁ K₁ K]
    (f : R₁ →+* R) (hcomm : ∀ r : R₁, algebraMap R K (f r) = algebraMap R₁ K r)
    (hic : IsIntegrallyClosed R₁)
    (p : Polynomial R₁) (hp : p.Monic) (u : K₁)
    (hroot : Polynomial.eval₂ (algebraMap R₁ K) (algebraMap K₁ K u) p = 0) :
    ∃ r : R₁, algebraMap R K (f r) = algebraMap K₁ K u := by
  classical
  haveI := hic

  have hroot₁ : Polynomial.eval₂ (algebraMap R₁ K₁) u p = 0 := by
    apply (algebraMap K₁ K).injective
    rw [Polynomial.hom_eval₂, map_zero, ← hroot]
    congr 1
    ext r
    exact (IsScalarTower.algebraMap_apply R₁ K₁ K r).symm
  have hint : IsIntegral R₁ u := ⟨p, hp, hroot₁⟩
  obtain ⟨r, hr⟩ := IsIntegrallyClosed.algebraMap_eq_of_integral hint
  refine ⟨r, ?_⟩
  rw [hcomm, ← hr, ← IsScalarTower.algebraMap_apply]

theorem exists_map_eq_of_forall_coeff_mem_range
    {R₁ R K₁ K : Type*} [CommRing R₁] [IsDomain R₁] [IsLocalRing R₁] [CommRing R] [IsDomain R] [IsLocalRing R]
    [Field K₁] [Field K]
    [Algebra R₁ K₁] [IsFractionRing R₁ K₁] [Algebra R K] [IsFractionRing R K]
    [Algebra K₁ K] [Algebra R₁ K] [IsScalarTower R₁ K₁ K]
    (f : R₁ →+* R) (hf : f.Flat) [IsLocalHom f] (hcomm : ∀ r : R₁, algebraMap R₁ K r = algebraMap R K (f r))
    (q : Polynomial R) (hq : q.Monic)
    (hcoeff : ∀ i : ℕ, algebraMap R K (q.coeff i) ∈ (algebraMap K₁ K).range) :
    ∃ p : Polynomial R₁, p.Monic ∧ p.map f = q := by
  classical
  have hcoeffR₁ : ∀ i : ℕ, q.coeff i ∈ Set.range f := by
    intro i

    obtain ⟨y, hy⟩ := hcoeff i
    have hy' : algebraMap K₁ K y ∈ (algebraMap R K).range := ⟨q.coeff i, hy.symm⟩
    obtain ⟨r, hr⟩ := IsLocalRing.mem_range_algebraMap_of_flat_of_isLocalHom f hf K₁ K hcomm y hy'
    refine ⟨r, ?_⟩
    apply IsFractionRing.injective R K
    rw [← hcomm, IsScalarTower.algebraMap_apply R₁ K₁ K, hr, hy]
  have hlifts : q ∈ Polynomial.lifts f := (Polynomial.lifts_iff_coeff_lifts q).mpr hcoeffR₁
  obtain ⟨p, hp, -, hpm⟩ := Polynomial.lifts_and_degree_eq_and_monic hlifts hq
  exact ⟨p, hpm, hp⟩

end M3aGlue

section MainNL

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
    (ϖ₀ : A₀) (hϖ₀ : maximalIdeal A₀ = Ideal.span {ϖ₀})
    (X : Scheme.{0}) (toBase : X ⟶ Spec (CommRingCat.of ↥A))
    [IsIntegral X] [IsProper toBase] [Flat toBase] [LocallyOfFinitePresentation toBase]
    (iso : X ≅ Limits.pullback toBase₀ (Spec.map (CommRingCat.ofHom ι)))
    (hiso : iso.hom ≫ Limits.pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom ι)) = toBase)

    (y : X) (hy : toBase.base y = closedPoint ↥A) (hyc : ∀ z : X, y ⤳ z → z = y)

    (hbranch : ∃ η : X, η ⤳ y ∧ η ≠ y ∧ toBase.base η = closedPoint ↥A)
    (y₀ : X₀) (hy₀ : (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base y = y₀)
    [IsNoetherianRing (X₀.presheaf.stalk y₀)]
    (w : ℕ) (hw : 1 ≤ w)
    (e : AdicCompletion (maximalIdeal (X₀.presheaf.stalk y₀)) (X₀.presheaf.stalk y₀) ≃+*
        (MvPowerSeries (Fin 2) (AdicCompletion (maximalIdeal A₀) A₀) ⧸
          Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) (AdicCompletion (maximalIdeal A₀) A₀)) * MvPowerSeries.X 1 -
            MvPowerSeries.C ((algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) ϖ₀) ^ w)}))
    (he : ∀ a : A₀,
      e (algebraMap (X₀.presheaf.stalk y₀) _
          ((X₀.presheaf.germ ⊤ y₀ trivial).hom (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a)))) =
        Ideal.Quotient.mk _ (MvPowerSeries.C (algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) a))) :
    IsIntegrallyClosed (X.presheaf.stalk y) := by
  classical
  subst hy₀

  rw [isIntegrallyClosed_iff_isIntegrallyClosedIn X.functionField, isIntegrallyClosedIn_iff]
  refine ⟨IsFractionRing.injective _ _, fun {t} ht => ?_⟩
  obtain ⟨q, hq, hqt⟩ := ht

  set d : ℕ := q.natDegree with hd
  let fam : Fin (d + 2) → X.functionField := fun i =>
    Fin.cases t (fun j => algebraMap (X.presheaf.stalk y) X.functionField (q.coeff j)) i
  obtain ⟨A₁, _instA₁, _instD₁, _instDVR₁, ι₁', _instL₁', ι₁, _instL₁, hι₁, hcomp, ϖ₁, hϖ₁, X₁, _instI₁, f₁, g₁, hsq,
      e₁, he₁, he₁', hgen, u, hu⟩ :=
    AlgebraicCurve.exists_level_mem_functionField_of_iso_pullback_of_isAlgebraic_min A hrk X toBase A₀ ι hι ϖ₀ hϖ₀ halg X₀ toBase₀ iso hiso
      y hy hyc ((iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base y) rfl w hw e he fam

  obtain ⟨hg₁y, hflat, -⟩ :=
    AlgebraicCurve.flat_fst_and_forall_isPrime_eq_comap_maximalIdeal_of_isPullback_of_ringEquiv_adicCompletion_stalk_min A hrk X toBase A₀ ι hι ϖ₀ hϖ₀ halg X₀ toBase₀ iso hiso
      y hy hyc ((iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base y) rfl w hw e he
      A₁ ι₁' ι₁ hι₁ hcomp ϖ₁ hϖ₁ X₁ f₁ g₁ hsq e₁ he₁ he₁'
  obtain ⟨hnoeth₁, hdim₁, e', vv, hvv, hvve⟩ :=
    AlgebraicCurve.isNoetherianRing_stalk_and_two_le_ringKrullDim_and_exists_eq_mul_pow_of_isPullback_of_ringEquiv_adicCompletion_stalk_min A hrk X toBase A₀ ι hι ϖ₀ hϖ₀ halg X₀ toBase₀ iso hiso
      y hy hyc hbranch ((iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base y) rfl w hw e he
      A₁ ι₁' ι₁ hι₁ hcomp ϖ₁ hϖ₁ X₁ f₁ g₁ hsq e₁ he₁ he₁'
  obtain ⟨hres₁, hmgen₁⟩ :=
    AlgebraicCurve.forall_exists_not_isUnit_sub_germ_and_maximalIdeal_le_map_sup_span_of_isPullback_of_ringEquiv_adicCompletion_stalk_min A hrk X toBase A₀ ι hι ϖ₀ hϖ₀ halg X₀ toBase₀ iso hiso
      y hy hyc ((iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base y) rfl w hw e he
      A₁ ι₁' ι₁ hι₁ hcomp ϖ₁ hϖ₁ X₁ f₁ g₁ hsq e₁ he₁ he₁'

  haveI hN₁ : IsNoetherianRing (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)) := hnoeth₁

  have hϖ₀0 : ϖ₀ ≠ 0 := by
    intro h
    apply IsDiscreteValuationRing.not_a_field A₀
    rw [hϖ₀, h, Ideal.span_singleton_eq_bot]
  have hϖ₀irr : Irreducible ϖ₀ := IsDiscreteValuationRing.irreducible_of_span_eq_maximalIdeal ϖ₀ hϖ₀0 hϖ₀
  have hϖ₁0 : ϖ₁ ≠ 0 := by
    intro h
    apply IsDiscreteValuationRing.not_a_field A₁
    rw [hϖ₁, h, Ideal.span_singleton_eq_bot]
  have hϖ₁irr : Irreducible ϖ₁ := IsDiscreteValuationRing.irreducible_of_span_eq_maximalIdeal ϖ₁ hϖ₁0 hϖ₁
  obtain ⟨instD0, instDVR0, instC0, hirr0, -, -⟩ :=
    IsDiscreteValuationRing.adicCompletion_isDomain_isDiscreteValuationRing_isAdicComplete A₀ ϖ₀ hϖ₀irr
  obtain ⟨instD1, instDVR1, instC1, hirr1, hjinj1, hjsur1⟩ :=
    IsDiscreteValuationRing.adicCompletion_isDomain_isDiscreteValuationRing_isAdicComplete A₁ ϖ₁ hϖ₁irr

  let z : X₀ := (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base y
  let c₀ : A₀ →+* X₀.presheaf.stalk z :=
    (X₀.presheaf.germ ⊤ z trivial).hom.comp (toBase₀.appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom)
  let c₁ : A₁ →+* X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y) :=
    (X₁.presheaf.germ ⊤ ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y) trivial).hom.comp (f₁.appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of A₁)).inv.hom)

  let σ : AdicCompletion (maximalIdeal A₀) A₀ →+* AdicCompletion (maximalIdeal (X₀.presheaf.stalk z)) (X₀.presheaf.stalk z) :=
    e.symm.toRingHom.comp (constHom ((algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) ϖ₀) ^ w))
  have hconst : ∀ o, e (σ o) = const ((algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) ϖ₀) ^ w) o :=
    fun o => e.apply_symm_apply _
  have hσπ : σ (algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) ϖ₀) =
      algebraMap (X₀.presheaf.stalk z) (AdicCompletion (maximalIdeal (X₀.presheaf.stalk z)) (X₀.presheaf.stalk z)) (c₀ ϖ₀) := by
    apply e.injective
    rw [hconst]
    exact (he ϖ₀).symm

  let sc : X₀.presheaf.stalk z ≅ X₀.presheaf.stalk (g₁.base ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)) :=
    X₀.presheaf.stalkCongr (Inseparable.of_eq hg₁y.symm)
  let fN : X₀.presheaf.stalk z →+* X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y) := (g₁.stalkMap ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)).hom.comp sc.hom.hom
  haveI : IsLocalHom fN := RingHom.isLocalHom_comp _ _

  have hf₁y : f₁.base ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y) = closedPoint A₁ := by
    have h1 : ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))) ≫ f₁).base y = (toBase ≫ Spec.map (CommRingCat.ofHom ι₁)).base y := by
      rw [Category.assoc, Limits.pullback.condition, ← Category.assoc, he₁]
    change f₁.base ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y) = _
    rw [← Scheme.Hom.comp_apply, h1, Scheme.Hom.comp_apply, hy]
    exact Spec_closedPoint (f := CommRingCat.ofHom ι₁)
  have hfc : ∀ a : A₀, fN (c₀ a) = c₁ (ι₁' a) := by
    intro a
    change (g₁.stalkMap ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)).hom (sc.hom.hom ((X₀.presheaf.germ ⊤ z trivial).hom
      (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a)))) =
      (X₁.presheaf.germ ⊤ ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y) trivial).hom (f₁.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₁)).inv.hom (ι₁' a)))
    have h1 : sc.hom.hom ((X₀.presheaf.germ ⊤ z trivial).hom
        (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a))) =
        (X₀.presheaf.germ ⊤ (g₁.base ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)) trivial).hom
          (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a)) := by
      change (X₀.presheaf.germ ⊤ z trivial ≫ X₀.presheaf.stalkSpecializes (Inseparable.of_eq hg₁y.symm).ge).hom _ = _
      rw [TopCat.Presheaf.germ_stalkSpecializes]
    rw [h1, Scheme.Hom.germ_stalkMap_apply]
    have h2 : g₁.app ⊤ (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a)) =
        f₁.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₁)).inv.hom (ι₁' a)) := by
      change ((toBase₀.appTop ≫ g₁.appTop).hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a)) = _
      rw [← Scheme.Hom.comp_appTop, hsq.w, Scheme.Hom.comp_appTop, CommRingCat.comp_apply]
      congr 1
      change ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv ≫ (Spec.map (CommRingCat.ofHom ι₁')).appTop).hom a =
        ((CommRingCat.ofHom ι₁') ≫ (Scheme.ΓSpecIso (CommRingCat.of A₁)).inv).hom a
      rw [Scheme.ΓSpecIso_inv_naturality]
    exact congrArg _ h2
  have hϖe : ∃ v' : X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y), IsUnit v' ∧ fN (c₀ ϖ₀) = v' * c₁ ϖ₁ ^ e' :=
    ⟨vv, hvv, by rw [hfc]; exact hvve⟩
  have hres' : ∀ g : X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y), ∃ o : A₁, ¬ IsUnit (g - c₁ o) := hres₁
  have hgen' : maximalIdeal (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)) ≤
      (maximalIdeal (X₀.presheaf.stalk z)).map fN ⊔ Ideal.span {c₁ ϖ₁} := by
    refine hmgen₁.trans (sup_le_sup_right ?_ _)
    rw [show fN = (g₁.stalkMap ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)).hom.comp sc.hom.hom from rfl, ← Ideal.map_map]
    apply Ideal.map_mono
    intro m hm
    have : m = sc.hom.hom (sc.inv.hom m) := by
      rw [← CommRingCat.comp_apply, Iso.inv_hom_id]; rfl
    rw [this]
    apply Ideal.mem_map_of_mem
    exact map_nonunit sc.inv.hom m hm
  obtain ⟨σ', ι', -, -⟩ :=
    IsLocalRing.exists_ringEquiv_adicCompletion_uvCrossingModel_of_isLocalHom_of_layer
      (algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) ϖ₀) hirr0 σ (c₀ ϖ₀) hσπ w hw e hconst
      fN c₁ ϖ₁ e' hϖe hres' hgen' hdim₁
      (algebraMap A₁ (AdicCompletion (maximalIdeal A₁) A₁) ϖ₁) hirr1
      (algebraMap A₁ (AdicCompletion (maximalIdeal A₁) A₁)) rfl hjinj1 hjsur1

  have he'0 : e' ≠ 0 := by
    intro h0
    rw [h0, pow_zero, mul_one] at hvve
    have hu : IsUnit ((X₁.presheaf.germ ⊤ ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y) trivial).hom
        (f₁.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₁)).inv.hom (ι₁' ϖ₀)))) := by rw [hvve]; exact hvv
    have := (M3aGlue.isUnit_germ_appTop_iff f₁ ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y) (ι₁' ϖ₀)).1 hu
    apply this
    rw [hf₁y]
    exact map_nonunit ι₁' ϖ₀ (hϖ₀irr.not_isUnit)
  have h1ew : 1 ≤ e' * w := Nat.one_le_iff_ne_zero.2 (Nat.mul_ne_zero he'0 (by omega))
  obtain ⟨hDc, hLc, hICc⟩ := ModularCurve.UVCrossingModel.isIntegrallyClosed_of_uniformizer_pow
    (algebraMap A₁ (AdicCompletion (maximalIdeal A₁) A₁) ϖ₁) hirr1 (e' * w) h1ew
  haveI hlocι' : IsLocalHom ι'.toRingHom := ⟨fun a ha => by
    have := ha.map ι'.symm.toRingHom
    rwa [RingEquiv.toRingHom_eq_coe, RingHom.coe_coe, RingEquiv.toRingHom_eq_coe, RingHom.coe_coe,
      RingEquiv.symm_apply_apply] at this⟩
  obtain ⟨hDhat, hIChat⟩ := IsIntegrallyClosed.isDomain_and_isIntegrallyClosed_of_flat_of_isLocalHom
    ι'.toRingHom (RingHom.Flat.of_bijective ι'.bijective)
  haveI hlocc : IsLocalHom (algebraMap (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y))
      (AdicCompletion (maximalIdeal (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y))) (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)))) :=
    ⟨fun a ha => AdicCompletion.isUnit_of_isUnit_algebraMap ha⟩
  obtain ⟨-, hIC₁⟩ := IsIntegrallyClosed.isDomain_and_isIntegrallyClosed_of_flat_of_isLocalHom
    (algebraMap (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y))
      (AdicCompletion (maximalIdeal (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y))) (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y))))
    (RingHom.flat_algebraMap_iff.mpr inferInstance)

  let θ : X₁.functionField →+* X.functionField :=
    ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).stalkMap (genericPoint X)).hom.comp (X₁.presheaf.stalkSpecializes (specializes_of_eq hgen)).hom
  letI algK : Algebra X₁.functionField X.functionField := θ.toAlgebra
  letI algN : Algebra (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)) X.functionField :=
    (θ.comp (algebraMap (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)) X₁.functionField)).toAlgebra
  haveI : IsScalarTower (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)) X₁.functionField X.functionField :=
    IsScalarTower.of_algebraMap_eq (fun r => rfl)
  let πy : X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y) →+* X.presheaf.stalk y := ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).stalkMap y).hom
  haveI : Flat (e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))) := hflat
  have hπyflat : πy.Flat := AlgebraicGeometry.Flat.stalkMap (e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))) y
  have hXgen : genericPoint X ⤳ y := (genericPoint_spec X).specializes trivial
  have hcomm : ∀ r, algebraMap (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)) X.functionField r =
      algebraMap (X.presheaf.stalk y) X.functionField (πy r) := by
    intro r
    change ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).stalkMap (genericPoint X)).hom ((X₁.presheaf.stalkSpecializes (specializes_of_eq hgen)).hom
      ((X₁.presheaf.stalkSpecializes ((genericPoint_spec X₁).specializes (Set.mem_univ _))).hom r)) =
      (X.presheaf.stalkSpecializes hXgen).hom (((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).stalkMap y).hom r)
    rw [← Scheme.Hom.stalkSpecializes_stalkMap_apply (e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))) (genericPoint X) y hXgen r]
    congr 1
    change (X₁.presheaf.stalkSpecializes ((genericPoint_spec X₁).specializes (Set.mem_univ _)) ≫
      X₁.presheaf.stalkSpecializes (specializes_of_eq hgen)).hom r = _
    rw [TopCat.Presheaf.stalkSpecializes_comp]
  have hu0 : t = θ (u 0) := by have h__af := hu 0; simp at h__af; exact h__af
  have hcoeff : ∀ i : ℕ, algebraMap (X.presheaf.stalk y) X.functionField (q.coeff i) ∈
      (algebraMap X₁.functionField X.functionField).range := by
    intro i
    by_cases hi : i ≤ d
    · refine ⟨u ⟨i + 1, by omega⟩, ?_⟩
      have := hu ⟨i + 1, by omega⟩
      simp only [fam] at this
      rw [Fin.cases_succ'] at this
      exact this.symm
    · have : q.coeff i = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
      rw [this, map_zero]; exact ⟨0, map_zero _⟩
  obtain ⟨p, hp, hpq⟩ := M3aGlue.exists_map_eq_of_forall_coeff_mem_range πy hπyflat hcomm q hq hcoeff
  have hroot : Polynomial.eval₂ (algebraMap (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)) X.functionField)
      (algebraMap X₁.functionField X.functionField (u 0)) p = 0 := by
    have halg : algebraMap (X₁.presheaf.stalk ((e₁.hom ≫ Limits.pullback.fst f₁ (Spec.map (CommRingCat.ofHom ι₁))).base y)) X.functionField =
        (algebraMap (X.presheaf.stalk y) X.functionField).comp πy := RingHom.ext hcomm
    rw [halg, ← Polynomial.eval₂_map, hpq]
    change Polynomial.eval₂ _ (θ (u 0)) q = 0
    rw [← hu0]; exact hqt
  obtain ⟨r₁, hr₁⟩ := M3aGlue.mem_range_of_isIntegrallyClosed_level πy (fun r => (hcomm r).symm) hIC₁ p hp (u 0) hroot
  exact ⟨πy r₁, by rw [hr₁]; change θ (u 0) = t; exact hu0.symm⟩

end MainNL

end S_AlgebraicGeometry_isIntegrallyClosed_stalk_pullback_of_ringEquiv_adicCompletion_stalk_of_isDiscreteValuationRing
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_isIntegrallyClosed_stalk_pullback_of_ringEquiv_adicCompletion_stalk_of_isDiscreteValuationRing.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] AdicCompletion.instIsLocalRingMaximalIdeal AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue instTopologicallyFGOfFiniteType AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation ModularCurve.Gamma0Pair.isElliptic ModularCurve.instSMulAlgEquivRatPic0SubtypeLaurentSeriesMemIntermediateFieldLaurentBaseChange ModularCurve.instDistribMulActionAlgEquivRatPic0SubtypeLaurentSeriesMemIntermediateFieldLaurentBaseChange AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instDistribMulActionSubtypeProdRingAutMemSubgroupDivisor AlgebraicCurve.Pic0.instModuleZModTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instDistribMulActionTorsion AlgebraicCurve.SemilinearAut.instSMulSubtypeProdRingAutMemSubgroupPic0 AlgebraicCurve.SemilinearAut.instSMulTorsion AlgebraicCurve.SemilinearAut.instMulActionSubtypeProdRingAutMemSubgroupPlace AlgebraicCurve.SemilinearAut.instSMulCommClassZModTorsion AlgebraicCurve.SemilinearAut.instMulSemiringActionSubtypeProdRingAutMemSubgroup ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois
attribute [-simp] AlgebraicCurve.ConstantReduction.toRegularProlongation_residue AlgebraicCurve.RegularProlongation.mk.sizeOf_spec AlgebraicCurve.ConstantReduction.toRegularProlongation_integers AlgebraicCurve.RegularProlongation.mk.injEq ModularCurve.CharPReduction.coeffRed_coeff ModularCurve.CharPReduction.redLocHom_apply ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single ModularCurve.jqNModC_one ModularCurve.qExpand_coeff_mul ModularCurve.qExpandₐ_apply ModularCurve.jqN_one ModularCurve.qExpand_single ModularCurve.dedekindPsi_one ModularCurve.ModularPolynomialData.mk.sizeOf_spec ModularCurve.evalAtJ_X ModularCurve.ModularPolynomialData.mk.injEq ModularCurve.constantCoeff_jNum ModularCurve.constantCoeff_eisenstein4 ModularCurve.qExpand_C ModularCurve.coeff_jq_neg_one ModularCurve.constantCoeff_jNumQ ModularCurve.coe_nodeEquiv_symm_apply ModularCurve.frobNodePair_jOfNode ModularCurve.jOfNode_mk ModularCurve.widthOf_mk ModularCurve.frobNodePairEmb_apply ModularCurve.card_nodePairsOf ModularCurve.frobNodePair_snd ModularCurve.coe_nodeEquiv_apply ModularCurve.frobNodePair_fst ModularCurve.charLGeomModuliDictionary_single ModularCurve.specializeModuli_single ModularCurve.specializePlace_def AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply
attribute [-simp] AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint ModularCurve.gamma0PairMap_gen ModularCurve.moduliPointMapRingHom_mk ModularCurve.Gamma0Pair.mk.injEq ModularCurve.ModuliPoint.j_mk ModularCurve.Gamma0Pair.mk.sizeOf_spec ModularCurve.gamma0PairMap_toCurve WeierstrassCurve.Affine.vcY_vcYInv WeierstrassCurve.Affine.vcXInv_vcX WeierstrassCurve.Affine.Point.vcFun_zero WeierstrassCurve.Affine.vcX_vcXInv WeierstrassCurve.Affine.vcYInv_vcY WeierstrassCurve.Affine.Point.vcInvFun_zero WeierstrassCurve.ratPointHom_apply WeierstrassCurve.ratPointMap_zero ModularCurve.coe_cuspidalDivisor₀ ModularCurve.qInftyPlaceBar_toValuationSubring ModularCurve.qSeriesBar_zero ModularCurve.qSeriesBar_add ModularCurve.cuspInftyFull_toValuationSubring ModularCurve.qInftyPlaceRat_toValuationSubring ModularCurve.qSeriesBar_mul ModularCurve.qSeriesBar_div ModularCurve.qSeriesBar_eq_zero_iff ModularCurve.coe_uniformizerBar ModularCurve.qSeriesBar_pow ModularCurve.cuspInfty_toValuationSubring ModularCurve.qSeriesBar_one ModularCurve.qSeriesBar_inv ModularCurve.qSeriesBar_sub ModularCurve.qSeriesBar_neg ModularCurve.baseAut_arithmeticGalois ModularCurve.JZero.torsionGaloisRep_apply ModularCurve.coe_arithmeticRingAut_apply ModularCurve.toRingAut_arithmeticGalois AlgebraicCurve.SemilinearAut.toRingAut_inv AlgebraicCurve.SemilinearAut.smul_def AlgebraicCurve.SemilinearAut.smul_single AlgebraicCurve.SemilinearAut.smul_toValuationSubring
attribute [-simp] AlgebraicCurve.SemilinearAut.baseAut_inv AlgebraicCurve.SemilinearAut.baseAut_ofAlgAut AlgebraicCurve.SemilinearAut.toRingAut_ofAlgAut AlgebraicCurve.SemilinearAut.torsionRep_apply AlgebraicCurve.SemilinearAut.toRingAut_one AlgebraicCurve.SemilinearAut.deg_smul AlgebraicCurve.SemilinearAut.degree_smul AlgebraicCurve.SemilinearAut.coe_degZeroSMulHom AlgebraicCurve.SemilinearAut.baseAut_mul AlgebraicCurve.SemilinearAut.coe_smulValuationSubringEquiv_apply AlgebraicCurve.SemilinearAut.baseAut_one AlgebraicCurve.SemilinearAut.ofAlgAut_smul AlgebraicCurve.SemilinearAut.coe_torsion_smul AlgebraicCurve.SemilinearAut.toRingAut_mul ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul AlgebraicCurve.GluedPic0.toPic0Pair_mk AlgebraicCurve.GluedPic0.toPic0Pair_nodeUnit

set_option autoImplicit false

open AlgebraicCurve IsLocalRing CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.isIntegrallyClosed_stalk_pullback_of_ringEquiv_adicCompletion_stalk_of_isDiscreteValuationRing
    {L : Type} [Field L] (A : ValuationSubring L)
    (hrk : ∀ a b : ↥A, a ∈ maximalIdeal ↥A → b ≠ 0 → ∃ n : ℕ, b ∣ a ^ n)
    (hA : (A : Set L) ≠ Set.univ)
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsDiscreteValuationRing A₀]
    (ι : A₀ →+* ↥A) [IsLocalHom ι] (hι : Function.Injective ι)
    (hres : Function.Surjective ((IsLocalRing.residue ↥A).comp ι))
    (halg : ∀ a : ↥A, IsAlgebraic ↥(ι.range) a)
    (X₀ : Scheme.{0}) (toBase₀ : X₀ ⟶ Spec (CommRingCat.of A₀))
    [IsIntegral X₀] [IsProper toBase₀] [Flat toBase₀] [LocallyOfFinitePresentation toBase₀]
    (ϖ₀ : A₀) (hϖ₀ : maximalIdeal A₀ = Ideal.span {ϖ₀})
    (X : Scheme.{0}) (toBase : X ⟶ Spec (CommRingCat.of ↥A))
    [IsIntegral X] [IsProper toBase] [Flat toBase] [LocallyOfFinitePresentation toBase]
    (iso : X ≅ Limits.pullback toBase₀ (Spec.map (CommRingCat.ofHom ι)))
    (hiso : iso.hom ≫ Limits.pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom ι)) = toBase)

    (y : X) (hy : toBase.base y = closedPoint ↥A) (hyc : ∀ z : X, y ⤳ z → z = y)

    (hbranch : ∃ η : X, η ⤳ y ∧ η ≠ y ∧ toBase.base η = closedPoint ↥A)
    (y₀ : X₀) (hy₀ : (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι))).base y = y₀)
    [IsNoetherianRing (X₀.presheaf.stalk y₀)]
    (w : ℕ) (hw : 1 ≤ w)
    (e : AdicCompletion (maximalIdeal (X₀.presheaf.stalk y₀)) (X₀.presheaf.stalk y₀) ≃+*
        (MvPowerSeries (Fin 2) (AdicCompletion (maximalIdeal A₀) A₀) ⧸
          Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) (AdicCompletion (maximalIdeal A₀) A₀)) * MvPowerSeries.X 1 -
            MvPowerSeries.C ((algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) ϖ₀) ^ w)}))
    (he : ∀ a : A₀,
      e (algebraMap (X₀.presheaf.stalk y₀) _
          ((X₀.presheaf.germ ⊤ y₀ trivial).hom (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a)))) =
        Ideal.Quotient.mk _ (MvPowerSeries.C (algebraMap A₀ (AdicCompletion (maximalIdeal A₀) A₀) a))) :
    IsIntegrallyClosed (X.presheaf.stalk y) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIntegrallyClosed_stalk_pullback_of_ringEquiv_adicCompletion_stalk_of_isDiscreteValuationRing.solution

end
