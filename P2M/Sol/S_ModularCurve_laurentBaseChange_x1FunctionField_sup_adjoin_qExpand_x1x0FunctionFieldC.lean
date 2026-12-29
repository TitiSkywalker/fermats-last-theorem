module
public import Mathlib
public import Definitions.Def_ModularCurve_X1HeckeOperator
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
namespace P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.qInftyPlaceBar_toValuationSubring ModularCurve.qSeriesBar_zero ModularCurve.qSeriesBar_add ModularCurve.cuspInftyFull_toValuationSubring ModularCurve.qInftyPlaceRat_toValuationSubring ModularCurve.qSeriesBar_mul ModularCurve.qSeriesBar_div ModularCurve.qSeriesBar_eq_zero_iff ModularCurve.coe_uniformizerBar ModularCurve.qSeriesBar_pow ModularCurve.cuspInfty_toValuationSubring ModularCurve.qSeriesBar_one ModularCurve.qSeriesBar_inv ModularCurve.qSeriesBar_sub ModularCurve.qSeriesBar_neg ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver
attribute [-simp] AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven
attribute [-simp] ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

noncomputable section

open scoped MatrixGroups

namespace X1LDGroups

open CongruenceSubgroup Matrix

theorem mem_Gamma0_iff_dvd (n : ℕ) (A : SL(2, ℤ)) : A ∈ Gamma0 n ↔ (n : ℤ) ∣ A 1 0 := by
  rw [Gamma0_mem, ZMod.intCast_zmod_eq_zero_iff_dvd]

theorem T_mem_Gamma1 (M : ℕ) : ModularGroup.T ∈ Gamma1 M := by
  simp [Gamma1_mem, ModularGroup.T]

theorem T_mem_Gamma0 (n : ℕ) : ModularGroup.T ∈ Gamma0 n := by
  simp [ModularGroup.T]

theorem T_mem_inf (M t : ℕ) : ModularGroup.T ∈ Gamma1 M ⊓ Gamma0 t :=
  Subgroup.mem_inf.mpr ⟨T_mem_Gamma1 M, T_mem_Gamma0 t⟩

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
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1LDLaurent"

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

theorem AA_Gamma1_eq (M : ℕ) [NeZero M] : AA (Gamma1 M) = FF ℂ (Gamma1 M) := by
  refine le_antisymm ?_ (FF_le_AA _)
  refine adjoin_le_iff.mpr ?_
  rintro x ⟨k, f, g, hg, rfl⟩
  have hgrp : ((CohCarrier.GammaH M ⊥ : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) ≤
      ((Gamma1 M : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) := by
    rw [ModularCurve.GammaH_bot]
  have hg' : restrictForm hgrp g ≠ 0 := by
    intro h0
    apply hg
    have : (⇑g : ℍ → ℂ) = 0 := by
      rw [← coe_restrictForm hgrp g, h0]; rfl
    rw [this]
    exact qExpansion_zero 1
  have hmem := ModularCurve.qExpansion_div_mem_laurentBaseChange_xHFunctionField M ⊥
    (restrictForm hgrp f) (restrictForm hgrp g) hg'
  rw [coe_restrictForm, coe_restrictForm] at hmem
  have hfield : laurentBaseChange ℂ (xHFunctionField M ⊥) = FF ℂ (Gamma1 M) := by
    rw [show xHFunctionField M ⊥ = qExpFunctionFieldC ℚ (Gamma1 M) from by
      rw [xHFunctionField, xHFunctionFieldC_bot]; rfl]
    exact laurentBaseChange_qExpFunctionFieldC ℂ (Gamma1 M)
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

section Fields

variable (K : Type*) [Field K] (M ℓ ℓ' : ℕ) [NeZero M] [NeZero ℓ] [NeZero ℓ']

abbrev GA : Subgroup SL(2, ℤ) := Gamma1 M ⊓ Gamma0 (M * ℓ)

abbrev GB : Subgroup SL(2, ℤ) := Gamma1 M ⊓ Gamma0 (M * ℓ')

abbrev QQ : IntermediateField K (LaurentSeries K) := (FF K (Gamma1 M)).map (qExpAlg K ℓ)

abbrev BP : IntermediateField K (LaurentSeries K) := (FF K (GB M ℓ')).map (qExpAlg K ℓ)

end Fields
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1LDLaurent"

section OverC

variable (M ℓ ℓ' : ℕ) [NeZero M] [NeZero ℓ] [NeZero ℓ']

theorem theta_mem_BP : jqNModC ℂ (ℓ * (M * ℓ')) ∈ BP ℂ M ℓ ℓ' := by
  have hθ : jqNModC ℂ (M * ℓ') ∈ FF ℂ (GB M ℓ') := jqNModC_mem_FF ℂ (M * ℓ') inf_le_right
  have : jqNModC ℂ (ℓ * (M * ℓ')) = qExpAlg ℂ ℓ (jqNModC ℂ (M * ℓ')) := by
    rw [qExpAlg_apply, jqNModC, jqNModC, qExpand_qExpand]
  rw [this]
  exact ⟨_, hθ, rfl⟩

theorem relIndex_GB_ne_zero : (GB M ℓ').relIndex (Gamma1 M) ≠ 0 := by
  haveI : NeZero (M * ℓ') := ⟨mul_ne_zero (NeZero.ne M) (NeZero.ne ℓ')⟩
  haveI : (GB M ℓ').FiniteIndex :=
    Subgroup.finiteIndex_of_le (H := Gamma1 (M * ℓ'))
      (le_inf (Gamma1_le_of_dvd (dvd_mul_right M ℓ')) (Gamma1_in_Gamma0 _))
  intro h
  have := Subgroup.relIndex_mul_index (inf_le_left : GB M ℓ' ≤ Gamma1 M)
  rw [h, zero_mul] at this
  exact Subgroup.FiniteIndex.index_ne_zero this.symm

end OverC
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1LDLaurent"

section BaseChange

variable (M ℓ ℓ' : ℕ) [NeZero M] [NeZero ℓ] [NeZero ℓ']

theorem FF_eq_bc (L : Type*) [Field L] [Algebra ℚ L] (Γ : Subgroup SL(2, ℤ)) :
    FF L Γ = laurentBaseChange L (FF ℚ Γ) := (laurentBaseChange_qExpFunctionFieldC L Γ).symm

theorem exists_witness_gen (L : Type*) [Field L] [Algebra ℚ L] :
    ∃ t : LaurentSeries L, t ∈ FF L (Gamma1 M) ∧ Transcendental L t ∧
      relfinrank L⟮t⟯ (FF L (Gamma1 M)) ≠ 0 := by
  obtain ⟨x, hxtr, hxfin⟩ :=
    ModularCurve.JOneES.exists_transcendental_finiteDimensional_laurentBaseChange L (Gamma1 M)
      (T_mem_Gamma1 M)
  haveI := hxfin
  have hR : relfinrank L⟮(x : LaurentSeries L)⟯ (laurentBaseChange L (FF ℚ (Gamma1 M))) ≠ 0 := by
    rw [relfinrank_adjoin_simple_eq_finrank]

    convert (Module.finrank_pos (R := ↥L⟮x⟯)
      (M := ↥(laurentBaseChange L (FF ℚ (Gamma1 M))))).ne' using 3
  refine ⟨x, ?_, transcendental_coe hxtr, ?_⟩
  · show (x : LaurentSeries L) ∈ qExpFunctionFieldC L (Gamma1 M)
    rw [← laurentBaseChange_qExpFunctionFieldC L (Gamma1 M)]
    exact x.2
  · show relfinrank L⟮(x : LaurentSeries L)⟯ (qExpFunctionFieldC L (Gamma1 M)) ≠ 0
    rw [← laurentBaseChange_qExpFunctionFieldC L (Gamma1 M)]
    exact hR

end BaseChange
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1LDLaurent"

end X1LDMain
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1LDLaurent"

namespace X1GEN2

p2m_open "ModularCurve~coeffEmb_qExpand IntermediateField HahnSeries CongruenceSubgroup UpperHalfPlane"
open X1LDGroups X1LDField X1LDLaurent X1LDMain
open scoped MatrixGroups

section Fields

variable (K : Type*) [Field K] (N t q : ℕ) [NeZero N] [NeZero t] [NeZero q]

abbrev GA' : Subgroup SL(2, ℤ) := Gamma1 N ⊓ Gamma0 (N * q)

abbrev GY : Subgroup SL(2, ℤ) := Gamma1 (N * t) ⊓ Gamma0 (N * t * q)

abbrev F1 : IntermediateField K (LaurentSeries K) := FF K (Gamma1 (N * t))

abbrev AP : IntermediateField K (LaurentSeries K) := (FF K (GA' N q)).map (qExpAlg K t)

abbrev XX : IntermediateField K (LaurentSeries K) := F1 K N t ⊔ AP K N t q

abbrev YY : IntermediateField K (LaurentSeries K) := FF K (GY N t q)

theorem conj_hyp_GA' :
    ∀ γ ∈ GY N t q, ∃ γ₁ ∈ GA' N q,
      γ₁ 0 0 = γ 0 0 ∧ γ₁ 0 1 = (t : ℤ) * γ 0 1 ∧ (t : ℤ) * γ₁ 1 0 = γ 1 0 ∧ γ₁ 1 1 = γ 1 1 := by
  intro γ hγ
  obtain ⟨hγ1, hγ0⟩ := Subgroup.mem_inf.mp hγ
  obtain ⟨k, hk⟩ := (mem_Gamma0_iff_dvd (N * t * q) γ).mp hγ0
  have hγ1' : γ ∈ Gamma1 N := Gamma1_le_of_dvd (dvd_mul_right N t) hγ1
  obtain ⟨h00, h11, h10⟩ := (Gamma1_mem N γ).mp hγ1'
  have hdet : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
    have := Matrix.SpecialLinearGroup.det_coe γ
    rw [Matrix.det_fin_two] at this
    linarith
  refine ⟨⟨!![γ 0 0, (t : ℤ) * γ 0 1; (N : ℤ) * (q : ℤ) * k, γ 1 1], ?_⟩, ?_, ?_, ?_, ?_, ?_⟩
  · rw [Matrix.det_fin_two_of]
    rw [hk] at hdet
    push_cast at hdet
    linear_combination hdet
  · refine Subgroup.mem_inf.mpr ⟨?_, ?_⟩
    · rw [Gamma1_mem]
      refine ⟨?_, ?_, ?_⟩
      · exact h00
      · exact h11
      · simp
    · rw [mem_Gamma0_iff_dvd]
      refine ⟨k, ?_⟩
      simp
  · simp
  · simp
  · simp [hk]; push_cast; ring
  · simp

scoped instance finiteIndex_GA' : (GA' N q).FiniteIndex :=
  Subgroup.finiteIndex_of_le (H := Gamma1 (N * q))
    (le_inf (Gamma1_le_of_dvd (dvd_mul_right N q)) (Gamma1_in_Gamma0 _))

theorem AP_le_YY : AP K N t q ≤ YY K N t q := by
  show (FF K (GA' N q)).map (qExpAlg K t) ≤ FF K (GY N t q)
  rw [← adjoin_qExpand_image]
  refine adjoin_le_iff.mpr ?_
  rintro x ⟨y, hy, rfl⟩
  have hsub := ModularCurve.qExpand_image_intFormRatiosC_subset K (Γ := GA' N q)
    (Γ' := GY N t q) (T_mem_inf N (N * q)) t (conj_hyp_GA' N t q)
  have hy' : qExpand K t y ∈ (FF K (GA' N q)).map (qExpAlg K t) := ⟨y, hy, rfl⟩
  have hmap : (FF K (GA' N q)).map (qExpAlg K t) =
      adjoin K (qExpand K t '' intFormRatiosC K (GA' N q)) := by
    show (qExpFunctionFieldC K (GA' N q)).map _ = _
    rw [qExpFunctionFieldC, adjoin_map]
    rfl
  rw [hmap] at hy'
  have := adjoin.mono K _ _ (hsub.trans (intFormRatiosC_subset K _)) hy'
  rwa [adjoin_self] at this

theorem F1_le_YY : F1 K N t ≤ YY K N t q := qExpFunctionFieldC_mono K inf_le_left

theorem F1_le_XX : F1 K N t ≤ XX K N t q := le_sup_left

theorem XX_le_YY : XX K N t q ≤ YY K N t q := sup_le (F1_le_YY K N t q) (AP_le_YY K N t q)

end Fields
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1LDLaurent"

section OverC

variable (N t q : ℕ) [NeZero N] [NeZero t] [NeZero q]

abbrev idx : ℕ := (Gamma0 (t * (N * q))).relIndex (Gamma1 (N * t))

theorem GY_relIndex_eq : (GY N t q).relIndex (Gamma1 (N * t)) = idx N t q := by
  rw [show GY N t q = Gamma1 (N * t) ⊓ Gamma0 (t * (N * q)) from by
    rw [GY, show N * t * q = t * (N * q) by ring], Subgroup.inf_relIndex_left]

omit [NeZero N] [NeZero t] [NeZero q] in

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
  have hlt : relrank A B < Cardinal.aleph0 := lt_of_le_of_lt (hle.trans hn) (Cardinal.nat_lt_aleph0 n)
  have hpos : relrank A B ≠ 0 := by
    rw [relrank_eq_rank_of_le hAB]
    exact rank_pos.ne'
  rw [relfinrank_eq_toNat_relrank]
  intro h0
  rcases Cardinal.toNat_eq_zero.mp h0 with h | h
  · exact hpos h
  · exact not_le.mpr hlt h

theorem relfinrank_F1_YY_le_and_ne_zero :
    relfinrank (F1 ℂ N t) (YY ℂ N t q) ≤ idx N t q ∧ relfinrank (F1 ℂ N t) (YY ℂ N t q) ≠ 0 := by
  haveI : NeZero (N * t) := ⟨mul_ne_zero (NeZero.ne N) (NeZero.ne t)⟩
  have hU := ModularCurve.relrank_adjoin_qExpansion_div_le_relIndex (Gamma1 (N * t)) (GY N t q)
    inf_le_left (T_mem_inf (N * t) (N * t * q)) (relIndex_GB_ne_zero (N * t) q)
  change relrank (AA (Gamma1 (N * t))) (AA (GY N t q)) ≤ _ at hU
  rw [AA_Gamma1_eq, GY_relIndex_eq] at hU
  exact ⟨relfinrank_le_of_relrank_le (F1_le_YY ℂ N t q) (FF_le_AA _) hU,
    relfinrank_ne_zero_of_relrank_le (F1_le_YY ℂ N t q) (FF_le_AA _) hU⟩

theorem idx_le_relfinrank_F1_XX (hX0 : relfinrank (F1 ℂ N t) (XX ℂ N t q) ≠ 0) :
    idx N t q ≤ relfinrank (F1 ℂ N t) (XX ℂ N t q) := by
  haveI : NeZero (N * t) := ⟨mul_ne_zero (NeZero.ne N) (NeZero.ne t)⟩

  have hθX : jqNModC ℂ (t * (N * q)) ∈ XX ℂ N t q := (le_sup_right : AP ℂ N t q ≤ XX ℂ N t q) (theta_mem_BP N t q)
  obtain ⟨hint, hdeg⟩ := isIntegral_and_finrank_adjoin_le_relfinrank (F1_le_XX ℂ N t q) hX0 hθX

  obtain ⟨hint', _⟩ := isIntegral_and_natDegree_minpoly_le (FF_le_AA (Gamma1 (N * t))) hint
  have hdeg' := finrank_adjoin_simple_le_of_le (FF_le_AA (Gamma1 (N * t))) hint
  have hC := ModularCurve.relIndex_gamma0_le_relrank_adjoin_insert_jqNModC (Gamma1 (N * t))
    (T_mem_Gamma1 (N * t)) (t * (N * q))
  change ((Gamma0 (t * (N * q))).relIndex (Gamma1 (N * t)) : Cardinal) ≤
    relrank (AA (Gamma1 (N * t))) (adjoin ℂ (insert (jqNModC ℂ (t * (N * q))) (anSet (Gamma1 (N * t))))) at hC
  rw [AA, relrank_adjoin_insert_eq hint', Nat.cast_le] at hC
  exact hC.trans (hdeg'.trans hdeg)

theorem relfinrank_F1_XX_eq :
    relfinrank (F1 ℂ N t) (XX ℂ N t q) = relfinrank (F1 ℂ N t) (YY ℂ N t q) ∧
      relfinrank (F1 ℂ N t) (YY ℂ N t q) ≠ 0 := by
  obtain ⟨hup, hY0⟩ := relfinrank_F1_YY_le_and_ne_zero N t q
  have htower := relfinrank_mul_relfinrank (F1_le_XX ℂ N t q) (XX_le_YY ℂ N t q)

  have hX0 : relfinrank (F1 ℂ N t) (XX ℂ N t q) ≠ 0 := by
    intro h0; apply hY0; rw [← htower, h0, zero_mul]
  have hb0 : relfinrank (XX ℂ N t q) (YY ℂ N t q) ≠ 0 := by
    intro h0; apply hY0; rw [← htower, h0, mul_zero]
  have hlow := idx_le_relfinrank_F1_XX N t q hX0
  refine ⟨le_antisymm ?_ (hup.trans hlow), hY0⟩
  calc relfinrank (F1 ℂ N t) (XX ℂ N t q) = relfinrank (F1 ℂ N t) (XX ℂ N t q) * 1 := (mul_one _).symm
    _ ≤ relfinrank (F1 ℂ N t) (XX ℂ N t q) * relfinrank (XX ℂ N t q) (YY ℂ N t q) :=
        Nat.mul_le_mul_left _ (Nat.one_le_iff_ne_zero.mpr hb0)
    _ = relfinrank (F1 ℂ N t) (YY ℂ N t q) := htower

end OverC
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1LDLaurent"

section BaseChange

variable (N t q : ℕ) [NeZero N] [NeZero t] [NeZero q]

theorem F1_eq_bc (L : Type*) [Field L] [Algebra ℚ L] : F1 L N t = laurentBaseChange L (F1 ℚ N t) :=
  FF_eq_bc L _

theorem XX_eq_bc (L : Type*) [Field L] [Algebra ℚ L] : XX L N t q = laurentBaseChange L (XX ℚ N t q) := by
  rw [XX, XX, laurentBaseChange_sup, AP, AP, laurentBaseChange_map, ← FF_eq_bc L, ← FF_eq_bc L]

theorem YY_eq_bc (L : Type*) [Field L] [Algebra ℚ L] : YY L N t q = laurentBaseChange L (YY ℚ N t q) :=
  FF_eq_bc L _

theorem relfinrank_bc2 (L : Type*) [Field L] [Algebra ℚ L] :
    relfinrank (F1 L N t) (XX L N t q) = relfinrank (F1 ℚ N t) (XX ℚ N t q) ∧
    relfinrank (F1 L N t) (YY L N t q) = relfinrank (F1 ℚ N t) (YY ℚ N t q) := by
  haveI : NeZero (N * t) := ⟨mul_ne_zero (NeZero.ne N) (NeZero.ne t)⟩
  obtain ⟨t₁, ht₁, htr, hR⟩ := exists_witness_gen (N * t) ℚ
  refine ⟨?_, ?_⟩
  · rw [F1_eq_bc N t L, XX_eq_bc]
    exact relfinrank_laurentBaseChange_eq L (F1_le_XX ℚ N t q) ht₁ htr hR
  · rw [F1_eq_bc N t L, YY_eq_bc]
    exact relfinrank_laurentBaseChange_eq L (F1_le_YY ℚ N t q) ht₁ htr hR

theorem XX_eq_YY_rat : XX ℚ N t q = YY ℚ N t q := by
  obtain ⟨hXℚ, hYℚ⟩ := relfinrank_bc2 N t q ℚ
  obtain ⟨hXℂ, hYℂ⟩ := relfinrank_bc2 N t q ℂ
  obtain ⟨heqC, hY0C⟩ := relfinrank_F1_XX_eq N t q
  have heq : relfinrank (F1 ℚ N t) (XX ℚ N t q) = relfinrank (F1 ℚ N t) (YY ℚ N t q) := by
    rw [← hXℂ, ← hYℂ]; exact heqC
  have hY0 : relfinrank (F1 ℚ N t) (YY ℚ N t q) ≠ 0 := by rw [← hYℂ]; exact hY0C

  haveI := finite_extendScalars_of_relfinrank_ne_zero (F1_le_YY ℚ N t q) hY0
  have hle : extendScalars (F1_le_XX ℚ N t q) ≤ extendScalars (F1_le_YY ℚ N t q) :=
    (extendScalars_le_extendScalars_iff _ _).mpr (XX_le_YY ℚ N t q)
  have hfr : Module.finrank ↥(F1 ℚ N t) ↥(extendScalars (F1_le_XX ℚ N t q)) =
      Module.finrank ↥(F1 ℚ N t) ↥(extendScalars (F1_le_YY ℚ N t q)) := by
    rw [← relfinrank_eq_finrank_of_le, ← relfinrank_eq_finrank_of_le]; exact heq
  have hext := IntermediateField.eq_of_le_of_finrank_eq hle hfr
  ext x
  have := SetLike.ext_iff.mp hext x
  exact this

theorem XX_eq_YY (L : Type*) [Field L] [Algebra ℚ L] : XX L N t q = YY L N t q := by
  rw [XX_eq_bc, YY_eq_bc, XX_eq_YY_rat]

end BaseChange
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1LDLaurent"

end X1GEN2
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1LDLaurent P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1GEN2"

p2m_open "ModularCurve~coeffEmb_qExpand" in open  CongruenceSubgroup X1LDMain X1LDLaurent X1GEN2 in
theorem solution
    (L : Type*) [Field L] [Algebra ℚ L] (N t q : ℕ) [NeZero N] [NeZero t] [NeZero q]
    (N' : ℕ) (hN' : N' = N * t) :
    ModularCurve.laurentBaseChange L (ModularCurve.x1FunctionField N') ⊔
        IntermediateField.adjoin L (ModularCurve.qExpand L t ''
          (ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ N (N * q)) :
            Set (LaurentSeries L)))
      = ModularCurve.laurentBaseChange L (ModularCurve.x1x0FunctionFieldC ℚ N' (N' * q)) := by
  subst hN'
  change laurentBaseChange L (FF ℚ (Gamma1 (N * t))) ⊔
      IntermediateField.adjoin L (qExpand L t '' (laurentBaseChange L (FF ℚ (GA' N q)) : Set _))
    = laurentBaseChange L (FF ℚ (GY N t q))
  rw [laurentBaseChange_qExpFunctionFieldC, laurentBaseChange_qExpFunctionFieldC,
    laurentBaseChange_qExpFunctionFieldC, adjoin_qExpand_image]
  exact XX_eq_YY N t q L

end
p2m_reactivate "P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1LDLaurent P2MW.S_ModularCurve_laurentBaseChange_x1FunctionField_sup_adjoin_qExpand_x1x0FunctionFieldC.X1GEN2"
