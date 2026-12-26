module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_XH
public import Definitions.Def_ModularCurve_JqCoeff
public import Theorems.Thm_ModularCurve_relrank_adjoin_qExpansion_div_le_relIndex
public import Theorems.Thm_ModularCurve_qExpansion_div_mem_laurentBaseChange_xHFunctionField
public import Theorems.Thm_ModularCurve_relIndex_gamma0_le_relrank_adjoin_insert_jqNModC
public import Theorems.Thm_ModularCurve_relfinrank_laurentBaseChange
public import Theorems.Thm_ModularCurve_laurentBaseChange_adjoin
public import Theorems.Thm_ModularCurve_JOneES_exists_transcendental_finiteDimensional_laurentBaseChange
public import Theorems.Thm_ModularCurve_qExpand_image_intFormRatiosC_subset
public import Theorems.Thm_ModularCurve_jqModC_mem_intFormRatiosC
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.qInftyPlaceBar_toValuationSubring ModularCurve.qSeriesBar_zero ModularCurve.qSeriesBar_add ModularCurve.cuspInftyFull_toValuationSubring ModularCurve.qInftyPlaceRat_toValuationSubring ModularCurve.qSeriesBar_mul ModularCurve.qSeriesBar_div ModularCurve.qSeriesBar_eq_zero_iff ModularCurve.coe_uniformizerBar ModularCurve.qSeriesBar_pow ModularCurve.cuspInfty_toValuationSubring ModularCurve.qSeriesBar_one ModularCurve.qSeriesBar_inv ModularCurve.qSeriesBar_sub ModularCurve.qSeriesBar_neg ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver
attribute [-simp] AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff
attribute [-simp] ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

noncomputable section

open scoped MatrixGroups

namespace X1LDGroups

open CongruenceSubgroup Matrix

theorem mem_Gamma0_iff_dvd (n : ℕ) (A : SL(2, ℤ)) : A ∈ Gamma0 n ↔ (n : ℤ) ∣ A 1 0 := by
  rw [Gamma0_mem, ZMod.intCast_zmod_eq_zero_iff_dvd]

end X1LDGroups

namespace X1LDField

open IntermediateField Polynomial Cardinal

variable {F E : Type*} [Field F] [Field E] [Algebra F E]

theorem finite_extendScalars_of_relfinrank_ne_zero {A B : IntermediateField F E} (h : A ≤ B)
    (hAB : relfinrank A B ≠ 0) : FiniteDimensional A (extendScalars h) := by
  rw [relfinrank_eq_finrank_of_le h] at hAB
  exact Module.finite_of_finrank_pos (Nat.pos_of_ne_zero hAB)

theorem isIntegral_and_natDegree_minpoly_le {X' X : IntermediateField F E} (h : X' ≤ X) {x : E}
    (hx : IsIntegral X' x) :
    IsIntegral X x ∧ (minpoly X x).natDegree ≤ (minpoly X' x).natDegree := by
  set P := minpoly X' x with hP
  let i : X' →+* X := (IntermediateField.inclusion h).toRingHom
  have hcomp : (algebraMap X E).comp i = algebraMap X' E := by
    ext y; rfl
  have hmonic : (P.map i).Monic := (minpoly.monic hx).map i
  have heval : Polynomial.aeval x (P.map i) = 0 := by
    rw [Polynomial.aeval_def, Polynomial.eval₂_map, hcomp]
    exact minpoly.aeval X' x
  have hint : IsIntegral X x := ⟨P.map i, hmonic, by rwa [Polynomial.aeval_def] at heval⟩
  refine ⟨hint, ?_⟩
  calc (minpoly X x).natDegree ≤ (P.map i).natDegree :=
        Polynomial.natDegree_le_natDegree (minpoly.min X x hmonic heval)
    _ = P.natDegree := Polynomial.natDegree_map _

theorem finrank_adjoin_simple_le_of_le {X' X : IntermediateField F E} (h : X' ≤ X) {x : E}
    (hx : IsIntegral X' x) :
    Module.finrank X X⟮x⟯ ≤ Module.finrank X' X'⟮x⟯ := by
  obtain ⟨hint, hdeg⟩ := isIntegral_and_natDegree_minpoly_le h hx
  rw [IntermediateField.adjoin.finrank hint, IntermediateField.adjoin.finrank hx]
  exact hdeg

theorem relrank_adjoin_insert_eq {S : Set E} {x : E} (hx : IsIntegral (adjoin F S) x) :
    relrank (adjoin F S) (adjoin F (insert x S)) =
      (Module.finrank (adjoin F S) (adjoin F S)⟮x⟯ : Cardinal) := by
  have hres : adjoin F (insert x S) = restrictScalars F (adjoin F S)⟮x⟯ := by
    rw [adjoin_adjoin_left, Set.union_singleton]
  have hle : adjoin F S ≤ restrictScalars F (adjoin F S)⟮x⟯ := by
    intro y hy
    exact (adjoin F S)⟮x⟯.algebraMap_mem ⟨y, hy⟩
  have hext : extendScalars hle = (adjoin F S)⟮x⟯ := by
    apply restrictScalars_injective F
    rw [extendScalars_restrictScalars]
  rw [hres, relrank_eq_rank_of_le hle, hext]
  haveI := IntermediateField.adjoin.finiteDimensional hx
  exact (Module.finrank_eq_rank _ _).symm

theorem isIntegral_and_finrank_adjoin_le_relfinrank {X Y : IntermediateField F E} (h : X ≤ Y)
    (hXY : relfinrank X Y ≠ 0) {x : E} (hx : x ∈ Y) :
    IsIntegral X x ∧ Module.finrank X X⟮x⟯ ≤ relfinrank X Y := by
  haveI := finite_extendScalars_of_relfinrank_ne_zero h hXY
  set Y' : IntermediateField X E := extendScalars h with hY'
  have hxY' : x ∈ Y' := hx
  have hint : IsIntegral X x := by
    have h1 : IsIntegral X (⟨x, hxY'⟩ : Y') := IsIntegral.of_finite X _
    have h2 := h1.map (IsScalarTower.toAlgHom X Y' E)
    exact h2
  refine ⟨hint, ?_⟩
  have hle : X⟮x⟯ ≤ Y' := adjoin_simple_le_iff.mpr hxY'
  rw [relfinrank_eq_finrank_of_le h]
  exact LinearMap.finrank_le_finrank_of_injective
    (f := (IntermediateField.inclusion hle).toLinearMap) (IntermediateField.inclusion_injective hle)

theorem relfinrank_le_of_relrank_le {A B C : IntermediateField F E} (hAB : A ≤ B) (hBC : B ≤ C)
    {n : ℕ} (hn : relrank A C ≤ (n : Cardinal)) : relfinrank A B ≤ n := by
  have hmul := relrank_mul_relrank hAB hBC
  have hpos : 1 ≤ relrank B C := by
    rw [relrank_eq_rank_of_le hBC]
    exact Cardinal.one_le_iff_ne_zero.mpr (rank_pos.ne')
  have hle : relrank A B ≤ relrank A C := by
    calc relrank A B = relrank A B * 1 := (mul_one _).symm
      _ ≤ relrank A B * relrank B C := by gcongr
      _ = relrank A C := hmul
  rw [relfinrank_eq_toNat_relrank]
  have := Cardinal.toNat_le_toNat (hle.trans hn) (Cardinal.natCast_lt_aleph0)
  rwa [Cardinal.toNat_natCast] at this

theorem relfinrank_adjoin_simple_eq_finrank (F' : IntermediateField F E) (x : F') :
    relfinrank (adjoin F {(x : E)}) F' = Module.finrank (adjoin F {x}) F' := by
  have h1 := relfinrank_comap (adjoin F {(x : E)}) F'.val (⊤ : IntermediateField F F')
  have hmap : IntermediateField.map F'.val ⊤ = F' := by
    rw [← AlgHom.fieldRange_eq_map, fieldRange_val]
  have hcomap : IntermediateField.comap F'.val (adjoin F {(x : E)}) = adjoin F {x} := by
    have : adjoin F {(x : E)} = IntermediateField.map F'.val (adjoin F {x}) := by
      rw [adjoin_map, Set.image_singleton]; rfl
    rw [this, comap_map]
  rw [hmap, hcomap, relfinrank_top_right] at h1
  exact h1.symm

theorem transcendental_coe {F' : IntermediateField F E} {x : F'} (hx : Transcendental F x) :
    Transcendental F (x : E) :=
  (transcendental_algebraMap_iff (R := F) (S := F') (A := E)
    (FaithfulSMul.algebraMap_injective F' E)).mpr hx

end X1LDField

namespace X1LDLaurent

p2m_open "ModularCurve~coeffEmb_qExpand IntermediateField HahnSeries"
open scoped MatrixGroups

variable (K : Type*) [Field K]

def qExpAlg (ℓ : ℕ) [NeZero ℓ] : LaurentSeries K →ₐ[K] LaurentSeries K where
  __ := qExpand K ℓ
  commutes' c := by
    show qExpand K ℓ (algebraMap K (LaurentSeries K) c) = algebraMap K (LaurentSeries K) c
    rw [algebraMap_laurentSeries_eq_single, qExpand_single, mul_zero]

@[scoped simp]
theorem qExpAlg_apply (ℓ : ℕ) [NeZero ℓ] (f : LaurentSeries K) : qExpAlg K ℓ f = qExpand K ℓ f :=
  rfl

theorem adjoin_qExpand_image (ℓ : ℕ) [NeZero ℓ] (X : IntermediateField K (LaurentSeries K)) :
    adjoin K (qExpand K ℓ '' (X : Set (LaurentSeries K))) = X.map (qExpAlg K ℓ) := by
  conv_rhs => rw [← adjoin_self K X]
  rw [adjoin_map]
  rfl

variable {K}
variable (L : Type*) [Field L] [Algebra ℚ L]

theorem charZero_of_algebraRat : CharZero L :=
  charZero_of_injective_algebraMap (algebraMap ℚ L).injective

theorem map_ofPowerSeries {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (p : PowerSeries R) :
    (HahnSeries.ofPowerSeries ℤ R p).map f = HahnSeries.ofPowerSeries ℤ S (p.map f) := by
  ext k
  rw [HahnSeries.map_coeff]
  rcases le_or_gt 0 k with hk | hk
  · lift k to ℕ using hk
    rw [HahnSeries.ofPowerSeries_apply_coeff, HahnSeries.ofPowerSeries_apply_coeff,
      PowerSeries.coeff_map]
  · rw [ModularCurve.ofPowerSeries_coeff_of_neg _ hk, ModularCurve.ofPowerSeries_coeff_of_neg _ hk,
      map_zero]

theorem powerSeries_map_map {R S T : Type*} [CommRing R] [CommRing S] [CommRing T]
    (f : R →+* S) (g : S →+* T) (p : PowerSeries R) :
    (p.map f).map g = p.map (g.comp f) :=
  (congrFun (congrArg DFunLike.coe (PowerSeries.map_comp f g)) p).symm

theorem coeffEmb_apply (x : LaurentSeries ℚ) : coeffEmb L x = x.map (algebraMap ℚ L) := rfl

theorem coeffEmb_intSeriesC (p : PowerSeries ℤ) : coeffEmb L (intSeriesC ℚ p) = intSeriesC L p := by
  rw [coeffEmb_apply, intSeriesC, intSeriesC, map_ofPowerSeries, powerSeries_map_map,
    RingHom.ext_int ((algebraMap ℚ L).comp (Int.castRingHom ℚ)) (Int.castRingHom L)]

theorem intSeriesC_eq_zero_iff (K : Type*) [Field K] [CharZero K] (p : PowerSeries ℤ) :
    intSeriesC K p = 0 ↔ p = 0 := by
  constructor
  · intro h
    rw [intSeriesC] at h
    have h1 : p.map (Int.castRingHom K) = 0 := by
      have : HahnSeries.ofPowerSeries ℤ K (p.map (Int.castRingHom K)) = HahnSeries.ofPowerSeries ℤ K 0 := by
        rw [h, map_zero]
      exact HahnSeries.ofPowerSeries_injective this
    ext n
    have := congrArg (PowerSeries.coeff n) h1
    simp only [PowerSeries.coeff_map, map_zero, eq_intCast, Int.cast_eq_zero] at this
    exact this
  · rintro rfl; simp

theorem coeffEmb_image_intFormRatiosC (Γ : Subgroup SL(2, ℤ)) :
    coeffEmb L '' intFormRatiosC ℚ Γ = intFormRatiosC L Γ := by
  haveI := charZero_of_algebraRat L
  ext x
  constructor
  · rintro ⟨y, ⟨k, f, g, pf, pg, hf, hg, hg0, rfl⟩, rfl⟩
    have hg0' : intSeriesC L pg ≠ 0 := by
      rw [Ne, intSeriesC_eq_zero_iff]
      exact fun h => hg0 (by rw [h]; simp)
    refine ⟨k, f, g, pf, pg, hf, hg, hg0', ?_⟩
    rw [map_div₀, coeffEmb_intSeriesC, coeffEmb_intSeriesC]
  · rintro ⟨k, f, g, pf, pg, hf, hg, hg0, rfl⟩
    have hg0' : intSeriesC ℚ pg ≠ 0 := by
      rw [Ne, intSeriesC_eq_zero_iff]
      exact fun h => hg0 (by rw [h]; simp)
    refine ⟨intSeriesC ℚ pf / intSeriesC ℚ pg, ⟨k, f, g, pf, pg, hf, hg, hg0', rfl⟩, ?_⟩
    rw [map_div₀, coeffEmb_intSeriesC, coeffEmb_intSeriesC]

theorem laurentBaseChange_qExpFunctionFieldC (Γ : Subgroup SL(2, ℤ)) :
    laurentBaseChange L (qExpFunctionFieldC ℚ Γ) = qExpFunctionFieldC L Γ := by
  rw [qExpFunctionFieldC, ModularCurve.laurentBaseChange_adjoin, coeffEmb_image_intFormRatiosC]
  rfl

theorem coeffEmb_qExpand (ℓ : ℕ) [NeZero ℓ] (x : LaurentSeries ℚ) :
    coeffEmb L (qExpand ℚ ℓ x) = qExpand L ℓ (coeffEmb L x) := by
  ext k
  rw [coeffEmb_coeff]
  by_cases hk : (ℓ : ℤ) ∣ k
  · obtain ⟨m, rfl⟩ := hk
    rw [qExpand_coeff_mul, qExpand_coeff_mul, coeffEmb_coeff]
  · rw [qExpand_coeff_of_not_dvd _ _ hk, qExpand_coeff_of_not_dvd _ _ hk, map_zero]

theorem laurentBaseChange_map (ℓ : ℕ) [NeZero ℓ] (X : IntermediateField ℚ (LaurentSeries ℚ)) :
    laurentBaseChange L (X.map (qExpAlg ℚ ℓ)) = (laurentBaseChange L X).map (qExpAlg L ℓ) := by
  rw [← adjoin_qExpand_image, ModularCurve.laurentBaseChange_adjoin, laurentBaseChange, adjoin_map,
    Set.image_image, Set.image_image]
  congr 1
  ext y
  simp only [qExpAlg_apply, coeffEmb_qExpand]

theorem laurentBaseChange_sup (X Y : IntermediateField ℚ (LaurentSeries ℚ)) :
    laurentBaseChange L (X ⊔ Y) = laurentBaseChange L X ⊔ laurentBaseChange L Y := by
  have hXY : X ⊔ Y = adjoin ℚ ((X : Set (LaurentSeries ℚ)) ∪ Y) := by
    rw [adjoin_union, adjoin_self, adjoin_self]
  rw [hXY, ModularCurve.laurentBaseChange_adjoin, Set.image_union, adjoin_union]
  rfl

theorem laurentBaseChange_mono {X Y : IntermediateField ℚ (LaurentSeries ℚ)} (h : X ≤ Y) :
    laurentBaseChange L X ≤ laurentBaseChange L Y :=
  adjoin.mono L _ _ (Set.image_mono h)

theorem relfinrank_laurentBaseChange_eq {X Y : IntermediateField ℚ (LaurentSeries ℚ)} (hXY : X ≤ Y)
    {t : LaurentSeries ℚ} (ht : t ∈ X) (htr : Transcendental ℚ t)
    (hR : relfinrank (adjoin ℚ {t}) X ≠ 0) :
    relfinrank (laurentBaseChange L X) (laurentBaseChange L Y) = relfinrank X Y := by
  have hX := ModularCurve.relfinrank_laurentBaseChange L X t ht htr
  have hY := ModularCurve.relfinrank_laurentBaseChange L Y t (hXY ht) htr
  have h1 : adjoin ℚ {t} ≤ X := adjoin_simple_le_iff.mpr ht
  have h1L : adjoin L {coeffEmb L t} ≤ laurentBaseChange L X :=
    adjoin_simple_le_iff.mpr (coeffEmb_mem_laurentBaseChange L ht)
  have htower := relfinrank_mul_relfinrank h1 hXY
  have htowerL := relfinrank_mul_relfinrank h1L (laurentBaseChange_mono L hXY)
  rw [hX, hY, ← htower] at htowerL
  exact mul_left_cancel₀ hR htowerL

end X1LDLaurent
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC.X1LDLaurent"

namespace X1LDMain

p2m_open "ModularCurve~coeffEmb_qExpand IntermediateField HahnSeries CongruenceSubgroup UpperHalfPlane"
open X1LDGroups X1LDField X1LDLaurent
open scoped MatrixGroups

def anSet (Γ : Subgroup SL(2, ℤ)) : Set (LaurentSeries ℂ) :=
  {x : LaurentSeries ℂ | ∃ (k : ℤ) (f g : ModularForm (Γ : Subgroup (GL (Fin 2) ℝ)) k),
    UpperHalfPlane.qExpansion 1 (⇑g) ≠ 0 ∧
      x = HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 ⇑f) /
        HahnSeries.ofPowerSeries ℤ ℂ (UpperHalfPlane.qExpansion 1 ⇑g)}

def AA (Γ : Subgroup SL(2, ℤ)) : IntermediateField ℂ (LaurentSeries ℂ) := adjoin ℂ (anSet Γ)

abbrev FF (K : Type*) [Field K] (Γ : Subgroup SL(2, ℤ)) : IntermediateField K (LaurentSeries K) :=
  qExpFunctionFieldC K Γ

theorem FF_le_AA (Γ : Subgroup SL(2, ℤ)) : FF ℂ Γ ≤ AA Γ := by
  refine adjoin.mono ℂ _ _ ?_
  rintro x ⟨k, f, g, pf, pg, hf, hg, hg0, rfl⟩
  have hf' : intSeriesC ℂ pf = HahnSeries.ofPowerSeries ℤ ℂ (qExpansion 1 ⇑f) := by
    rw [intSeriesC]; exact congrArg _ hf
  have hg' : intSeriesC ℂ pg = HahnSeries.ofPowerSeries ℤ ℂ (qExpansion 1 ⇑g) := by
    rw [intSeriesC]; exact congrArg _ hg
  refine ⟨k, f, g, ?_, by rw [hf', hg']⟩
  intro h0
  apply hg0
  rw [hg', h0, map_zero]

theorem AA_GammaH_eq (M : ℕ) [NeZero M] (H : Subgroup (ZMod M)ˣ) :
    AA (CohCarrier.GammaH M H) = FF ℂ (CohCarrier.GammaH M H) := by
  refine le_antisymm ?_ (FF_le_AA _)
  refine adjoin_le_iff.mpr ?_
  rintro x ⟨k, f, g, hg, rfl⟩
  have hg' : g ≠ 0 := by
    rintro rfl
    exact hg (by rw [ModularForm.coe_zero, qExpansion_zero])
  have hmem := ModularCurve.qExpansion_div_mem_laurentBaseChange_xHFunctionField M H f g hg'
  have hfield : laurentBaseChange ℂ (xHFunctionField M H) = FF ℂ (CohCarrier.GammaH M H) :=
    laurentBaseChange_qExpFunctionFieldC ℂ (CohCarrier.GammaH M H)
  rw [hfield] at hmem
  exact hmem

theorem conj_hyp_top {Γ' : Subgroup SL(2, ℤ)} (t : ℕ) [NeZero t] (h : Γ' ≤ Gamma0 t) :
    ∀ γ ∈ Γ', ∃ γ₁ ∈ (⊤ : Subgroup SL(2, ℤ)),
      γ₁ 0 0 = γ 0 0 ∧ γ₁ 0 1 = (t : ℤ) * γ 0 1 ∧ (t : ℤ) * γ₁ 1 0 = γ 1 0 ∧ γ₁ 1 1 = γ 1 1 := by
  intro γ hγ
  obtain ⟨k, hk⟩ := (mem_Gamma0_iff_dvd t γ).mp (h hγ)
  have hdet : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
    have := Matrix.SpecialLinearGroup.det_coe γ
    rw [Matrix.det_fin_two] at this
    linarith
  refine ⟨⟨!![γ 0 0, (t : ℤ) * γ 0 1; k, γ 1 1], ?_⟩, Subgroup.mem_top _, ?_, ?_, ?_, ?_⟩
  · rw [Matrix.det_fin_two_of]
    rw [hk] at hdet
    linear_combination hdet
  all_goals simp [hk]

theorem jqNModC_mem_FF (K : Type*) [Field K] {Γ' : Subgroup SL(2, ℤ)} (t : ℕ) [NeZero t]
    (h : Γ' ≤ Gamma0 t) : jqNModC K t ∈ FF K Γ' := by
  have hj : jqModC K ∈ intFormRatiosC K (⊤ : Subgroup SL(2, ℤ)) :=
    ModularCurve.jqModC_mem_intFormRatiosC K ⊤
  have hT : ModularGroup.T ∈ (⊤ : Subgroup SL(2, ℤ)) := Subgroup.mem_top _
  have hsub := ModularCurve.qExpand_image_intFormRatiosC_subset K (Γ := ⊤) (Γ' := Γ') hT t
    (conj_hyp_top t h)
  exact intFormRatiosC_subset K Γ' (hsub ⟨_, hj, rfl⟩)

section BaseChange

theorem FF_eq_bc (L : Type*) [Field L] [Algebra ℚ L] (Γ : Subgroup SL(2, ℤ)) :
    FF L Γ = laurentBaseChange L (FF ℚ Γ) := (laurentBaseChange_qExpFunctionFieldC L Γ).symm

theorem exists_witness_gen (Γ : Subgroup SL(2, ℤ)) [Γ.FiniteIndex] (hT : ModularGroup.T ∈ Γ)
    (L : Type*) [Field L] [Algebra ℚ L] :
    ∃ t : LaurentSeries L, t ∈ FF L Γ ∧ Transcendental L t ∧
      relfinrank L⟮t⟯ (FF L Γ) ≠ 0 := by
  obtain ⟨x, hxtr, hxfin⟩ :=
    ModularCurve.JOneES.exists_transcendental_finiteDimensional_laurentBaseChange L Γ hT
  haveI := hxfin
  have hR : relfinrank L⟮(x : LaurentSeries L)⟯ (laurentBaseChange L (FF ℚ Γ)) ≠ 0 := by
    rw [relfinrank_adjoin_simple_eq_finrank]
    convert (Module.finrank_pos (R := ↥L⟮x⟯)
      (M := ↥(laurentBaseChange L (FF ℚ Γ)))).ne' using 3
  refine ⟨x, ?_, transcendental_coe hxtr, ?_⟩
  · show (x : LaurentSeries L) ∈ qExpFunctionFieldC L Γ
    rw [← laurentBaseChange_qExpFunctionFieldC L Γ]
    exact x.2
  · show relfinrank L⟮(x : LaurentSeries L)⟯ (qExpFunctionFieldC L Γ) ≠ 0
    rw [← laurentBaseChange_qExpFunctionFieldC L Γ]
    exact hR

end BaseChange
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC.X1LDLaurent"

end X1LDMain
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC.X1LDLaurent"

namespace XHGEN

p2m_open "ModularCurve~coeffEmb_qExpand IntermediateField HahnSeries CongruenceSubgroup UpperHalfPlane"
open X1LDGroups X1LDField X1LDLaurent X1LDMain
open scoped MatrixGroups

section Fields

variable (K : Type*) [Field K] (N p : ℕ) [NeZero N] [NeZero p]
  (H' : Subgroup (ZMod N)ˣ) (H : Subgroup (ZMod (N * p))ˣ)

abbrev GA' : Subgroup SL(2, ℤ) := CohCarrier.GammaH N H' ⊓ Gamma0 (N * p)

abbrev GY : Subgroup SL(2, ℤ) := CohCarrier.GammaH (N * p) H ⊓ Gamma0 (N * p * p)

abbrev F1 : IntermediateField K (LaurentSeries K) := FF K (CohCarrier.GammaH (N * p) H)

abbrev AP : IntermediateField K (LaurentSeries K) := (FF K (GA' N p H')).map (qExpAlg K p)

abbrev XX : IntermediateField K (LaurentSeries K) := F1 K N p H ⊔ AP K N p H'

abbrev YY : IntermediateField K (LaurentSeries K) := FF K (GY N p H)

omit [NeZero N] in
theorem T_mem_GA' : ModularGroup.T ∈ GA' N p H' := by
  refine Subgroup.mem_inf.mpr ⟨translation_mem_GammaH N H', ?_⟩
  simp [Gamma0_mem, ModularGroup.T]

omit [NeZero N] [NeZero p] in
theorem T_mem_GY : ModularGroup.T ∈ GY N p H := by
  refine Subgroup.mem_inf.mpr ⟨translation_mem_GammaH (N * p) H, ?_⟩
  simp [ModularGroup.T]

theorem conj_hyp_GA' (hle : CohCarrier.GammaH (N * p) H ≤ CohCarrier.GammaH N H') :
    ∀ γ ∈ GY N p H, ∃ γ₁ ∈ GA' N p H',
      γ₁ 0 0 = γ 0 0 ∧ γ₁ 0 1 = (p : ℤ) * γ 0 1 ∧ (p : ℤ) * γ₁ 1 0 = γ 1 0 ∧ γ₁ 1 1 = γ 1 1 := by
  intro γ hγ
  obtain ⟨hγH', hγ0⟩ := Subgroup.mem_inf.mp hγ
  have hγH : γ ∈ CohCarrier.GammaH N H' := hle hγH'
  obtain ⟨hγ0N, hγu⟩ := CohCarrier.mem_GammaH_iff.mp hγH
  have hdet : (γ 0 0 : ℤ) * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
    have := γ.det_coe; rwa [Matrix.det_fin_two] at this
  have hc : (((N * p * p : ℕ)) : ℤ) ∣ γ 1 0 := by
    have := Gamma0_mem.mp hγ0; rwa [← ZMod.intCast_zmod_eq_zero_iff_dvd]
  obtain ⟨c', hc'⟩ := hc
  push_cast at hc'
  have hdet' : Matrix.det !![(γ 0 0 : ℤ), (p : ℤ) * γ 0 1; (N : ℤ) * p * c', γ 1 1] = 1 := by
    rw [Matrix.det_fin_two_of]; linear_combination hdet + (γ 0 1 : ℤ) * hc'
  set γ₁ : SL(2, ℤ) := ⟨_, hdet'⟩ with hγ₁
  have hγ₁0 : γ₁ ∈ Gamma0 N := by
    rw [Gamma0_mem]
    show (((N : ℤ) * p * c' : ℤ) : ZMod N) = 0
    push_cast; rw [ZMod.natCast_self]; ring
  refine ⟨γ₁, ?_, rfl, rfl, ?_, rfl⟩
  · refine Subgroup.mem_inf.mpr ⟨?_, ?_⟩
    · rw [CohCarrier.mem_GammaH_iff]
      refine ⟨hγ₁0, ?_⟩
      have hu : CohCarrier.gamma0Units N ⟨γ₁, hγ₁0⟩ = CohCarrier.gamma0Units N ⟨γ, hγ0N⟩ := by
        ext
        simp [Gamma0Map, hγ₁]
      rw [hu]; exact hγu
    · rw [Gamma0_mem]
      show (((N : ℤ) * p * c' : ℤ) : ZMod (N * p)) = 0
      have : (((N * p : ℕ) : ℤ) : ZMod (N * p)) = 0 := by rw [Int.cast_natCast, ZMod.natCast_self]
      push_cast at this ⊢
      rw [this]; ring
  · show (p : ℤ) * ((N : ℤ) * p * c') = γ 1 0
    linear_combination -hc'

scoped instance finiteIndex_GA' : (GA' N p H').FiniteIndex := by
  haveI : NeZero (N * p) := ⟨mul_ne_zero (NeZero.ne N) (NeZero.ne p)⟩
  refine Subgroup.finiteIndex_of_le (H := Gamma1 (N * p)) (le_inf ?_ (Gamma1_in_Gamma0 _))
  exact (Gamma1_le_of_dvd (dvd_mul_right N p)).trans (Gamma1_le_GammaH N H')

scoped instance finiteIndex_F1grp : (CohCarrier.GammaH (N * p) H).FiniteIndex := by
  haveI : NeZero (N * p) := ⟨mul_ne_zero (NeZero.ne N) (NeZero.ne p)⟩
  exact Subgroup.finiteIndex_of_le (Gamma1_le_GammaH (N * p) H)

scoped instance finiteIndex_GY : (GY N p H).FiniteIndex := by
  haveI : NeZero (N * p * p) := ⟨mul_ne_zero (mul_ne_zero (NeZero.ne N) (NeZero.ne p)) (NeZero.ne p)⟩
  refine Subgroup.finiteIndex_of_le (H := Gamma1 (N * p * p)) (le_inf ?_ (Gamma1_in_Gamma0 _))
  exact (Gamma1_le_of_dvd (dvd_mul_right (N * p) p)).trans (Gamma1_le_GammaH (N * p) H)

theorem AP_le_YY (hle : CohCarrier.GammaH (N * p) H ≤ CohCarrier.GammaH N H') :
    AP K N p H' ≤ YY K N p H := by
  show (FF K (GA' N p H')).map (qExpAlg K p) ≤ FF K (GY N p H)
  rw [← adjoin_qExpand_image]
  refine adjoin_le_iff.mpr ?_
  rintro x ⟨y, hy, rfl⟩
  have hsub := ModularCurve.qExpand_image_intFormRatiosC_subset K (Γ := GA' N p H')
    (Γ' := GY N p H) (T_mem_GA' N p H') p (conj_hyp_GA' N p H' H hle)
  have hy' : qExpand K p y ∈ (FF K (GA' N p H')).map (qExpAlg K p) := ⟨y, hy, rfl⟩
  have hmap : (FF K (GA' N p H')).map (qExpAlg K p) =
      adjoin K (qExpand K p '' intFormRatiosC K (GA' N p H')) := by
    show (qExpFunctionFieldC K (GA' N p H')).map _ = _
    rw [qExpFunctionFieldC, adjoin_map]
    rfl
  rw [hmap] at hy'
  have := adjoin.mono K _ _ (hsub.trans (intFormRatiosC_subset K _)) hy'
  rwa [adjoin_self] at this

omit [NeZero N] [NeZero p] in
theorem F1_le_YY : F1 K N p H ≤ YY K N p H := qExpFunctionFieldC_mono K inf_le_left

omit [NeZero N] in
theorem F1_le_XX : F1 K N p H ≤ XX K N p H' H := le_sup_left

theorem XX_le_YY (hle : CohCarrier.GammaH (N * p) H ≤ CohCarrier.GammaH N H') :
    XX K N p H' H ≤ YY K N p H :=
  sup_le (F1_le_YY K N p H) (AP_le_YY K N p H' H hle)

end Fields
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC.X1LDLaurent"

section OverC

variable (N p : ℕ) [NeZero N] [NeZero p] (H' : Subgroup (ZMod N)ˣ) (H : Subgroup (ZMod (N * p))ˣ)

abbrev idx : ℕ := (Gamma0 (p * (N * p))).relIndex (CohCarrier.GammaH (N * p) H)

omit [NeZero N] [NeZero p] in
theorem GY_relIndex_eq : (GY N p H).relIndex (CohCarrier.GammaH (N * p) H) = idx N p H := by
  rw [show GY N p H = CohCarrier.GammaH (N * p) H ⊓ Gamma0 (p * (N * p)) from by
    rw [GY, show N * p * p = p * (N * p) by ring], Subgroup.inf_relIndex_left]

theorem relIndex_GY_ne_zero : (GY N p H).relIndex (CohCarrier.GammaH (N * p) H) ≠ 0 := by
  intro h
  have := Subgroup.relIndex_mul_index (inf_le_left : GY N p H ≤ CohCarrier.GammaH (N * p) H)
  rw [h, zero_mul] at this
  exact Subgroup.FiniteIndex.index_ne_zero this.symm

omit [NeZero N] [NeZero p] in

theorem relfinrank_ne_zero_of_relrank_le {F E : Type*} [Field F] [Field E] [Algebra F E]
    {A B C : IntermediateField F E} (hAB : A ≤ B) (hBC : B ≤ C)
    {n : ℕ} (hn : relrank A C ≤ (n : Cardinal)) : relfinrank A B ≠ 0 := by
  have hmul := relrank_mul_relrank hAB hBC
  have hposB : 1 ≤ relrank B C := by
    rw [relrank_eq_rank_of_le hBC]
    exact Cardinal.one_le_iff_ne_zero.mpr (rank_pos.ne')
  have hle : relrank A B ≤ relrank A C := by
    calc relrank A B = relrank A B * 1 := (mul_one _).symm
      _ ≤ relrank A B * relrank B C := by gcongr
      _ = relrank A C := hmul
  have hlt : relrank A B < Cardinal.aleph0 := lt_of_le_of_lt (hle.trans hn) (Cardinal.natCast_lt_aleph0)
  have hpos : relrank A B ≠ 0 := by
    rw [relrank_eq_rank_of_le hAB]
    exact rank_pos.ne'
  rw [relfinrank_eq_toNat_relrank]
  intro h0
  rcases Cardinal.toNat_eq_zero.mp h0 with h | h
  · exact hpos h
  · exact not_le.mpr hlt h

theorem relfinrank_F1_YY_le_and_ne_zero :
    relfinrank (F1 ℂ N p H) (YY ℂ N p H) ≤ idx N p H ∧ relfinrank (F1 ℂ N p H) (YY ℂ N p H) ≠ 0 := by
  haveI : NeZero (N * p) := ⟨mul_ne_zero (NeZero.ne N) (NeZero.ne p)⟩
  have hU := ModularCurve.relrank_adjoin_qExpansion_div_le_relIndex (CohCarrier.GammaH (N * p) H)
    (GY N p H) inf_le_left (T_mem_GY N p H) (relIndex_GY_ne_zero N p H)
  change relrank (AA (CohCarrier.GammaH (N * p) H)) (AA (GY N p H)) ≤ _ at hU
  rw [AA_GammaH_eq, GY_relIndex_eq] at hU
  exact ⟨relfinrank_le_of_relrank_le (F1_le_YY ℂ N p H) (FF_le_AA _) hU,
    relfinrank_ne_zero_of_relrank_le (F1_le_YY ℂ N p H) (FF_le_AA _) hU⟩

theorem theta_mem_AP : jqNModC ℂ (p * (N * p)) ∈ AP ℂ N p H' := by
  haveI : NeZero (N * p) := ⟨mul_ne_zero (NeZero.ne N) (NeZero.ne p)⟩
  have hθ : jqNModC ℂ (N * p) ∈ FF ℂ (GA' N p H') := jqNModC_mem_FF ℂ (N * p) inf_le_right
  have : jqNModC ℂ (p * (N * p)) = qExpAlg ℂ p (jqNModC ℂ (N * p)) := by
    rw [qExpAlg_apply, jqNModC, jqNModC, qExpand_qExpand]
  rw [this]
  exact ⟨_, hθ, rfl⟩

theorem idx_le_relfinrank_F1_XX (hX0 : relfinrank (F1 ℂ N p H) (XX ℂ N p H' H) ≠ 0) :
    idx N p H ≤ relfinrank (F1 ℂ N p H) (XX ℂ N p H' H) := by
  haveI : NeZero (N * p) := ⟨mul_ne_zero (NeZero.ne N) (NeZero.ne p)⟩
  haveI : NeZero (p * (N * p)) := ⟨mul_ne_zero (NeZero.ne p) (mul_ne_zero (NeZero.ne N) (NeZero.ne p))⟩
  have hθX : jqNModC ℂ (p * (N * p)) ∈ XX ℂ N p H' H :=
    (le_sup_right : AP ℂ N p H' ≤ XX ℂ N p H' H) (theta_mem_AP N p H')
  obtain ⟨hint, hdeg⟩ := isIntegral_and_finrank_adjoin_le_relfinrank (F1_le_XX ℂ N p H' H) hX0 hθX
  obtain ⟨hint', _⟩ := isIntegral_and_natDegree_minpoly_le (FF_le_AA (CohCarrier.GammaH (N * p) H)) hint
  have hdeg' := finrank_adjoin_simple_le_of_le (FF_le_AA (CohCarrier.GammaH (N * p) H)) hint
  have hC := ModularCurve.relIndex_gamma0_le_relrank_adjoin_insert_jqNModC (CohCarrier.GammaH (N * p) H)
    (translation_mem_GammaH (N * p) H) (p * (N * p))
  change ((Gamma0 (p * (N * p))).relIndex (CohCarrier.GammaH (N * p) H) : Cardinal) ≤
    relrank (AA (CohCarrier.GammaH (N * p) H))
      (adjoin ℂ (insert (jqNModC ℂ (p * (N * p))) (anSet (CohCarrier.GammaH (N * p) H)))) at hC
  rw [AA, relrank_adjoin_insert_eq hint', Nat.cast_le] at hC
  exact hC.trans (hdeg'.trans hdeg)

theorem relfinrank_F1_XX_eq (hle : CohCarrier.GammaH (N * p) H ≤ CohCarrier.GammaH N H') :
    relfinrank (F1 ℂ N p H) (XX ℂ N p H' H) = relfinrank (F1 ℂ N p H) (YY ℂ N p H) ∧
      relfinrank (F1 ℂ N p H) (YY ℂ N p H) ≠ 0 := by
  obtain ⟨hup, hY0⟩ := relfinrank_F1_YY_le_and_ne_zero N p H
  have htower := relfinrank_mul_relfinrank (F1_le_XX ℂ N p H' H) (XX_le_YY ℂ N p H' H hle)
  have hX0 : relfinrank (F1 ℂ N p H) (XX ℂ N p H' H) ≠ 0 := by
    intro h0; apply hY0; rw [← htower, h0, zero_mul]
  have hb0 : relfinrank (XX ℂ N p H' H) (YY ℂ N p H) ≠ 0 := by
    intro h0; apply hY0; rw [← htower, h0, mul_zero]
  have hlow := idx_le_relfinrank_F1_XX N p H' H hX0
  refine ⟨le_antisymm ?_ (hup.trans hlow), hY0⟩
  calc relfinrank (F1 ℂ N p H) (XX ℂ N p H' H) = relfinrank (F1 ℂ N p H) (XX ℂ N p H' H) * 1 := (mul_one _).symm
    _ ≤ relfinrank (F1 ℂ N p H) (XX ℂ N p H' H) * relfinrank (XX ℂ N p H' H) (YY ℂ N p H) :=
        Nat.mul_le_mul_left _ (Nat.one_le_iff_ne_zero.mpr hb0)
    _ = relfinrank (F1 ℂ N p H) (YY ℂ N p H) := htower

end OverC
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC.X1LDLaurent"

section BaseChange

variable (N p : ℕ) [NeZero N] [NeZero p] (H' : Subgroup (ZMod N)ˣ) (H : Subgroup (ZMod (N * p))ˣ)

omit [NeZero N] [NeZero p] in
theorem F1_eq_bc (L : Type*) [Field L] [Algebra ℚ L] : F1 L N p H = laurentBaseChange L (F1 ℚ N p H) :=
  FF_eq_bc L _

omit [NeZero N] in
theorem XX_eq_bc (L : Type*) [Field L] [Algebra ℚ L] :
    XX L N p H' H = laurentBaseChange L (XX ℚ N p H' H) := by
  rw [XX, XX, laurentBaseChange_sup, AP, AP, laurentBaseChange_map, ← FF_eq_bc L, ← FF_eq_bc L]

omit [NeZero N] [NeZero p] in
theorem YY_eq_bc (L : Type*) [Field L] [Algebra ℚ L] : YY L N p H = laurentBaseChange L (YY ℚ N p H) :=
  FF_eq_bc L _

theorem relfinrank_bc2 (L : Type*) [Field L] [Algebra ℚ L] :
    relfinrank (F1 L N p H) (XX L N p H' H) = relfinrank (F1 ℚ N p H) (XX ℚ N p H' H) ∧
    relfinrank (F1 L N p H) (YY L N p H) = relfinrank (F1 ℚ N p H) (YY ℚ N p H) := by
  obtain ⟨t₁, ht₁, htr, hR⟩ := exists_witness_gen (CohCarrier.GammaH (N * p) H)
    (translation_mem_GammaH (N * p) H) ℚ
  refine ⟨?_, ?_⟩
  · rw [F1_eq_bc N p H L, XX_eq_bc]
    exact relfinrank_laurentBaseChange_eq L (F1_le_XX ℚ N p H' H) ht₁ htr hR
  · rw [F1_eq_bc N p H L, YY_eq_bc]
    exact relfinrank_laurentBaseChange_eq L (F1_le_YY ℚ N p H) ht₁ htr hR

theorem XX_eq_YY_rat (hle : CohCarrier.GammaH (N * p) H ≤ CohCarrier.GammaH N H') :
    XX ℚ N p H' H = YY ℚ N p H := by
  obtain ⟨hXℚ, hYℚ⟩ := relfinrank_bc2 N p H' H ℚ
  obtain ⟨hXℂ, hYℂ⟩ := relfinrank_bc2 N p H' H ℂ
  obtain ⟨heqC, hY0C⟩ := relfinrank_F1_XX_eq N p H' H hle
  have heq : relfinrank (F1 ℚ N p H) (XX ℚ N p H' H) = relfinrank (F1 ℚ N p H) (YY ℚ N p H) := by
    rw [← hXℂ, ← hYℂ]; exact heqC
  have hY0 : relfinrank (F1 ℚ N p H) (YY ℚ N p H) ≠ 0 := by rw [← hYℂ]; exact hY0C
  haveI := finite_extendScalars_of_relfinrank_ne_zero (F1_le_YY ℚ N p H) hY0
  have hle' : extendScalars (F1_le_XX ℚ N p H' H) ≤ extendScalars (F1_le_YY ℚ N p H) :=
    (extendScalars_le_extendScalars_iff _ _).mpr (XX_le_YY ℚ N p H' H hle)
  have hfr : Module.finrank ↥(F1 ℚ N p H) ↥(extendScalars (F1_le_XX ℚ N p H' H)) =
      Module.finrank ↥(F1 ℚ N p H) ↥(extendScalars (F1_le_YY ℚ N p H)) := by
    rw [← relfinrank_eq_finrank_of_le, ← relfinrank_eq_finrank_of_le]; exact heq
  have hext := IntermediateField.eq_of_le_of_finrank_eq hle' hfr
  ext x
  have := SetLike.ext_iff.mp hext x
  exact this

theorem XX_eq_YY (L : Type*) [Field L] [Algebra ℚ L]
    (hle : CohCarrier.GammaH (N * p) H ≤ CohCarrier.GammaH N H') : XX L N p H' H = YY L N p H := by
  rw [XX_eq_bc, YY_eq_bc, XX_eq_YY_rat N p H' H hle]

end BaseChange
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC.X1LDLaurent"

end XHGEN
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC.X1LDLaurent P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC.XHGEN"

p2m_open "ModularCurve~coeffEmb_qExpand" in open  CongruenceSubgroup X1LDMain X1LDLaurent XHGEN in
theorem solution
    (L : Type*) [Field L] [Algebra ℚ L] (N p : ℕ) [NeZero N] [NeZero p] (M : ℕ) [NeZero M]
    (hM : M = N * p) (H' : Subgroup (ZMod N)ˣ) (H : Subgroup (ZMod M)ˣ)
    (hle : CohCarrier.GammaH M H ≤ CohCarrier.GammaH N H') :
    ModularCurve.laurentBaseChange L (ModularCurve.xHFunctionField M H) ⊔
        IntermediateField.adjoin L (ModularCurve.qExpand L p ''
          (ModularCurve.laurentBaseChange L (ModularCurve.xHTopFunctionFieldC ℚ N H' (N * p)) :
            Set (LaurentSeries L)))
      = ModularCurve.laurentBaseChange L (ModularCurve.xHTopFunctionFieldC ℚ M H (M * p)) := by
  subst hM
  change laurentBaseChange L (FF ℚ (CohCarrier.GammaH (N * p) H)) ⊔
      IntermediateField.adjoin L (qExpand L p '' (laurentBaseChange L (FF ℚ (GA' N p H')) : Set _))
    = laurentBaseChange L (FF ℚ (GY N p H))
  rw [laurentBaseChange_qExpFunctionFieldC, laurentBaseChange_qExpFunctionFieldC,
    laurentBaseChange_qExpFunctionFieldC, adjoin_qExpand_image]
  exact XX_eq_YY N p H' H L hle

end
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC.X1LDLaurent P2MW.S_ModularCurve_laurentBaseChange_xHFunctionField_sup_adjoin_qExpand_xHTopFunctionFieldC.XHGEN"
