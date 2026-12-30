module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
public import Definitions.Def_AlgebraicCurve_SymmetricPower
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_WeierstrassLevelComponents
public import Definitions.Def_WeierstrassCurve_SectionAtOrigin
public import Definitions.Def_WeierstrassCurve_DrinfeldTransportPin
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import Definitions.Def_FormalGroup_NSeries
public import Theorems.Thm_FormalGroup_exists_ringHom_evalSeries_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_DrinfeldGlobal_originW_eq_evalSeries_formalW_originParam_of_isOriginChartSection

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal IsLocalRing

attribute [local instance] MvPolynomial.gradedAlgebra

namespace OSUniqAux

open HomogeneousLocalization MvPolynomial HomogeneousIdealQuotientGrading

section AwayCongr

variable {A : Type u} {σ : Type*} [CommRing A] [SetLike σ A] [AddSubgroupClass σ A]
  (𝒜 : ℕ → σ) [GradedRing 𝒜]

end AwayCongr

section Model

variable {T : Type u} [CommRing T] (W : WeierstrassCurve.Projective T)

lemma coe_algebraMap_zero (t : T) :
    ((algebraMap T ((projModelGradingCR W) 0) t : (projModelGradingCR W) 0) : ProjModelRingCR W) = cls W (C t) := by
  rw [SetLike.GradeZero.coe_algebraMap]; rfl

lemma apply_sc_eq (P : Section W) (χ : OriginChartRing W →+* T)
    (hχ : IsOriginChartSection P χ) (t : T) :
    χ (fromZeroRingHom (projModelGradingCR W) _ (algebraMap T ((projModelGradingCR W) 0) t)) = t := by
  have h := P.2
  rw [hχ] at h
  simp only [projModelStrCR, Category.assoc, Proj.awayι_toSpecZero_assoc, ← Spec.map_comp] at h
  have h2 : Spec.map (CommRingCat.ofHom (algebraMap T ((projModelGradingCR W) 0)) ≫
      CommRingCat.ofHom (fromZeroRingHom (projModelGradingCR W) _) ≫ CommRingCat.ofHom χ) =
      Spec.map (𝟙 _) := by rw [Spec.map_id]; exact h
  have h3 := Spec.map_injective h2
  have h4 := congrArg (fun g : CommRingCat.of T ⟶ CommRingCat.of T => g.hom t) h3
  exact h4

end Model

section Ext
variable {T : Type u} [CommRing T] (W : WeierstrassCurve.Projective T)

noncomputable def sc (t : T) : OriginChartRing W :=
  fromZeroRingHom (projModelGradingCR W) _ (algebraMap T ((projModelGradingCR W) 0) t)

theorem originChart_relation :
    zOverY W + sc W W.a₁ * xOverY W * zOverY W + sc W W.a₃ * zOverY W ^ 2 =
      xOverY W ^ 3 + sc W W.a₂ * xOverY W ^ 2 * zOverY W + sc W W.a₄ * xOverY W * zOverY W ^ 2 +
        sc W W.a₆ * zOverY W ^ 3 := by
  have hY : coord W 1 ∈ projModelGradingCR W 1 := coord_mem W 1
  apply val_injective
  have hu : IsUnit (algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1))) (coord W 1)) :=
    IsLocalization.Away.algebraMap_isUnit (coord W 1)
  have hx : algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1))) (coord W 1) * (xOverY W).val =
      algebraMap _ _ (coord W 0) := by
    show _ * (Localization.mk (coord W 0) ⟨coord W 1 ^ 1, ⟨1, rfl⟩⟩ : Localization.Away (coord W 1)) = _
    have h1 : (Localization.mk (coord W 0) ⟨coord W 1 ^ 1, ⟨1, rfl⟩⟩ : Localization.Away (coord W 1)) *
        algebraMap _ _ (coord W 1 ^ 1) = algebraMap _ _ (coord W 0) := by
      rw [Localization.mk_eq_mk']; exact IsLocalization.mk'_spec _ _ _
    rw [map_pow (algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1)))),
      pow_one ((algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1)))) (coord W 1))] at h1
    rw [mul_comm]; exact h1
  have hv : algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1))) (coord W 1) * (zOverY W).val =
      algebraMap _ _ (coord W 2) := by
    show _ * (Localization.mk (coord W 2) ⟨coord W 1 ^ 1, ⟨1, rfl⟩⟩ : Localization.Away (coord W 1)) = _
    have h1 : (Localization.mk (coord W 2) ⟨coord W 1 ^ 1, ⟨1, rfl⟩⟩ : Localization.Away (coord W 1)) *
        algebraMap _ _ (coord W 1 ^ 1) = algebraMap _ _ (coord W 2) := by
      rw [Localization.mk_eq_mk']; exact IsLocalization.mk'_spec _ _ _
    rw [map_pow (algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1)))),
      pow_one ((algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1)))) (coord W 1))] at h1
    rw [mul_comm]; exact h1
  have hsc : ∀ t : T, (sc W t).val =
      algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1)))
        (Ideal.Quotient.mk (projModelHomogeneousIdealCR W).toIdeal (MvPolynomial.C t)) := by
    intro t
    change Localization.mk _ _ = algebraMap _ _ _
    rw [← Localization.mk_one_eq_algebraMap]
    show Localization.mk ((algebraMap T ((projModelGradingCR W) 0) t : (projModelGradingCR W) 0) : ProjModelRingCR W) _ = _
    rw [coe_algebraMap_zero]
    rfl

  have hrel : (algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1))))
      (Ideal.Quotient.mk (projModelHomogeneousIdealCR W).toIdeal W.polynomial) = 0 := by
    have : Ideal.Quotient.mk (projModelHomogeneousIdealCR W).toIdeal W.polynomial = 0 :=
      Ideal.Quotient.eq_zero_iff_mem.mpr (by rw [projModelHomogeneousIdealCR_toIdeal]; exact Ideal.subset_span rfl)
    rw [this, map_zero]
  have e : W.polynomial = MvPolynomial.X 1 ^ 2 * MvPolynomial.X 2 + MvPolynomial.C W.a₁ * MvPolynomial.X 0 * MvPolynomial.X 1 * MvPolynomial.X 2
      + MvPolynomial.C W.a₃ * MvPolynomial.X 1 * MvPolynomial.X 2 ^ 2
      - (MvPolynomial.X 0 ^ 3 + MvPolynomial.C W.a₂ * MvPolynomial.X 0 ^ 2 * MvPolynomial.X 2
        + MvPolynomial.C W.a₄ * MvPolynomial.X 0 * MvPolynomial.X 2 ^ 2 + MvPolynomial.C W.a₆ * MvPolynomial.X 2 ^ 3) := rfl
  rw [e] at hrel
  simp only [RingHom.map_sub, RingHom.map_add, RingHom.map_mul, RingHom.map_pow] at hrel
  simp only [val_add, val_mul, val_pow, hsc]
  rw [← hx, ← hv] at hrel
  apply (hu.pow 3).mul_left_cancel
  linear_combination hrel

theorem originChart_v_unique {S : Type u} [CommRing S] [IsLocalRing S] (a₁ a₂ a₃ a₄ a₆ x v v' : S)
    (hx : x ∈ IsLocalRing.maximalIdeal S) (hv : v ∈ IsLocalRing.maximalIdeal S) (hv' : v' ∈ IsLocalRing.maximalIdeal S)
    (h : v + a₁ * x * v + a₃ * v ^ 2 = x ^ 3 + a₂ * x ^ 2 * v + a₄ * x * v ^ 2 + a₆ * v ^ 3)
    (h' : v' + a₁ * x * v' + a₃ * v' ^ 2 = x ^ 3 + a₂ * x ^ 2 * v' + a₄ * x * v' ^ 2 + a₆ * v' ^ 3) :
    v = v' := by
  set B := 1 + a₁ * x + a₃ * (v + v') - a₂ * x ^ 2 - a₄ * x * (v + v') - a₆ * (v ^ 2 + v * v' + v' ^ 2) with hB
  have hprod : (v - v') * B = 0 := by rw [hB]; linear_combination h - h'
  have hBunit : IsUnit B := by
    rw [← IsLocalRing.notMem_maximalIdeal]
    intro hBm
    have h1 : B - 1 ∈ IsLocalRing.maximalIdeal S := by
      rw [hB]
      have := Ideal.add_mem _ (Ideal.add_mem _ (Ideal.mul_mem_left _ a₁ hx)
        (Ideal.mul_mem_left _ a₃ (Ideal.add_mem _ hv hv')))
        (Submodule.neg_mem _ (Ideal.add_mem _ (Ideal.add_mem _ (Ideal.mul_mem_left _ (a₂ * x) hx)
          (Ideal.mul_mem_left _ (a₄ * x) (Ideal.add_mem _ hv hv')))
          (Ideal.mul_mem_left _ a₆ (Ideal.add_mem _ (Ideal.add_mem _ (Ideal.mul_mem_left _ v hv) (Ideal.mul_mem_left _ v hv'))
            (Ideal.mul_mem_left _ v' hv')))))
      convert this using 1; ring
    have : (1 : S) ∈ IsLocalRing.maximalIdeal S := by
      have := Ideal.sub_mem _ hBm h1; simpa using this
    exact (IsLocalRing.maximalIdeal.isMaximal S).ne_top (Ideal.eq_top_of_isUnit_mem _ this isUnit_one)
  exact sub_eq_zero.mp (hBunit.mul_left_eq_zero.mp hprod)

end Ext

end OSUniqAux

open OSUniqAux HomogeneousLocalization in
theorem solution
    {T : Type u} [CommRing T] [IsLocalRing T] [IsAdicComplete (maximalIdeal T) T]
    (W : WeierstrassCurve T) (P : Section W) (χ : OriginChartRing W →+* T) (hPχ : IsOriginChartSection P χ)
    (hz : originParam χ ∈ maximalIdeal T) (hw : originW χ ∈ maximalIdeal T) :
    originW χ = (letI : WithIdeal T := ⟨maximalIdeal T⟩; FormalGroup.evalSeries W.formalW (originParam χ)) := by
  obtain ⟨e, he, hep⟩ := FormalGroup.exists_ringHom_evalSeries_eq (maximalIdeal T) (originParam χ) hz
  rw [he]
  have eX : e PowerSeries.X = originParam χ := by
    have := hep Polynomial.X; rwa [Polynomial.coe_X, Polynomial.eval_X] at this
  have eC : ∀ a : T, e (PowerSeries.C a) = a := fun a => by
    have := hep (Polynomial.C a); rwa [Polynomial.coe_C, Polynomial.eval_C] at this

  have hVrel : e W.formalW = originParam χ ^ 3 + W.a₁ * originParam χ * e W.formalW + W.a₂ * originParam χ ^ 2 * e W.formalW
      + W.a₃ * e W.formalW ^ 2 + W.a₄ * originParam χ * e W.formalW ^ 2 + W.a₆ * e W.formalW ^ 3 := by
    have h := congrArg e W.formalW_eq
    simp only [map_add, map_mul, map_pow, eX, eC] at h
    exact h
  have hVm : e W.formalW ∈ maximalIdeal T := by
    obtain ⟨g, hg⟩ := W.X_dvd_formalW
    rw [hg, map_mul, eX]
    exact Ideal.mul_mem_right _ _ hz

  have hsc : ∀ t : T, χ (sc W t) = t := fun t => apply_sc_eq W P χ hPχ t
  have hrel := congrArg χ (originChart_relation W)
  simp only [map_add, map_mul, map_pow, hsc] at hrel

  have hx : χ (xOverY W) ∈ maximalIdeal T := by
    have : χ (xOverY W) = -originParam χ := by simp [originParam]
    rw [this]; exact Submodule.neg_mem _ hz
  have hv : χ (zOverY W) ∈ maximalIdeal T := by
    have : χ (zOverY W) = -originW χ := by simp [originW]
    rw [this]; exact Submodule.neg_mem _ hw
  have key := originChart_v_unique W.a₁ W.a₂ W.a₃ W.a₄ W.a₆ (χ (xOverY W)) (χ (zOverY W)) (-(e W.formalW)) hx hv
    (Submodule.neg_mem _ hVm) hrel (by
      have ex : χ (xOverY W) = -originParam χ := by simp [originParam]
      rw [ex]
      linear_combination (-1 : T) * hVrel)
  show -χ (zOverY W) = e W.formalW
  rw [key, neg_neg]
