module
public import Mathlib
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import Definitions.Def_ModularCurve_ComplexPlaceDictionary
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Theorems.Thm_ModularCurve_exists_complexPlaceDictionary
public import Theorems.Thm_ModularCurve_ComplexPlaceDictionary_exists_analyticAt_eventuallyEq_realize
public import Theorems.Thm_AlgebraicCurve_Place_evalAt_map_eq_of_comap_eq
public import Theorems.Thm_ModularCurve_tendsto_realize_atImInfty_coeff_zero
public import Theorems.Thm_ModularCurve_exists_analyticAt_realize_eq_qParam_zpow_mul
public import Theorems.Thm_ModularCurve_evalAt_qInftyPlaceBar_eq_coeff_zero
public import Theorems.Thm_AlgebraicCurve_Place_mk_mem_maximalIdeal_iff
public import Theorems.Thm_AlgebraicCurve_Place_exists_toValuationSubring_eq_comap_ringHom_of_isSeparable
public import Theorems.Thm_ModularCurve_finiteDimensional_adjoin_coeffEmb_jq_full
public import Theorems.Thm_ModularCurve_isCurveOver_modularFunctionFieldBar
public import Theorems.Thm_AlgebraicCurve_Place_isRational_iff_deg_eq_one
public import Theorems.Thm_ModularCurve_coeffMap_mem_laurentBaseChange_of_ringHom
public import Theorems.Thm_AlgebraicCurve_Place_ordDiff_D_nonneg
public import Theorems.Thm_AlgebraicCurve_Place_ordDiff_smul
public import Theorems.Thm_AlgebraicCurve_Place_ordDiff_zero
public import Theorems.Thm_ModularCurve_isSeparable_adjoin_coeffEmb_jq_full
public import Theorems.Thm_ModularCurve_qExpansionDiffAlong_D
public import Theorems.Thm_ModularCurve_qExpansionDiffAlong_smul
public import Theorems.Thm_ModularCurve_transcendental_coeffEmb_jq
public import Theorems.Thm_AlgebraicCurve_Place_min_ord_le_ord_add
public import Theorems.Thm_AlgebraicCurve_Place_exists_place_laurentBaseChange_of_deg_eq_one
public import Theorems.Thm_AlgebraicCurve_Place_exists_algHom_laurentSeries_order_eq_ord
public import Theorems.Thm_AlgebraicCurve_Place_exists_ord_mul_eq_order_of_algHom_laurentSeries
public import Theorems.Thm_ModularCurve_order_coeffMap
public import Theorems.Thm_ModularCurve_order_sum_algebraMap_mul_coeffMap
public import Theorems.Thm_ModularCurve_ComplexPlaceDictionary_exists_pt_eq_of_mem
public import Theorems.Thm_ModularCurve_deg_eq_one_modularFunctionFieldBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_exists_seq_place_tendsto_evalAt
attribute [-instance] AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy ModularCurve.PhiGen.instNeZeroPhiGenCosetA
attribute [-simp] ModularCurve.jqNModC_one ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.mulAdele_apply AlgebraicCurve.residuePairing_apply_coe AlgebraicCurve.mem_adeleBdd AlgebraicCurve.weilSmul_one AlgebraicCurve.diagonalHom_apply AlgebraicCurve.weilSmul_apply AlgebraicCurve.adeleSpaceMul_coe AlgebraicCurve.mulAdele_one ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply
attribute [-simp] ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero
attribute [-simp] ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.coe_heckeBetaBarRingHom ModularCurve.coe_heckeBetaBar ModularCurve.coe_heckeAlphaBar HahnSeries.ramScale_apply

set_option maxHeartbeats 4000000
set_option synthInstance.maxHeartbeats 80000

set_option autoImplicit false

open UpperHalfPlane Filter AlgebraicCurve ModularCurve
open scoped Topology

noncomputable section

namespace APPR

abbrev FB (N : ℕ) : Type := ↥(modularFunctionFieldBar N)

abbrev FC (N : ℕ) : Type := ↥(laurentBaseChange ℂ (modularFunctionFieldFull N))

def jB (N : ℕ) [NeZero N] : FB N :=
  ⟨coeffEmb (AlgebraicClosure ℚ) jq, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jq_mem_full N)⟩

def jC (N : ℕ) [NeZero N] : FC N :=
  ⟨coeffEmb ℂ jq, coeffEmb_mem_laurentBaseChange ℂ (jq_mem_full N)⟩

def phi (N : ℕ) (σ : AlgebraicClosure ℚ →+* ℂ) : FB N →+* FC N where
  toFun y := ⟨coeffMap σ (y : LaurentSeries (AlgebraicClosure ℚ)),
    coeffMap_mem_laurentBaseChange_of_ringHom σ (modularFunctionFieldFull N) y.2⟩
  map_one' := Subtype.ext (by simp)
  map_mul' a b := Subtype.ext (by simp)
  map_zero' := Subtype.ext (by simp)
  map_add' a b := Subtype.ext (by simp)

variable {N : ℕ}

@[scoped simp] theorem coe_phi (σ : AlgebraicClosure ℚ →+* ℂ) (y : FB N) :
    ((phi N σ y : FC N) : LaurentSeries ℂ) = coeffMap σ (y : LaurentSeries (AlgebraicClosure ℚ)) := rfl

theorem phi_algebraMap (σ : AlgebraicClosure ℚ →+* ℂ) (c : AlgebraicClosure ℚ) :
    phi N σ (algebraMap (AlgebraicClosure ℚ) (FB N) c) = algebraMap ℂ (FC N) (σ c) := by
  apply Subtype.ext
  show coeffMap σ (algebraMap (AlgebraicClosure ℚ) (LaurentSeries (AlgebraicClosure ℚ)) c) =
    algebraMap ℂ (LaurentSeries ℂ) (σ c)
  rw [algebraMap_laurentSeries_eq_single, algebraMap_laurentSeries_eq_single, coeffMap_single]

theorem phi_ne_zero (σ : AlgebraicClosure ℚ →+* ℂ) {y : FB N} (hy : y ≠ 0) : phi N σ y ≠ 0 :=
  (map_ne_zero_iff _ (phi N σ).injective).mpr hy

theorem phi_jB [NeZero N] (σ : AlgebraicClosure ℚ →+* ℂ) : phi N σ (jB N) = jC N := by
  apply Subtype.ext
  show coeffMap σ (coeffEmb (AlgebraicClosure ℚ) jq) = coeffEmb ℂ jq
  rw [coeffEmb, coeffEmb, coeffMap_coeffMap]
  exact coeffMap_congr (Subsingleton.elim _ _) jq

theorem coeff_jC_neg_one [NeZero N] : ((jC N : FC N) : LaurentSeries ℂ).coeff (-1) = 1 := by
  show (coeffEmb ℂ jq).coeff (-1) = 1
  rw [coeffEmb_coeff, coeff_jq_neg_one, map_one]

theorem mem_pt_of_continuousAt [NeZero N] (D : ComplexPlaceDictionary N) (τ : ℍ) (x : FC N)
    (hc : ContinuousAt (fun z : ℍ => realize N (x : LaurentSeries ℂ) z) τ) :
    x ∈ (D.pt τ).toValuationSubring := by
  rw [D.mem_pt_iff]
  exact Filter.IsBoundedUnder.mono nhdsWithin_le_nhds hc.norm.isBoundedUnder_le

theorem evalAt_pt_eq_realize [NeZero N] (D : ComplexPlaceDictionary N) (τ : ℍ) (x : FC N)
    (hx : x ∈ (D.pt τ).toValuationSubring)
    (hc : ContinuousAt (fun z : ℂ => realize N (x : LaurentSeries ℂ) (ofComplex z)) (τ : ℂ)) :
    (D.pt τ).evalAt x = realize N (x : LaurentSeries ℂ) τ := by
  obtain ⟨g, hg, heq, hval⟩ := D.exists_analyticAt_eventuallyEq_realize τ x hx
  have h1 : Tendsto (fun z : ℂ => realize N (x : LaurentSeries ℂ) (ofComplex z)) (𝓝[≠] (τ : ℂ))
      (𝓝 (realize N (x : LaurentSeries ℂ) (ofComplex (τ : ℂ)))) :=
    hc.tendsto.mono_left nhdsWithin_le_nhds
  have h2 : Tendsto (fun z : ℂ => realize N (x : LaurentSeries ℂ) (ofComplex z)) (𝓝[≠] (τ : ℂ))
      (𝓝 (g τ)) :=
    (hg.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr' heq.symm
  rw [← hval, ← tendsto_nhds_unique h1 h2, ofComplex_apply]

theorem isRational_FB [NeZero N] (v : Place (AlgebraicClosure ℚ) (FB N)) : v.IsRational := by
  haveI := ModularCurve.isCurveOver_modularFunctionFieldBar N
  exact (AlgebraicCurve.Place.isRational_iff_deg_eq_one v).mpr (IsCurveOver.deg_eq_one_of_isAlgClosed v)

set_option synthInstance.maxHeartbeats 800000 in

theorem exists_place_comap [NeZero N] (σ : AlgebraicClosure ℚ →+* ℂ)
    (w : Place ℂ (FC N)) (hw : ∃ y : FB N, phi N σ y ∉ w.toValuationSubring) :
    ∃ v : Place (AlgebraicClosure ℚ) (FB N),
      v.toValuationSubring = w.toValuationSubring.comap (phi N σ) := by
  haveI : FiniteDimensional (IntermediateField.adjoin (AlgebraicClosure ℚ) ({jB N} : Set (FB N))) (FB N) :=
    ModularCurve.finiteDimensional_adjoin_coeffEmb_jq_full (AlgebraicClosure ℚ) N
  haveI : Algebra.IsSeparable
      (IntermediateField.adjoin (AlgebraicClosure ℚ) ({jB N} : Set (FB N))) (FB N) := by
    first
      | infer_instance
      | exact Algebra.IsSeparable.of_finite _ _
      | exact Algebra.IsAlgebraic.isSeparable_of_perfectField
  exact AlgebraicCurve.Place.exists_toValuationSubring_eq_comap_ringHom_of_isSeparable (jB N) (phi N σ)
    w.toValuationSubring (fun a => by rw [phi_algebraMap]; exact w.algebraMap_mem' _) hw

theorem evalAt_transport [NeZero N] (σ : AlgebraicClosure ℚ →+* ℂ)
    (v : Place (AlgebraicClosure ℚ) (FB N)) (w : Place ℂ (FC N))
    (h : v.toValuationSubring = w.toValuationSubring.comap (phi N σ))
    {y : FB N} (hy : y ∈ v.toValuationSubring) :
    σ (v.evalAt y) = w.evalAt (phi N σ y) :=
  (AlgebraicCurve.Place.evalAt_map_eq_of_comap_eq σ (phi N σ) (phi_algebraMap σ) v w h.symm
    (isRational_FB v) hy).symm

theorem modularForm_eventually_ne_zero (N : ℕ) {k : ℤ}
    (h : ModularForm (CongruenceSubgroup.Gamma0 N) k) (hh0 : h ≠ 0) (τ : ℍ) :
    ∀ᶠ z in 𝓝[≠] (τ : ℂ), (h : ℍ → ℂ) (ofComplex z) ≠ 0 := by
  set f : ℂ → ℂ := (h : ℍ → ℂ) ∘ ofComplex with hf
  have hU : IsOpen {z : ℂ | 0 < z.im} := isOpen_lt continuous_const Complex.continuous_im
  have hdiff : DifferentiableOn ℂ f {z : ℂ | 0 < z.im} := fun z hz =>
    (UpperHalfPlane.mdifferentiableAt_iff.mp (ModularFormClass.holo h ⟨z, hz⟩)).differentiableWithinAt
  have hana : AnalyticOnNhd ℂ f {z : ℂ | 0 < z.im} := hdiff.analyticOnNhd hU
  have hτ : (τ : ℂ) ∈ {z : ℂ | 0 < z.im} := τ.im_pos
  rcases (hana _ hτ).eventually_eq_zero_or_eventually_ne_zero with hzero | hne
  · exfalso
    apply hh0
    have hEq := hana.eqOn_zero_of_preconnected_of_eventuallyEq_zero
      (convex_halfSpace_im_gt 0).isPreconnected hτ hzero
    apply DFunLike.ext
    intro τ'
    have := hEq τ'.im_pos
    simp only [hf, Function.comp_apply, ofComplex_apply] at this
    exact this
  · exact hne

theorem realize_sub_const_nhds [NeZero N] (x : FC N) (c : ℂ) (τ : ℍ) :
    ∀ᶠ z in 𝓝[≠] (τ : ℂ),
      realize N ((x - algebraMap ℂ (FC N) c : FC N) : LaurentSeries ℂ) (ofComplex z) =
        realize N (x : LaurentSeries ℂ) (ofComplex z) - c := by
  obtain ⟨k, g, h, hh0, hxhg⟩ :=
    ModularCurve.exists_modularForm_mul_qExpansion_eq_of_mem_laurentBaseChange N (x : LaurentSeries ℂ) x.2
  have hΓ : (1 : ℝ) ∈ ((CongruenceSubgroup.Gamma0 N).map
      (Matrix.SpecialLinearGroup.mapGL ℝ)).strictPeriods := by
    rw [CongruenceSubgroup.strictPeriods_Gamma0]; exact AddSubgroup.mem_zmultiples _
  have hfun1 : ((g - c • h : ModularForm _ k) : ℍ → ℂ) =
      (g : ℍ → ℂ) - ((c • h : ModularForm _ k) : ℍ → ℂ) := by
    ext; simp
  have hfun2 : ((c • h : ModularForm _ k) : ℍ → ℂ) = c • (h : ℍ → ℂ) := by
    ext; simp
  have hpres : ((x - algebraMap ℂ (FC N) c : FC N) : LaurentSeries ℂ) *
      ((qExpansion 1 (h : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ) =
      ((qExpansion 1 ((g - c • h : ModularForm _ k) : ℍ → ℂ) : PowerSeries ℂ) : LaurentSeries ℂ) := by
    have hcoe : ((x - algebraMap ℂ (FC N) c : FC N) : LaurentSeries ℂ) =
        (x : LaurentSeries ℂ) - algebraMap ℂ (LaurentSeries ℂ) c := by
      first | rfl | simp
    rw [hcoe, sub_mul, hxhg, hfun1, ModularFormClass.qExpansion_sub one_pos hΓ, hfun2,
      ModularFormClass.qExpansion_smul one_pos hΓ, map_sub, PowerSeries.smul_eq_C_mul, map_mul,
      HahnSeries.ofPowerSeries_C, HahnSeries.C_apply, ← algebraMap_laurentSeries_eq_single]
  filter_upwards [modularForm_eventually_ne_zero N h hh0 τ] with z hz
  rw [ModularCurve.realize_eq_div N (g - c • h) h _ hpres _ hz,
    ModularCurve.realize_eq_div N g h _ hxhg _ hz, hfun1, hfun2]
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  rw [sub_div, mul_div_cancel_right₀ _ hz]

theorem germ [NeZero N] (D : ComplexPlaceDictionary N) (τ : ℍ) (x : FC N)
    (hx : x ∈ (D.pt τ).toValuationSubring) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g (τ : ℂ) ∧ g (τ : ℂ) = (D.pt τ).evalAt x ∧
      ((fun z : ℂ => realize N (x : LaurentSeries ℂ) (ofComplex z)) =ᶠ[𝓝[≠] (τ : ℂ)] g) ∧
      ∀ᶠ z in 𝓝[≠] (τ : ℂ), ∃ hz : 0 < z.im,
        x ∈ (D.pt ⟨z, hz⟩).toValuationSubring ∧ (D.pt ⟨z, hz⟩).evalAt x = g z := by
  obtain ⟨g, hg, heq, hval⟩ := D.exists_analyticAt_eventuallyEq_realize τ x hx
  refine ⟨g, hg, hval, heq, ?_⟩

  obtain ⟨ε, hε, hball⟩ : ∃ ε > 0, ∀ z : ℂ, dist z (τ : ℂ) < ε → z ≠ (τ : ℂ) →
      realize N (x : LaurentSeries ℂ) (ofComplex z) = g z := by
    have h1 := heq
    rw [Filter.EventuallyEq, eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at h1
    obtain ⟨ε, hε, h1⟩ := h1
    exact ⟨ε, hε, fun z hz hne => h1 hz hne⟩
  have hpos : ∀ᶠ z in 𝓝 (τ : ℂ), 0 < z.im :=
    (isOpen_lt continuous_const Complex.continuous_im).mem_nhds τ.im_pos
  have hball' : ∀ᶠ z in 𝓝 (τ : ℂ), dist z (τ : ℂ) < ε := Metric.ball_mem_nhds _ hε
  have hmem : ∀ᶠ z in 𝓝[≠] (τ : ℂ), z ≠ (τ : ℂ) := eventually_mem_nhdsWithin
  filter_upwards [(hg.eventually_analyticAt.and (hpos.and hball')).filter_mono nhdsWithin_le_nhds, hmem]
    with z ⟨hgz, hzim, hzd⟩ hzne
  refine ⟨hzim, ?_⟩

  have hloc : (fun w : ℂ => realize N (x : LaurentSeries ℂ) (ofComplex w)) =ᶠ[𝓝 z] g := by
    have hopen : IsOpen (Metric.ball (τ : ℂ) ε ∩ {(τ : ℂ)}ᶜ) := Metric.isOpen_ball.inter isOpen_compl_singleton
    filter_upwards [hopen.mem_nhds ⟨hzd, hzne⟩] with w ⟨hw1, hw2⟩
    exact hball w hw1 hw2
  have hcC : ContinuousAt (fun w : ℂ => realize N (x : LaurentSeries ℂ) (ofComplex w)) z :=
    (continuousAt_congr hloc).mpr hgz.continuousAt
  have hzc : ((⟨z, hzim⟩ : ℍ) : ℂ) = z := rfl
  have hcH : ContinuousAt (fun w : ℍ => realize N (x : LaurentSeries ℂ) w) ⟨z, hzim⟩ := by
    have h2 : (fun w : ℍ => realize N (x : LaurentSeries ℂ) w) =
        (fun w : ℂ => realize N (x : LaurentSeries ℂ) (ofComplex w)) ∘ ((↑) : ℍ → ℂ) := by
      ext w
      simp [ofComplex_apply]
    rw [h2]
    exact hcC.comp UpperHalfPlane.continuous_coe.continuousAt
  have hxmem : x ∈ (D.pt ⟨z, hzim⟩).toValuationSubring := mem_pt_of_continuousAt D _ _ hcH
  refine ⟨hxmem, ?_⟩
  rw [evalAt_pt_eq_realize D _ _ hxmem hcC, ← hball z hzd hzne, UpperHalfPlane.ofComplex_apply_of_im_pos hzim]

theorem germ_eventually_ne_zero [NeZero N] (D : ComplexPlaceDictionary N) (τ : ℍ) (x : FC N)
    (hx0 : x ≠ 0) {g : ℂ → ℂ} (hg : AnalyticAt ℂ g (τ : ℂ))
    (heq : (fun z : ℂ => realize N (x : LaurentSeries ℂ) (ofComplex z)) =ᶠ[𝓝[≠] (τ : ℂ)] g) :
    ∀ᶠ z in 𝓝[≠] (τ : ℂ), g z ≠ 0 := by
  rcases hg.eventually_eq_zero_or_eventually_ne_zero with hzero | hne
  · exfalso
    have hmer := D.meromorphicOrderAt_realize τ x hx0
    rw [meromorphicOrderAt_congr heq] at hmer
    have htop : meromorphicOrderAt g (τ : ℂ) = ⊤ :=
      meromorphicOrderAt_eq_top_iff.mpr (hzero.filter_mono nhdsWithin_le_nhds)
    rw [htop] at hmer
    exact WithTop.top_ne_coe hmer
  · exact hne

theorem ord_pt_pos' [NeZero N] (D : ComplexPlaceDictionary N) (τ : ℍ) (x : FC N) (hx : x ≠ 0)
    (F : ℂ → ℂ) (hF : AnalyticAt ℂ F (τ : ℂ)) (hF0 : F (τ : ℂ) = 0)
    (heq : (fun z : ℂ => realize N (x : LaurentSeries ℂ) (ofComplex z)) =ᶠ[𝓝[≠] (τ : ℂ)] F) :
    0 < (D.pt τ).ord x := by
  have hmer := D.meromorphicOrderAt_realize τ x hx
  rw [meromorphicOrderAt_congr heq, hF.meromorphicOrderAt_eq] at hmer
  have hne0 : analyticOrderAt F (τ : ℂ) ≠ 0 := by
    rw [Ne, hF.analyticOrderAt_eq_zero]
    exact fun h => h hF0
  have he : 0 < (D.ramification τ : ℤ) := by exact_mod_cast D.ramification_pos τ
  induction ha : analyticOrderAt F (τ : ℂ) using ENat.recTopCoe with
  | top =>
    exfalso
    rw [ha, ENat.map_top] at hmer
    exact WithTop.top_ne_coe hmer
  | coe n =>
    rw [ha] at hmer hne0
    have hn0 : n ≠ 0 := by simpa using hne0
    have hn' : (n : ℤ) = (D.ramification τ : ℤ) * (D.pt τ).ord x := by
      have h2 : ((n : ℤ) : WithTop ℤ) = (((D.ramification τ : ℤ) * (D.pt τ).ord x : ℤ) : WithTop ℤ) := hmer
      exact_mod_cast h2
    exact pos_of_mul_pos_right (by rw [← hn']; exact_mod_cast Nat.pos_of_ne_zero hn0) he.le

theorem evalAt_pt_sub_const [NeZero N] (D : ComplexPlaceDictionary N) (τ : ℍ) (x : FC N)
    (hx : x ∈ (D.pt τ).toValuationSubring) (c : ℂ) :
    (x - algebraMap ℂ (FC N) c : FC N) ∈ (D.pt τ).toValuationSubring ∧
    (D.pt τ).evalAt (x - algebraMap ℂ (FC N) c : FC N) = (D.pt τ).evalAt x - c := by
  have hmem : (x - algebraMap ℂ (FC N) c : FC N) ∈ (D.pt τ).toValuationSubring :=
    sub_mem hx ((D.pt τ).algebraMap_mem' _)
  refine ⟨hmem, ?_⟩
  obtain ⟨g, hg, hgval, hgeq, -⟩ := germ D τ x hx
  obtain ⟨g', hg', hg'val, hg'eq, -⟩ := germ D τ _ hmem
  have h3 : g' =ᶠ[𝓝[≠] (τ : ℂ)] fun z => g z - c := by
    filter_upwards [hgeq, hg'eq, realize_sub_const_nhds x c τ] with z h1 h2 h3
    rw [← h2, h3, h1]
  have h4 : Tendsto g' (𝓝[≠] (τ : ℂ)) (𝓝 (g' τ)) := hg'.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
  have h5 : Tendsto g' (𝓝[≠] (τ : ℂ)) (𝓝 (g τ - c)) :=
    ((hg.continuousAt.sub continuousAt_const).tendsto.mono_left nhdsWithin_le_nhds).congr' h3.symm
  rw [← hg'val, ← hgval, tendsto_nhds_unique h4 h5]

set_option maxHeartbeats 1600000 in

theorem ne_of_ord_pos' [NeZero N] (D : ComplexPlaceDictionary N) (σ : AlgebraicClosure ℚ →+* ℂ)
    {τ₁ τ₂ : ℍ} {c₁ c₂ : AlgebraicClosure ℚ} (hc : c₁ ≠ c₂)
    (v₁ v₂ : Place (AlgebraicClosure ℚ) (FB N))
    (h₁ : v₁.toValuationSubring = (D.pt τ₁).toValuationSubring.comap (phi N σ))
    (h₂ : v₂.toValuationSubring = (D.pt τ₂).toValuationSubring.comap (phi N σ))
    (o₁ : 0 < (D.pt τ₁).ord (phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) c₁)))
    (o₂ : 0 < (D.pt τ₂).ord (phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) c₂))) :
    v₁ ≠ v₂ := by
  intro heqv
  have hx₁ : phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) c₁) ≠ 0 :=
    fun h => by rw [h, Place.ord_zero] at o₁; exact lt_irrefl _ o₁
  have hx₂ : phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) c₂) ≠ 0 :=
    fun h => by rw [h, Place.ord_zero] at o₂; exact lt_irrefl _ o₂
  have h1 : (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) c₂)⁻¹ ∉ v₂.toValuationSubring := by
    rw [h₂, ValuationSubring.mem_comap, map_inv₀,
      AlgebraicCurve.Place.mem_iff_ord_nonneg _ (inv_ne_zero hx₂), Place.ord_inv]
    omega
  rw [← heqv, h₁, ValuationSubring.mem_comap, map_inv₀,
    AlgebraicCurve.Place.mem_iff_ord_nonneg _ (inv_ne_zero hx₂), Place.ord_inv, not_le] at h1
  have o₂' : 0 < (D.pt τ₁).ord (phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) c₂)) := by
    omega
  set x₁ : FC N := phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) c₁) with hx₁def
  set x₂ : FC N := phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) c₂) with hx₂def
  have hdiff : x₁ - x₂ = algebraMap ℂ (FC N) (σ (c₂ - c₁)) := by
    have hin : jB N - algebraMap (AlgebraicClosure ℚ) (FB N) c₁ -
        (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) c₂) =
        algebraMap (AlgebraicClosure ℚ) (FB N) (c₂ - c₁) := by
      rw [map_sub]; abel
    rw [hx₁def, hx₂def, ← map_sub, hin, phi_algebraMap]
  have hc0 : algebraMap ℂ (FC N) (σ (c₂ - c₁)) ≠ 0 := by
    rw [map_ne_zero_iff _ (algebraMap ℂ (FC N)).injective, map_ne_zero_iff _ σ.injective]
    exact sub_ne_zero.mpr hc.symm
  set O := (D.pt τ₁).toValuationSubring with hO
  have hx₁i : x₁⁻¹ ∉ O := by
    rw [hO, AlgebraicCurve.Place.mem_iff_ord_nonneg _ (inv_ne_zero hx₁), Place.ord_inv]
    omega
  have hx₂i : x₂⁻¹ ∉ O := by
    rw [hO, AlgebraicCurve.Place.mem_iff_ord_nonneg _ (inv_ne_zero hx₂), Place.ord_inv]
    omega
  have hval : ∀ a : FC N, a⁻¹ ∉ O → O.valuation a < 1 := fun a ha => by
    rw [← ValuationSubring.valuation_le_one_iff, map_inv₀, not_le] at ha
    have h0 : O.valuation a ≠ 0 := fun h => by simp [h] at ha
    exact (one_lt_inv₀ (zero_lt_iff.mpr h0)).mp ha
  have h1' : O.valuation (x₁ - x₂) ≤ 1 :=
    (ValuationSubring.valuation_le_one_iff _ _).mpr (by rw [hdiff, hO]; exact (D.pt τ₁).algebraMap_mem' _)
  have h2 : (O.valuation (x₁ - x₂))⁻¹ ≤ 1 := by
    rw [← map_inv₀]
    exact (ValuationSubring.valuation_le_one_iff _ _).mpr
      (by rw [hdiff, ← map_inv₀, hO]; exact (D.pt τ₁).algebraMap_mem' _)
  have h0 : O.valuation (x₁ - x₂) ≠ 0 := by
    rw [Valuation.ne_zero_iff, hdiff]; exact hc0
  have hge : 1 ≤ O.valuation (x₁ - x₂) := (inv_le_one₀ (zero_lt_iff.mpr h0)).mp h2
  have hlt : O.valuation (x₁ - x₂) < 1 :=
    (Valuation.map_sub _ _ _).trans_lt (max_lt (hval _ hx₁i) (hval _ hx₂i))
  exact absurd (le_antisymm h1' hge) hlt.ne

theorem jC_sub_const_ne_zero [NeZero N] (c : ℂ) : (jC N - algebraMap ℂ (FC N) c : FC N) ≠ 0 := by
  intro h0
  have h1 : ((jC N : FC N) : LaurentSeries ℂ) = algebraMap ℂ (LaurentSeries ℂ) c :=
    congrArg (fun y : FC N => (y : LaurentSeries ℂ)) (sub_eq_zero.mp h0)
  have h2 := coeff_jC_neg_one (N := N)
  rw [h1, algebraMap_laurentSeries_eq_single, HahnSeries.coeff_single_of_ne (by norm_num)] at h2
  exact zero_ne_one h2

set_option maxHeartbeats 4000000 in
theorem main_int (N : ℕ) [NeZero N]
    (v₀ : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar N))
    (hj : jB N ∈ v₀.toValuationSubring)
    (σ : AlgebraicClosure ℚ →+* ℂ)
    (S : Finset (Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar N)))
    (Y : Finset ↥(modularFunctionFieldBar N))
    (hY : ∀ y ∈ Y, y ∈ v₀.toValuationSubring) :
    ∃ v : ℕ → Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar N),
      (∀ n, v n ∉ S) ∧ (∀ n, v n ≠ v₀) ∧
      ∀ y ∈ Y, (∀ n, y ∈ (v n).toValuationSubring) ∧ (y ≠ 0 → ∀ n, (v n).evalAt y ≠ 0) ∧
        Filter.Tendsto (fun n => σ ((v n).evalAt y)) Filter.atTop (nhds (σ (v₀.evalAt y))) := by
  classical
  obtain ⟨D⟩ := ModularCurve.exists_complexPlaceDictionary N

  obtain ⟨w₀, hw₀ord, -⟩ := AlgebraicCurve.Place.exists_place_laurentBaseChange_of_deg_eq_one.{0, 0, 0} σ
    (modularFunctionFieldFull N) v₀ (ModularCurve.deg_eq_one_modularFunctionFieldBar N v₀)
  have hordφ : ∀ y : FB N, w₀.ord (phi N σ y) = v₀.ord y := fun y => hw₀ord y (phi N σ y) rfl
  have hcomap : v₀.toValuationSubring = w₀.toValuationSubring.comap (phi N σ) := by
    ext y
    rw [ValuationSubring.mem_comap]
    by_cases hy : y = 0
    · subst hy
      simp only [map_zero]
      exact ⟨fun _ => zero_mem _, fun _ => zero_mem _⟩
    · rw [AlgebraicCurve.Place.mem_iff_ord_nonneg _ hy,
        AlgebraicCurve.Place.mem_iff_ord_nonneg _ (phi_ne_zero σ hy), hordφ]

  have hjC : jC N ∈ w₀.toValuationSubring := by
    have h := hj
    rw [hcomap, ValuationSubring.mem_comap, phi_jB] at h
    exact h
  obtain ⟨τ₀, hτ₀⟩ := D.exists_pt_eq_of_mem w₀ hjC
  rw [← hτ₀] at hcomap hjC

  obtain ⟨gJ, hgJ, hgJval, hgJeq, hgJnear⟩ := germ D τ₀ (jC N) hjC
  have hJ₀ : gJ (τ₀ : ℂ) = σ (v₀.evalAt (jB N)) := by
    rw [hgJval, evalAt_transport σ v₀ (D.pt τ₀) hcomap hj, phi_jB]
  set j₀ : ℂ := gJ (τ₀ : ℂ) with hj₀def
  have hj₀ : j₀ = σ (v₀.evalAt (jB N)) := hJ₀
  have hnc : ¬ (∀ᶠ z in 𝓝 (τ₀ : ℂ), gJ z = gJ (τ₀ : ℂ)) := by
    intro hconst
    set x : FC N := jC N - algebraMap ℂ (FC N) j₀ with hxdef
    have hx0 : x ≠ 0 := jC_sub_const_ne_zero j₀
    obtain ⟨hxmem, -⟩ := evalAt_pt_sub_const D τ₀ (jC N) hjC j₀
    obtain ⟨gx, hgx, -, hgxeq, -⟩ := germ D τ₀ x hxmem
    have hne := germ_eventually_ne_zero D τ₀ x hx0 hgx hgxeq
    have hsub := realize_sub_const_nhds (jC N) j₀ τ₀
    have hfalse : ∀ᶠ z in 𝓝[≠] (τ₀ : ℂ), False := by
      filter_upwards [hne, hsub, hgxeq, hgJeq, hconst.filter_mono nhdsWithin_le_nhds]
        with z h1 h2 h3 h4 h5
      apply h1
      rw [← h3]
      show realize N ((jC N - algebraMap ℂ (FC N) j₀ : FC N) : LaurentSeries ℂ) (ofComplex z) = 0
      rw [h2, h4, h5, hj₀def, sub_self]
    obtain ⟨z, hz⟩ := hfalse.exists
    exact hz
  have hopen : 𝓝 j₀ ≤ Filter.map gJ (𝓝 (τ₀ : ℂ)) :=
    (hgJ.eventually_constant_or_nhds_le_map_nhds).resolve_left hnc

  obtain ⟨ρ, hρ, hρJ⟩ : ∃ ρ > 0, ∀ z : ℂ, dist z (τ₀ : ℂ) < ρ → z ≠ (τ₀ : ℂ) →
      ∃ hz : 0 < z.im, jC N ∈ (D.pt ⟨z, hz⟩).toValuationSubring ∧
        (D.pt ⟨z, hz⟩).evalAt (jC N) = gJ z := by
    have h1 := hgJnear
    rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at h1
    obtain ⟨ρ, hρ, h1⟩ := h1
    exact ⟨ρ, hρ, fun z hz hne => h1 hz hne⟩

  have hδ : ∀ m : ℕ, ∃ δ > 0, Metric.ball j₀ δ ⊆ gJ '' Metric.ball (τ₀ : ℂ) (min ρ (1 / ((m : ℝ) + 1))) :=
    fun m => Metric.mem_nhds_iff.mp
      (hopen (Filter.image_mem_map (Metric.ball_mem_nhds _ (lt_min hρ (by positivity)))))
  choose δ hδpos hδsub using hδ
  set T : ℕ → ℕ := fun m => ⌈(δ m)⁻¹⌉₊ with hTdef
  set M : ℕ → ℕ := fun m => (∑ i ∈ Finset.range (m + 1), T i) + m + 1 with hMdef
  have hMT : ∀ m, T m < M m := fun m => by
    have : T m ≤ ∑ i ∈ Finset.range (m + 1), T i :=
      Finset.single_le_sum (f := T) (fun _ _ => Nat.zero_le _) (Finset.self_mem_range_succ m)
    simp only [hMdef]
    omega
  have hMmono : StrictMono M := by
    refine strictMono_nat_of_lt_succ fun m => ?_
    simp only [hMdef]
    rw [Finset.sum_range_succ _ (m + 1)]
    omega
  have hMpos : ∀ m, (0 : ℝ) < M m := fun m => by
    have := hMT m
    exact_mod_cast (Nat.zero_le _).trans_lt this
  have hMδ : ∀ m, ((M m : ℝ))⁻¹ < δ m := fun m =>
    inv_lt_of_inv_lt₀ (hδpos m) (by
      calc (δ m)⁻¹ ≤ T m := Nat.le_ceil _
        _ < M m := by exact_mod_cast hMT m)
  set cB : ℕ → AlgebraicClosure ℚ := fun m => v₀.evalAt (jB N) + ((M m : AlgebraicClosure ℚ))⁻¹ with hcBdef
  have hσc : ∀ m, σ (cB m) = j₀ + ((M m : ℂ))⁻¹ := fun m => by
    simp only [hcBdef, map_add, map_inv₀, map_natCast, hj₀]
  have hz : ∀ m : ℕ, ∃ z : ℂ, dist z (τ₀ : ℂ) < min ρ (1 / ((m : ℝ) + 1)) ∧ gJ z = j₀ + ((M m : ℂ))⁻¹ := by
    intro m
    have hmem : j₀ + ((M m : ℂ))⁻¹ ∈ Metric.ball j₀ (δ m) := by
      rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_inv, Complex.norm_natCast]
      exact hMδ m
    obtain ⟨z, hzb, hz⟩ := hδsub m hmem
    exact ⟨z, hzb, hz⟩
  choose z hzd hzJ using hz
  have hzne : ∀ m, z m ≠ (τ₀ : ℂ) := fun m h => by
    have h1 := hzJ m
    rw [h, ← hj₀def] at h1
    have h2 : ((M m : ℂ))⁻¹ = 0 := by
      have := congrArg (fun t => t - j₀) h1
      simpa using this.symm
    rw [inv_eq_zero] at h2
    exact (hMpos m).ne' (by exact_mod_cast h2)
  have hzρ : ∀ m, dist (z m) (τ₀ : ℂ) < ρ := fun m => (hzd m).trans_le (min_le_left _ _)
  have hJm : ∀ m, ∃ hz : 0 < (z m).im, jC N ∈ (D.pt ⟨z m, hz⟩).toValuationSubring ∧
      (D.pt ⟨z m, hz⟩).evalAt (jC N) = gJ (z m) := fun m => hρJ (z m) (hzρ m) (hzne m)
  choose hzim hjCm hjCval using hJm
  set τ_ : ℕ → ℍ := fun m => ⟨z m, hzim m⟩ with hτdef
  have hzT : Tendsto z atTop (𝓝[≠] (τ₀ : ℂ)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, Filter.Eventually.of_forall hzne⟩
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨m₀, hm₀⟩ := exists_nat_gt ε⁻¹
    refine ⟨m₀, fun m hm => (hzd m).trans_le ((min_le_right _ _).trans ?_)⟩
    rw [one_div]
    have h1 : ε⁻¹ < (m : ℝ) + 1 := hm₀.trans_le (by exact_mod_cast Nat.le_succ_of_le hm)
    exact (inv_lt_of_inv_lt₀ hε h1).le
  have hzT' : Tendsto z atTop (𝓝 (τ₀ : ℂ)) := tendsto_nhdsWithin_iff.mp hzT |>.1

  have hvm : ∀ m, ∃ v : Place (AlgebraicClosure ℚ) (FB N),
      v.toValuationSubring = (D.pt (τ_ m)).toValuationSubring.comap (phi N σ) ∧
      0 < (D.pt (τ_ m)).ord (phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) (cB m))) := by
    intro m
    set x : FC N := jC N - algebraMap ℂ (FC N) (σ (cB m)) with hxdef
    have hphi : phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) (cB m)) = x := by
      rw [map_sub, phi_jB, phi_algebraMap]
    have hx0 : x ≠ 0 := jC_sub_const_ne_zero _
    obtain ⟨hxmem, hxval⟩ := evalAt_pt_sub_const D (τ_ m) (jC N) (hjCm m) (σ (cB m))
    have hx00 : (D.pt (τ_ m)).evalAt x = 0 := by
      rw [hxdef, hxval, hjCval, hσc, hzJ, sub_self]
    obtain ⟨gx, hgx, hgxval, hgxeq, -⟩ := germ D (τ_ m) x hxmem
    have hord : 0 < (D.pt (τ_ m)).ord x :=
      ord_pt_pos' D (τ_ m) x hx0 gx hgx (by rw [hgxval, hx00]) hgxeq
    obtain ⟨v, hv⟩ := exists_place_comap σ (D.pt (τ_ m))
      ⟨(jB N - algebraMap (AlgebraicClosure ℚ) (FB N) (cB m))⁻¹, by
        rw [map_inv₀, hphi, AlgebraicCurve.Place.mem_iff_ord_nonneg _ (inv_ne_zero hx0), Place.ord_inv]
        omega⟩
    exact ⟨v, hv, by rw [hphi]; exact hord⟩
  choose v hvcomap hvord using hvm
  have hinj : Function.Injective v := by
    intro m n hmn
    by_contra hne
    have hc : cB m ≠ cB n := by
      intro h
      have h2 : ((M m : AlgebraicClosure ℚ))⁻¹ = ((M n : AlgebraicClosure ℚ))⁻¹ := add_left_cancel h
      rw [inv_inj, Nat.cast_inj] at h2
      exact hne (hMmono.injective h2)
    exact ne_of_ord_pos' D σ hc (v m) (v n) (hvcomap m) (hvcomap n) (hvord m) (hvord n) hmn

  have hord₀ : 0 < (D.pt τ₀).ord (phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) (v₀.evalAt (jB N)))) := by
    set x : FC N := jC N - algebraMap ℂ (FC N) j₀ with hxdef
    have hphi : phi N σ (jB N - algebraMap (AlgebraicClosure ℚ) (FB N) (v₀.evalAt (jB N))) = x := by
      rw [map_sub, phi_jB, phi_algebraMap, ← hj₀]
    have hx0 : x ≠ 0 := jC_sub_const_ne_zero _
    obtain ⟨hxmem, hxval⟩ := evalAt_pt_sub_const D τ₀ (jC N) hjC j₀
    have hx00 : (D.pt τ₀).evalAt x = 0 := by
      rw [hxdef, hxval, ← hgJval, hj₀def, sub_self]
    obtain ⟨gx, hgx, hgxval, hgxeq, -⟩ := germ D τ₀ x hxmem
    rw [hphi]
    exact ord_pt_pos' D τ₀ x hx0 gx hgx (by rw [hgxval, hx00]) hgxeq
  have hne₀ : ∀ m, v m ≠ v₀ := fun m => by
    have hc : cB m ≠ v₀.evalAt (jB N) := by
      intro h
      have h2 : ((M m : AlgebraicClosure ℚ))⁻¹ = 0 := by
        have := congrArg (fun t => t - v₀.evalAt (jB N)) h
        simpa [hcBdef] using this
      rw [inv_eq_zero, Nat.cast_eq_zero] at h2
      exact (hMpos m).ne' (by exact_mod_cast h2)
    exact ne_of_ord_pos' D σ hc (v m) v₀ (hvcomap m) hcomap (hvord m) hord₀

  have hyf : ∀ y : FB N, ∃ m₀ : ℕ, y ≠ 0 → y ∈ v₀.toValuationSubring →
      ∃ gy : ℂ → ℂ, ContinuousAt gy (τ₀ : ℂ) ∧ gy (τ₀ : ℂ) = σ (v₀.evalAt y) ∧
        ∀ m, m₀ ≤ m → y ∈ (v m).toValuationSubring ∧ σ ((v m).evalAt y) = gy (z m) ∧ gy (z m) ≠ 0 := by
    intro y
    by_cases hy0 : y = 0
    · exact ⟨0, fun h => absurd hy0 h⟩
    by_cases hyv : y ∈ v₀.toValuationSubring
    · have hφy : phi N σ y ∈ (D.pt τ₀).toValuationSubring := by
        have h := hyv
        rw [hcomap, ValuationSubring.mem_comap] at h
        exact h
      obtain ⟨gy, hgy, hgyval, hgyeq, hgynear⟩ := germ D τ₀ (phi N σ y) hφy
      have hne := germ_eventually_ne_zero D τ₀ (phi N σ y) (phi_ne_zero σ hy0) hgy hgyeq
      obtain ⟨m₀, hm₀⟩ := Filter.eventually_atTop.mp (hzT.eventually (hgynear.and hne))
      refine ⟨m₀, fun _ _ => ⟨gy, hgy.continuousAt, ?_, fun m hm => ?_⟩⟩
      · rw [hgyval, evalAt_transport σ v₀ (D.pt τ₀) hcomap hyv]
      · obtain ⟨⟨hz', hmem, hval⟩, hne'⟩ := hm₀ m hm
        have hmem' : phi N σ y ∈ (D.pt (τ_ m)).toValuationSubring := hmem
        have hval' : (D.pt (τ_ m)).evalAt (phi N σ y) = gy (z m) := hval
        have hyvm : y ∈ (v m).toValuationSubring := by
          rw [hvcomap, ValuationSubring.mem_comap]; exact hmem'
        refine ⟨hyvm, ?_, hne'⟩
        rw [evalAt_transport σ (v m) (D.pt (τ_ m)) (hvcomap m) hyvm, hval']
    · exact ⟨0, fun _ h => absurd h hyv⟩
  choose m₀ hm₀ using hyf

  have hfin : (v ⁻¹' (S : Set (Place (AlgebraicClosure ℚ) (FB N)))).Finite :=
    S.finite_toSet.preimage fun _ _ _ _ h => hinj h
  obtain ⟨n₀, hn₀⟩ := hfin.bddAbove
  set K : ℕ := (∑ y ∈ Y, m₀ y) + n₀ + 1 with hKdef
  have hKm : ∀ y ∈ Y, m₀ y ≤ K := fun y hy => by
    have : m₀ y ≤ ∑ y ∈ Y, m₀ y := Finset.single_le_sum (f := m₀) (fun _ _ => Nat.zero_le _) hy
    omega
  refine ⟨fun n => v (n + K), ?_, fun n => hne₀ _, ?_⟩
  · intro n hn
    have := hn₀ (show n + K ∈ v ⁻¹' (S : Set (Place (AlgebraicClosure ℚ) (FB N))) from hn)
    omega
  · intro y hy
    by_cases hy0 : y = 0
    · subst hy0
      have h1 : ∀ w : Place (AlgebraicClosure ℚ) (FB N), w.evalAt (0 : FB N) = 0 := fun w => by
        simpa using AlgebraicCurve.Place.evalAt_algebraMap w (0 : AlgebraicClosure ℚ)
      refine ⟨fun n => zero_mem _, fun h => absurd rfl h, ?_⟩
      simp only [h1]
      exact tendsto_const_nhds
    · obtain ⟨gy, hgyc, hgy₀, hfacts⟩ := hm₀ y hy0 (hY y hy)
      have hK : ∀ n, m₀ y ≤ n + K := fun n => (hKm y hy).trans (Nat.le_add_left _ _)
      refine ⟨fun n => (hfacts _ (hK n)).1, fun _ n => ?_, ?_⟩
      · intro h0
        have h1 := (hfacts _ (hK n)).2.1
        rw [h0, map_zero] at h1
        exact (hfacts _ (hK n)).2.2 h1.symm
      · have hlim : Tendsto (fun n => gy (z (n + K))) atTop (𝓝 (gy (τ₀ : ℂ))) :=
          hgyc.tendsto.comp (hzT'.comp (tendsto_add_atTop_nat K))
        rw [← hgy₀]
        exact hlim.congr fun n => ((hfacts _ (hK n)).2.1).symm

end APPR
p2m_reactivate "P2MW.S_ModularCurve_exists_seq_place_tendsto_evalAt.APPR"

theorem solution (N : ℕ) [NeZero N]
    (v₀ : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar N))
    (hj : (⟨coeffEmb (AlgebraicClosure ℚ) jq, coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jq_mem_full N)⟩ :
        modularFunctionFieldBar N) ∈ v₀.toValuationSubring)
    (σ : AlgebraicClosure ℚ →+* ℂ)
    (S : Finset (Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar N)))
    (Y : Finset ↥(modularFunctionFieldBar N))
    (hY : ∀ y ∈ Y, y ∈ v₀.toValuationSubring) :
    ∃ v : ℕ → Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar N),
      (∀ n, v n ∉ S) ∧ (∀ n, v n ≠ v₀) ∧
      ∀ y ∈ Y, (∀ n, y ∈ (v n).toValuationSubring) ∧ (y ≠ 0 → ∀ n, (v n).evalAt y ≠ 0) ∧
        Filter.Tendsto (fun n => σ ((v n).evalAt y)) Filter.atTop (nhds (σ (v₀.evalAt y))) :=
  APPR.main_int N v₀ hj σ S Y hY

end
p2m_reactivate "P2MW.S_ModularCurve_exists_seq_place_tendsto_evalAt.APPR"
