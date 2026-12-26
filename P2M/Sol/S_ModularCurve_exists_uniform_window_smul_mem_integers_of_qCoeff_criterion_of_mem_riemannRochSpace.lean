module
public import Definitions.Def_AlgebraicCurve_SemistableCharts
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import Theorems.Thm_ModularCurve_exists_finiteDimensional_forall_coeff_mem
public import Theorems.Thm_ModularCurve_exists_smul_forall_coeff_mem_and_exists_not_mem_nonunits
public import Theorems.Thm_ValuationSubring_exists_algEquiv_smul_eq_of_liesOverPrime
public import Theorems.Thm_ValuationSubring_exists_uniform_pow_mul_mem_of_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_exists_uniform_window_smul_mem_integers_of_qCoeff_criterion_of_mem_riemannRochSpace
attribute [-instance] AlgebraicCurve.instFundamentalIdentityOfSumRamificationInertia AlgebraicCurve.Place.instIsScalarTowerResidueFieldRestrictPushforward AlgebraicCurve.Place.instAlgebraResidueFieldRestrictPushforward AlgebraicCurve.Place.instIsLocalHomRestrictInclusion AlgebraicCurve.IsCurveOver.instNontrivialKaehler AlgebraicCurve.IsCurveOver.instFreeKaehler AlgebraicCurve.IsCurveOver.toHasPrincipalDivisors AlgebraicCurve.IsCurveOver.instFiniteResidue AlgebraicCurve.Place.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicValuation AlgebraicCurve.Place.instIsTrivialOnWithZeroMultiplicativeIntAdicValuation ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois
attribute [-simp] ModularCurve.PlaceSpecialization.mk.injEq ModularCurve.PlaceSpecialization.mk.sizeOf_spec ModularCurve.coe_heckeBetaBarRingHom ModularCurve.coe_heckeBetaBar ModularCurve.coe_heckeAlphaBar AlgebraicCurve.Divisor.degree_pushforwardAlong AlgebraicCurve.Pic0.coe_degZeroCorrespondence AlgebraicCurve.Place.mem_fiberAlong AlgebraicCurve.Divisor.mapRestrict_single AlgebraicCurve.Divisor.pushforward_single AlgebraicCurve.Place.coe_restrictInclusion AlgebraicCurve.Place.mem_fiber AlgebraicCurve.Place.restrict_toValuationSubring AlgebraicCurve.Divisor.degree_pushforward AlgebraicCurve.Place.restrictResidueMap_residue AlgebraicCurve.Pic0.coe_pushforwardDegZeroHom AlgebraicCurve.Pic0.coe_pullbackDegZeroHom AlgebraicCurve.IsFrobeniusEndo.frobNormRingHom_apply ModularCurve.frobeniusPushforwardGeomLevelPic0_mk ModularCurve.coe_frobeniusGeomLevelEquiv_apply ModularCurve.coe_frobeniusPushforwardGeomLevelDegZero ModularCurve.heckeFibreGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusGeomLevel_apply_coe ModularCurve.frobeniusPullbackGeomLevelPic0OfIsCurveOver_mk ModularCurve.coe_heckeFibreGeomLevelDegZero ModularCurve.coe_frobeniusPullbackGeomLevelDegZero ModularCurve.frobeniusPullbackGeomLevelPic0_mk ModularCurve.frobeniusPullbackGeomLevel_single ModularCurve.heckeFibreGeomLevelPic0_mk ModularCurve.frobeniusPushforwardGeomLevelPic0OfIsCurveOver_mk ModularCurve.frobeniusPushforwardGeomLevel_single ModularCurve.qExpandAlgC_apply AlgebraicCurve.Place.congrEquiv_symm_apply AlgebraicCurve.RationalFunctionField.heightOneSpectrumOfIrreducible_asIdeal AlgebraicCurve.Place.congrRingEquiv_toValuationSubring AlgebraicCurve.Place.congrEquiv_apply AlgebraicCurve.Place.coe_comapSymmRingEquiv_apply AlgebraicCurve.RationalFunctionField.deg_placeOfPoint AlgebraicCurve.coe_frobeniusPushforwardDegZero AlgebraicCurve.IsFrobeniusEndo.coe_frobeniusPullbackDegZero
attribute [-simp] ModularCurve.jqNModC_one ModularCurve.reduceModBivar_C_X ModularCurve.laurentMap_coeff ModularCurve.reduceModBivar_X ModularCurve.laurentMap_single ModularCurve.evalAtJInt_X ModularCurve.evalAtJMod_X ModularCurve.jqNMod_one ModularCurve.aeval_heckeGen ModularCurve.coe_mTorsionGaloisRep_apply ModularCurve.eisensteinSystem_of_dvd ModularCurve.eisensteinSystem_of_not_dvd ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.coe_cuspidalDivisor₀ ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul

set_option autoImplicit false
set_option Elab.async false
set_option Elab.async true

open AlgebraicCurve ModularCurve

namespace WindowDev

open IsLocalRing Polynomial

local notation "𝕂" => AlgebraicClosure ℚ

theorem window_mono {A : ValuationSubring 𝕂} {p : ℕ} {c : 𝕂} {B B' : ℕ} (h : B ≤ B')
    (hB : (p : 𝕂) ^ B * c ∈ A) : (p : 𝕂) ^ B' * c ∈ A := by
  rw [← Nat.sub_add_cancel h, pow_add, mul_assoc]
  exact mul_mem (pow_mem (natCast_mem A p) _) hB

end WindowDev

namespace WindowDev

open IsLocalRing Polynomial
open scoped Pointwise

local notation "𝕂" => AlgebraicClosure ℚ

theorem inv_mem_of_not_mem_nonunits {K : Type*} [Field K] (A : ValuationSubring K) {y : K}
    (hy : y ∉ A.nonunits) : y⁻¹ ∈ A := by
  by_contra h
  exact hy (A.inv_mem_nonunits_iff.mpr (Or.inr h) |> fun h' => by simpa using h')

theorem one_not_mem_nonunits {K : Type*} [Field K] (A : ValuationSubring K) :
    (1 : K) ∉ A.nonunits := by
  rw [ValuationSubring.mem_nonunits_iff, map_one]
  exact lt_irrefl 1

theorem algebraMap_laurentSeries_eq_single' (L : Type*) [Field L] (c : L) :
    algebraMap L (LaurentSeries L) c = HahnSeries.single 0 c := by
  have h1 : algebraMap L (PowerSeries L) c = PowerSeries.C c := by
    simp
  rw [HahnSeries.algebraMap_apply', h1, HahnSeries.ofPowerSeries_C]
  rfl

theorem mem_iff_smul_mem_smul (g : 𝕂 ≃ₐ[ℚ] 𝕂) (A : ValuationSubring 𝕂) (x : 𝕂) :
    x ∈ A ↔ g • x ∈ g • A := by
  rw [ValuationSubring.mem_smul_pointwise_iff_exists]
  constructor
  · exact fun h => ⟨x, h, rfl⟩
  · rintro ⟨s, hs, hsx⟩
    have : s = x := smul_left_cancel g hsx
    exact this ▸ hs

theorem abstract_face_fintype
    (F : IntermediateField 𝕂 (LaurentSeries 𝕂)) (V : Submodule 𝕂 F)
    {ι : Type} [Fintype ι] (s : ι → F) (hsV : ∀ l, s l ∈ V) (hs0 : ∀ l, s l ≠ 0)
    {p : ℕ} (hp : p.Prime)
    (hQ1a : ∀ f : F, ∃ K : IntermediateField ℚ 𝕂, FiniteDimensional ℚ K ∧
      ∀ k : ℤ, (f : LaurentSeries 𝕂).coeff k ∈ K)
    (hQ1b : ∀ f : F, f ∈ V → f ≠ 0 → ∀ A : ValuationSubring 𝕂, (p : 𝕂) ∈ A.nonunits →
      ∃ c : 𝕂, c ≠ 0 ∧ (∀ k : ℤ, ((c • f : F) : LaurentSeries 𝕂).coeff k ∈ A) ∧
        ∃ k : ℤ, ((c • f : F) : LaurentSeries 𝕂).coeff k ∉ A.nonunits)
    (hT : ∀ A A₀ : ValuationSubring 𝕂, (p : 𝕂) ∈ A.nonunits → (p : 𝕂) ∈ A₀.nonunits →
      ∃ g : 𝕂 ≃ₐ[ℚ] 𝕂, g • A = A₀)
    (hW : ∀ x : 𝕂, x ≠ 0 → ∃ B : ℕ, ∀ A : ValuationSubring 𝕂, (p : 𝕂) ∈ A.nonunits →
      (p : 𝕂) ^ B * x ∈ A ∧ (p : 𝕂) ^ B * x⁻¹ ∈ A) :
    ∃ B : ℕ, ∀ A : ValuationSubring 𝕂, (p : 𝕂) ∈ A.nonunits →
    ∀ (Fbar : Type) [Field Fbar] (O : ValuationSubring F) (res : O →+* Fbar),
      (∀ f : F, f ∈ V → (∀ k : ℤ, (f : LaurentSeries 𝕂).coeff k ∈ A) →
        (∃ k : ℤ, (f : LaurentSeries 𝕂).coeff k ∉ A.nonunits) → ∃ h : f ∈ O, res ⟨f, h⟩ ≠ 0) →
    ∀ l : ι, ∃ c : 𝕂, c ≠ 0 ∧ (p : 𝕂) ^ B * c ∈ A ∧ (p : 𝕂) ^ B * c⁻¹ ∈ A ∧
      ∃ h : c • s l ∈ O, res ⟨c • s l, h⟩ ≠ 0 := by
  classical

  have hcoeff : ∀ (c : 𝕂) (f : F) (k : ℤ),
      ((c • f : F) : LaurentSeries 𝕂).coeff k = c * (f : LaurentSeries 𝕂).coeff k := by
    intro c f k
    rw [IntermediateField.coe_smul, Algebra.smul_def, algebraMap_laurentSeries_eq_single',
      HahnSeries.coeff_single_zero_mul]

  suffices hone : ∀ l : ι, ∃ B : ℕ, ∀ A : ValuationSubring 𝕂, (p : 𝕂) ∈ A.nonunits →
      ∀ (Fbar : Type) [Field Fbar] (O : ValuationSubring F) (res : O →+* Fbar),
        (∀ f : F, f ∈ V → (∀ k : ℤ, (f : LaurentSeries 𝕂).coeff k ∈ A) →
          (∃ k : ℤ, (f : LaurentSeries 𝕂).coeff k ∉ A.nonunits) → ∃ h : f ∈ O, res ⟨f, h⟩ ≠ 0) →
        ∃ c : 𝕂, c ≠ 0 ∧ (p : 𝕂) ^ B * c ∈ A ∧ (p : 𝕂) ^ B * c⁻¹ ∈ A ∧
          ∃ h : c • s l ∈ O, res ⟨c • s l, h⟩ ≠ 0 by
    choose Bf hBf using hone
    refine ⟨Finset.univ.sup Bf, fun A hA Fbar _ O res hcrit l => ?_⟩
    obtain ⟨c, hc0, h1, h2, h, hres⟩ := hBf l A hA Fbar O res hcrit
    have hle : Bf l ≤ Finset.univ.sup Bf := Finset.le_sup (Finset.mem_univ l)
    exact ⟨c, hc0, window_mono hle h1, window_mono hle h2, h, hres⟩
  intro l
  set f : F := s l with hf
  obtain ⟨K, hKfd, haK⟩ := hQ1a f
  haveI := hKfd
  set a : ℤ → 𝕂 := fun k => (f : LaurentSeries 𝕂).coeff k with ha
  by_cases hex : ∃ A₀ : ValuationSubring 𝕂, (p : 𝕂) ∈ A₀.nonunits
  swap
  · exact ⟨0, fun A hA => (hex ⟨A, hA⟩).elim⟩
  obtain ⟨A₀, hA₀⟩ := hex

  have hg : ∀ A : {A : ValuationSubring 𝕂 // (p : 𝕂) ∈ A.nonunits}, ∃ g : 𝕂 ≃ₐ[ℚ] 𝕂,
      g • A.1 = A₀ := fun A => hT A.1 A₀ A.2 hA₀
  choose g hgA using hg
  let cls : {A : ValuationSubring 𝕂 // (p : 𝕂) ∈ A.nonunits} → (K →ₐ[ℚ] 𝕂) :=
    fun A => (g A).toAlgHom.comp K.val
  have htransport : ∀ A A' : {A : ValuationSubring 𝕂 // (p : 𝕂) ∈ A.nonunits},
      cls A = cls A' → ∀ x : 𝕂, x ∈ K → (x ∈ A.1 ↔ x ∈ A'.1) := by
    intro A A' hAA' x hx
    have h1 : x ∈ A.1 ↔ cls A ⟨x, hx⟩ ∈ A₀ := by
      rw [mem_iff_smul_mem_smul (g A) A.1 x, hgA A]; rfl
    have h2 : x ∈ A'.1 ↔ cls A' ⟨x, hx⟩ ∈ A₀ := by
      rw [mem_iff_smul_mem_smul (g A') A'.1 x, hgA A']; rfl
    rw [h1, h2, hAA']

  let good : (K →ₐ[ℚ] 𝕂) → ℤ → Prop := fun φ k₀ => a k₀ ≠ 0 ∧
    ∃ A : {A : ValuationSubring 𝕂 // (p : 𝕂) ∈ A.nonunits}, cls A = φ ∧ ∀ k, a k * (a k₀)⁻¹ ∈ A.1
  let rep : (K →ₐ[ℚ] 𝕂) → ℤ := fun φ => if h : ∃ k₀, good φ k₀ then h.choose else 0
  have hrep : ∀ φ, (∃ k₀, good φ k₀) → good φ (rep φ) := by
    intro φ h
    simp only [rep, dif_pos h]
    exact h.choose_spec
  let Bof : (K →ₐ[ℚ] 𝕂) → ℕ := fun φ => if h : a (rep φ) ≠ 0 then (hW (a (rep φ)) h).choose else 0
  have hBof : ∀ φ (h : a (rep φ) ≠ 0), ∀ A : ValuationSubring 𝕂, (p : 𝕂) ∈ A.nonunits →
      (p : 𝕂) ^ Bof φ * a (rep φ) ∈ A ∧ (p : 𝕂) ^ Bof φ * (a (rep φ))⁻¹ ∈ A := by
    intro φ h
    simp only [Bof, dif_pos h]
    exact (hW (a (rep φ)) h).choose_spec
  refine ⟨Finset.univ.sup Bof, fun A hA Fbar _ O res hcrit => ?_⟩

  obtain ⟨c', hc'0, hint, k₁, hk₁⟩ := hQ1b f (hsV l) (hs0 l) A hA
  have hint' : ∀ k, c' * a k ∈ A := fun k => by rw [← hcoeff]; exact hint k
  have hk₁' : c' * a k₁ ∉ A.nonunits := by rw [← hcoeff]; exact hk₁
  have hak₁ : a k₁ ≠ 0 := by
    intro h0
    apply hk₁'
    rw [h0, mul_zero, ValuationSubring.mem_nonunits_iff, map_zero]
    exact zero_lt_one
  let Acl : {A : ValuationSubring 𝕂 // (p : 𝕂) ∈ A.nonunits} := ⟨A, hA⟩
  have hgoodA : ∃ k₀, good (cls Acl) k₀ := by
    refine ⟨k₁, hak₁, Acl, rfl, fun k => ?_⟩
    have : a k * (a k₁)⁻¹ = (c' * a k) * (c' * a k₁)⁻¹ := by
      field_simp
    rw [this]
    exact mul_mem (hint' k) (inv_mem_of_not_mem_nonunits A hk₁')
  obtain ⟨hak₀, Astar, hcls, hmem⟩ := hrep (cls Acl) hgoodA
  set k₀ := rep (cls Acl) with hk₀

  have hmemA : ∀ k, a k * (a k₀)⁻¹ ∈ A := by
    intro k
    have hxK : a k * (a k₀)⁻¹ ∈ K := mul_mem (haK k) (inv_mem (haK k₀))
    exact (htransport Astar Acl hcls _ hxK).mp (hmem k)

  refine ⟨(a k₀)⁻¹, inv_ne_zero hak₀, ?_, ?_, ?_⟩
  · have hle : Bof (cls Acl) ≤ Finset.univ.sup Bof := Finset.le_sup (Finset.mem_univ _)
    exact window_mono hle (hBof (cls Acl) hak₀ A hA).2
  · have hle : Bof (cls Acl) ≤ Finset.univ.sup Bof := Finset.le_sup (Finset.mem_univ _)
    rw [inv_inv]
    exact window_mono hle (hBof (cls Acl) hak₀ A hA).1
  · apply hcrit ((a k₀)⁻¹ • f) (V.smul_mem _ (hsV l))
    · intro k
      rw [hcoeff, mul_comm]
      exact hmemA k
    · refine ⟨k₀, ?_⟩
      rw [hcoeff, inv_mul_cancel₀ hak₀]
      exact one_not_mem_nonunits A

end WindowDev

open scoped Pointwise in

theorem solution
    (N : ℕ) [NeZero N] {ι : Type} [Fintype ι] (n : ℕ) (t : ι → modularFunctionFieldBar N)
    (ht : ∀ l, t l ∈ riemannRochSpace ((n : ℤ) • Finsupp.single (cuspInftyBar N) (1 : ℤ))) (ht0 : ∀ l, t l ≠ 0)
    (p : ℕ) (hp : p.Prime) :
    ∃ B : ℕ, ∀ A : ValuationSubring (AlgebraicClosure ℚ), A.LiesOverPrime p →
    ∀ (Fbar : Type) [Field Fbar] [Algebra (IsLocalRing.ResidueField A) Fbar]
      (C : ComponentChart A (modularFunctionFieldBar N) Fbar),
      (∀ f : modularFunctionFieldBar N, f ∈ riemannRochSpace ((n : ℤ) • Finsupp.single (cuspInftyBar N) (1 : ℤ)) →
        (∀ k : ℤ, (f : LaurentSeries (AlgebraicClosure ℚ)).coeff k ∈ A) →
        (∃ k : ℤ, (f : LaurentSeries (AlgebraicClosure ℚ)).coeff k ∉ A.nonunits) →
        ∃ h : f ∈ C.integers, C.residue ⟨f, h⟩ ≠ 0) →
    ∀ l : ι, ∃ c : AlgebraicClosure ℚ, c ≠ 0 ∧ (p : AlgebraicClosure ℚ) ^ B * c ∈ A ∧
      (p : AlgebraicClosure ℚ) ^ B * c⁻¹ ∈ A ∧
      ∃ h : c • t l ∈ C.integers, C.residue ⟨c • t l, h⟩ ≠ 0 := by
  obtain ⟨B, hB⟩ := WindowDev.abstract_face_fintype (modularFunctionFieldBar N)
    (riemannRochSpace ((n : ℤ) • Finsupp.single (cuspInftyBar N) (1 : ℤ))) t ht ht0 hp
    (fun f => ModularCurve.exists_finiteDimensional_forall_coeff_mem N f)
    (fun f hf hf0 A hA =>
      ModularCurve.exists_smul_forall_coeff_mem_and_exists_not_mem_nonunits N n f hf hf0 A hp hA)
    (fun A A₀ hA hA₀ => ValuationSubring.exists_algEquiv_smul_eq_of_liesOverPrime hp A A₀ hA hA₀)
    (fun x hx => ValuationSubring.exists_uniform_pow_mul_mem_of_liesOverPrime hp hx)
  refine ⟨B, fun A hA Fbar _ _ C hcrit l => ?_⟩
  exact hB A hA Fbar C.integers C.residue hcrit l
