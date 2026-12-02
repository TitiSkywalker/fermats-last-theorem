import Mathlib
import Definitions.Def_ModularCurve_CharLDegeneracyHecke
import Definitions.Def_ModularCurve_QExpansionDiff
import Definitions.Def_AlgebraicCurve_Correspondence
import Definitions.Def_ModularCurve_X0ModL
import Definitions.Def_ModularCurve_PhiGen
import Definitions.Def_ModularCurve_CharLSpecialFibreLevelNDictionary
import Definitions.Def_ModularCurve_ModPFormFn
import Definitions.Def_CuspForm_ModPForms
import Theorems.Thm_ModularCurve_theta_coeff
import Theorems.Thm_ModularCurve_charLDegeneracyRoof_eq_modularFunctionFieldFullC_mul
import Theorems.Thm_ModularCurve_modularFunctionFieldC_eq_modularFunctionFieldFullC
import Theorems.Thm_ModularCurve_finrank_adjoin_jqModC_modularFunctionFieldFullC_eq_dedekindPsi
import Theorems.Thm_ModularCurve_dedekindPsi_mul_of_coprime
import Theorems.Thm_ModularCurve_dedekindPsi_prime
import Theorems.Thm_ModularCurve_dedekindPsi_pos
import Theorems.Thm_ModularCurve_exists_algEquiv_atkinLehner_fullC_of_prime_of_not_dvd
import Theorems.Thm_ModularCurve_modularFunctionFieldC_algHom_ext
import Theorems.Thm_ModularCurve_coeff_jqModC_neg_one
import Theorems.Thm_ModularCurve_isSeparable_jqNModC_of_natCast_ne_zero
import Theorems.Thm_ModularCurve_kaehlerRankOne_modularFunctionFieldC_of_isSeparable_jqNModC
import Theorems.Thm_ModularCurve_isQExpansionDiffAlong_qExpansionDiffAlong
import Theorems.Thm_ModularCurve_qExpansionDiffAlong_smul_map
import Definitions.Def_ModularCurve_SSHeckeV2
import Definitions.Def_AlgebraicCurve_DifferentialPushPull
import Definitions.Def_AlgebraicCurve_IsCurveOver
import Theorems.Thm_ModularCurve_SSHeckeV2_heckeMultiplier_spec
import Theorems.Thm_ModularCurve_separableAlong_heckeAlphaC_heckeBetaC
import P2M.Util
namespace P2MW.S_ModularCurve_hasse_smul_traceAlong_smul_pullbackAlong_smul_D_jGeomGen_eq
attribute [-instance] ModularCurve.instSMulAlgEquivRatPic0SubtypeLaurentSeriesMemIntermediateFieldLaurentBaseChange ModularCurve.instDistribMulActionAlgEquivRatPic0SubtypeLaurentSeriesMemIntermediateFieldLaurentBaseChange
attribute [-simp] ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.coe_heckeBetaBarRingHom ModularCurve.coe_heckeBetaBar ModularCurve.coe_heckeAlphaBar ModularCurve.baseAut_arithmeticGalois ModularCurve.JZero.torsionGaloisRep_apply ModularCurve.coe_arithmeticRingAut_apply ModularCurve.toRingAut_arithmeticGalois ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.coe_frobeniusModL ModularCurve.coe_frobeniusDegZeroPullbackModL ModularCurve.coe_frobeniusDegZeroPushforwardModL

set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 8000000

noncomputable section

p2m_open "ModularCurve P2MW.S_ModularCurve_hasse_smul_traceAlong_smul_pullbackAlong_smul_D_jGeomGen_eq.ModularCurve AlgebraicCurve IntermediateField"

namespace ModularCurve
p2m_export "ModularCurve" "charLDegeneracyRoof modularFunctionFieldC_le_charLDegeneracyRoof heckeAlphaC coe_heckeAlphaC heckeBetaC coe_heckeBetaC jqModC jqNModC modularFunctionFieldC jqModC_mem jqNModC_mem qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_C qExpand_one_apply qExpand_congr qExpand_qExpand dedekindPsi thetaL thetaL_apply qExpansionDiffAlong modularFunctionFieldFullC jqModCd_mem_full jqModC_mem_full coeff_jqModC_neg_one qTwist qTwist_coeff qTwist_single qTwist_one_apply qTwist_qExpand jGeomGen theta_coeff charLDegeneracyRoof_eq_modularFunctionFieldFullC_mul modularFunctionFieldC_eq_modularFunctionFieldFullC finrank_adjoin_jqModC_modularFunctionFieldFullC_eq_dedekindPsi dedekindPsi_mul_of_coprime dedekindPsi_prime dedekindPsi_pos exists_algEquiv_atkinLehner_fullC_of_prime_of_not_dvd modularFunctionFieldC_algHom_ext isSeparable_jqNModC_of_natCast_ne_zero kaehlerRankOne_modularFunctionFieldC_of_isSeparable_jqNModC isQExpansionDiffAlong_qExpansionDiffAlong qExpansionDiffAlong_smul_map heckeMultiplier SSHeckeV2.heckeMultiplier_spec separableAlong_heckeAlphaC_heckeBetaC"
namespace CharQHeckeDiff
p2m_open "ModularCurve"

section Laurent

variable {K : Type*} [Field K]

theorem thetaL_coeff (f : LaurentSeries K) (n : ℤ) :
    (thetaL K f).coeff n = (n : K) * f.coeff n := by
  rw [thetaL_apply, theta_coeff, zsmul_eq_mul]

theorem thetaL_qExpand (m : ℕ) [NeZero m] (x : LaurentSeries K) :
    thetaL K (qExpand K m x) = (m : K) • qExpand K m (thetaL K x) := by
  ext n
  rw [thetaL_coeff, HahnSeries.coeff_smul, smul_eq_mul]
  by_cases hn : (m : ℤ) ∣ n
  · obtain ⟨k, rfl⟩ := hn
    rw [qExpand_coeff_mul, qExpand_coeff_mul, thetaL_coeff]
    push_cast
    ring
  · rw [qExpand_coeff_of_not_dvd m _ hn, qExpand_coeff_of_not_dvd m _ hn, mul_zero, mul_zero]

theorem qTwist_qExpand_of_pow_eq_one (m : ℕ) [NeZero m] {u : Kˣ} (hu : u ^ m = 1)
    (x : LaurentSeries K) : qTwist u (qExpand K m x) = qExpand K m x := by
  rw [qTwist_qExpand, zpow_natCast, hu, qTwist_one_apply]

end Laurent

section Degrees

variable (K : Type*) [Field K]

variable (N ℓ : ℕ) [NeZero N] [hℓ : Fact ℓ.Prime]

theorem not_ringChar_dvd (M : ℕ) (hM : (M : K) ≠ 0) : ¬ ringChar K ∣ M := fun h =>
  hM ((ringChar.spec K M).mpr h)

theorem roof_eq_fullC (hN : (N : K) ≠ 0) (hℓK : (ℓ : K) ≠ 0) :
    charLDegeneracyRoof K N ℓ = modularFunctionFieldFullC K (N * ℓ) := by
  haveI : CharP K (ringChar K) := ringChar.charP K
  haveI : NeZero (N * ℓ) := ⟨mul_ne_zero (NeZero.ne N) hℓ.out.ne_zero⟩
  refine charLDegeneracyRoof_eq_modularFunctionFieldFullC_mul K (ringChar K) N ℓ ?_
  apply not_ringChar_dvd K (N * ℓ)
  push_cast
  exact mul_ne_zero hN hℓK

end Degrees

section AtkinLehner

variable (K : Type*) [Field K] (N ℓ : ℕ) [NeZero N] [hℓ : Fact ℓ.Prime]

abbrev jF : modularFunctionFieldC K N := ⟨jqModC K, jqModC_mem K N⟩
abbrev jNF : modularFunctionFieldC K N := ⟨jqNModC K N, jqNModC_mem K N⟩

theorem exists_atkinLehner (hN : (N : K) ≠ 0) (hℓN : ¬ ℓ ∣ N) (hℓK : (ℓ : K) ≠ 0) :
    ∃ w : charLDegeneracyRoof K N ℓ ≃ₐ[K] charLDegeneracyRoof K N ℓ,
      (∀ f, w (heckeAlphaC K N ℓ f) = heckeBetaC K N ℓ f) ∧
      (∀ f, w (heckeBetaC K N ℓ f) = heckeAlphaC K N ℓ f) := by
  haveI : NeZero (N * ℓ) := ⟨mul_ne_zero (NeZero.ne N) hℓ.out.ne_zero⟩
  obtain ⟨σ, hσ⟩ := exists_algEquiv_atkinLehner_fullC_of_prime_of_not_dvd K N ℓ hℓ.out hℓN hN hℓK
  let e : charLDegeneracyRoof K N ℓ ≃ₐ[K] modularFunctionFieldFullC K (N * ℓ) :=
    equivOfEq (roof_eq_fullC K N ℓ hN hℓK)
  let w : charLDegeneracyRoof K N ℓ ≃ₐ[K] charLDegeneracyRoof K N ℓ := e.trans (σ.trans e.symm)
  have hval_e : ∀ x, (e x : LaurentSeries K) = x := fun _ => rfl
  have hval_esymm : ∀ y, (e.symm y : LaurentSeries K) = y := fun _ => rfl
  have h1 := (hσ 1 inferInstance (one_dvd N))
  have hNd := (hσ N inferInstance dvd_rfl)

  have hσj : (σ ⟨jqModC K, jqModC_mem_full K (N * ℓ)⟩ : LaurentSeries K) = qExpand K ℓ (jqModC K) := by
    have hx : (⟨jqModC K, jqModC_mem_full K (N * ℓ)⟩ : modularFunctionFieldFullC K (N * ℓ)) =
        ⟨qExpand K 1 (jqModC K), jqModCd_mem_full K (N * ℓ) (Dvd.dvd.mul_right (one_dvd N) ℓ)⟩ :=
      Subtype.ext (qExpand_one_apply _).symm
    rw [hx, h1.1]
    exact qExpand_congr (one_mul ℓ) _
  have hmemjℓ : qExpand K ℓ (jqModC K) ∈ modularFunctionFieldFullC K (N * ℓ) :=
    jqModCd_mem_full K (N * ℓ) (Dvd.intro_left N rfl)
  have hmemjN : jqNModC K N ∈ modularFunctionFieldFullC K (N * ℓ) :=
    jqModCd_mem_full K (N * ℓ) (Dvd.intro ℓ rfl)
  have hqq : qExpand K ℓ (jqNModC K N) = qExpand K (N * ℓ) (jqModC K) := by
    show qExpand K ℓ (qExpand K N (jqModC K)) = qExpand K (N * ℓ) (jqModC K)
    rw [qExpand_qExpand, qExpand_congr (mul_comm ℓ N)]
  have hmemjNℓ : qExpand K ℓ (jqNModC K N) ∈ modularFunctionFieldFullC K (N * ℓ) := by
    rw [hqq]; exact jqModCd_mem_full K (N * ℓ) dvd_rfl
  have hσjℓ : (σ ⟨qExpand K ℓ (jqModC K), hmemjℓ⟩ : LaurentSeries K) = jqModC K := by
    have hx : (⟨qExpand K ℓ (jqModC K), hmemjℓ⟩ : modularFunctionFieldFullC K (N * ℓ)) =
        ⟨qExpand K (1 * ℓ) (jqModC K), jqModCd_mem_full K (N * ℓ) (Nat.mul_dvd_mul_right (one_dvd N) ℓ)⟩ :=
      Subtype.ext (qExpand_congr (one_mul ℓ).symm _)
    rw [hx, h1.2]
    exact qExpand_one_apply _
  have hσjN : (σ ⟨jqNModC K N, hmemjN⟩ : LaurentSeries K) = qExpand K ℓ (jqNModC K N) := by
    have hx : (⟨jqNModC K N, hmemjN⟩ : modularFunctionFieldFullC K (N * ℓ)) =
        ⟨qExpand K N (jqModC K), jqModCd_mem_full K (N * ℓ) (Dvd.dvd.mul_right (dvd_refl N) ℓ)⟩ :=
      Subtype.ext rfl
    rw [hx, hNd.1, hqq]
  have hσjNℓ : (σ ⟨qExpand K ℓ (jqNModC K N), hmemjNℓ⟩ : LaurentSeries K) = jqNModC K N := by
    have hx : (⟨qExpand K ℓ (jqNModC K N), hmemjNℓ⟩ : modularFunctionFieldFullC K (N * ℓ)) =
        ⟨qExpand K (N * ℓ) (jqModC K), jqModCd_mem_full K (N * ℓ) (Nat.mul_dvd_mul_right (dvd_refl N) ℓ)⟩ :=
      Subtype.ext hqq
    rw [hx, hNd.2]
    rfl
  refine ⟨w, ?_, ?_⟩
  · have key : (w : charLDegeneracyRoof K N ℓ →ₐ[K] charLDegeneracyRoof K N ℓ).comp (heckeAlphaC K N ℓ) =
        heckeBetaC K N ℓ := by
      refine modularFunctionFieldC_algHom_ext K N ?_ ?_
      · refine Subtype.ext ?_
        show ((e.symm (σ (e (heckeAlphaC K N ℓ (jF K N))))) : LaurentSeries K) = qExpand K ℓ (jqModC K)
        rw [hval_esymm, ← hσj]
        rfl
      · refine Subtype.ext ?_
        show ((e.symm (σ (e (heckeAlphaC K N ℓ (jNF K N))))) : LaurentSeries K) = qExpand K ℓ (jqNModC K N)
        rw [hval_esymm, ← hσjN]
        rfl
    intro f
    exact congrArg (fun g : modularFunctionFieldC K N →ₐ[K] charLDegeneracyRoof K N ℓ => g f) key
  · have key : (w : charLDegeneracyRoof K N ℓ →ₐ[K] charLDegeneracyRoof K N ℓ).comp (heckeBetaC K N ℓ) =
        heckeAlphaC K N ℓ := by
      refine modularFunctionFieldC_algHom_ext K N ?_ ?_
      · refine Subtype.ext ?_
        show ((e.symm (σ (e (heckeBetaC K N ℓ (jF K N))))) : LaurentSeries K) = jqModC K
        rw [hval_esymm, ← hσjℓ]
        rfl
      · refine Subtype.ext ?_
        show ((e.symm (σ (e (heckeBetaC K N ℓ (jNF K N))))) : LaurentSeries K) = jqNModC K N
        rw [hval_esymm, ← hσjNℓ]
        rfl
    intro f
    exact congrArg (fun g : modularFunctionFieldC K N →ₐ[K] charLDegeneracyRoof K N ℓ => g f) key

end AtkinLehner

section Trace

variable (K : Type*) [Field K] (N ℓ : ℕ)

def Lβ (_K : Type*) [Field _K] (_N _ℓ : ℕ) : Type _ := LaurentSeries _K

scoped instance instFieldLβ : Field (Lβ K N ℓ) := inferInstanceAs (Field (LaurentSeries K))

def toLβ : LaurentSeries K ≃+* Lβ K N ℓ := RingEquiv.refl _

variable [NeZero N] [hℓ : Fact ℓ.Prime]

scoped instance algFLβ : Algebra (modularFunctionFieldC K N) (Lβ K N ℓ) :=
  ((toLβ K N ℓ).toRingHom.comp ((qExpand K ℓ).comp
    (algebraMap (modularFunctionFieldC K N) (LaurentSeries K)))).toAlgebra

theorem algebraMap_FLβ (f : modularFunctionFieldC K N) :
    algebraMap (modularFunctionFieldC K N) (Lβ K N ℓ) f = toLβ K N ℓ (qExpand K ℓ (f : LaurentSeries K)) :=
  rfl

abbrev Ebar : Type _ := AlgebraicClosure (Lβ K N ℓ)

abbrev ιE : LaurentSeries K →+* Ebar K N ℓ :=
  (algebraMap (Lβ K N ℓ) (Ebar K N ℓ)).comp (toLβ K N ℓ).toRingHom

theorem algebraMap_FE (f : modularFunctionFieldC K N) :
    algebraMap (modularFunctionFieldC K N) (Ebar K N ℓ) f = ιE K N ℓ (qExpand K ℓ (f : LaurentSeries K)) := by
  rw [IsScalarTower.algebraMap_apply (modularFunctionFieldC K N) (Lβ K N ℓ) (Ebar K N ℓ), algebraMap_FLβ]
  rfl

def embInf :
    letI := algebraAlong (heckeAlphaC K N ℓ)
    charLDegeneracyRoof K N ℓ →ₐ[modularFunctionFieldC K N] Ebar K N ℓ :=
  letI := algebraAlong (heckeAlphaC K N ℓ)
  { (ιE K N ℓ).comp ((qExpand K ℓ).comp (algebraMap (charLDegeneracyRoof K N ℓ) (LaurentSeries K))) with
    commutes' := fun f => by
      rw [algebraMap_FE]
      rfl }

def embTwist (w : charLDegeneracyRoof K N ℓ ≃ₐ[K] charLDegeneracyRoof K N ℓ)
    (hwα : ∀ f, w (heckeAlphaC K N ℓ f) = heckeBetaC K N ℓ f) (u : Kˣ) (hu : u ^ ℓ = 1) :
    letI := algebraAlong (heckeAlphaC K N ℓ)
    charLDegeneracyRoof K N ℓ →ₐ[modularFunctionFieldC K N] Ebar K N ℓ :=
  letI := algebraAlong (heckeAlphaC K N ℓ)
  { (ιE K N ℓ).comp ((qTwist u).comp ((algebraMap (charLDegeneracyRoof K N ℓ) (LaurentSeries K)).comp
      (w : charLDegeneracyRoof K N ℓ →+* charLDegeneracyRoof K N ℓ))) with
    commutes' := fun f => by
      rw [algebraMap_FE]
      show ιE K N ℓ (qTwist u ((w (heckeAlphaC K N ℓ f) : charLDegeneracyRoof K N ℓ) : LaurentSeries K)) = _
      rw [hwα, coe_heckeBetaC, qTwist_qExpand_of_pow_eq_one ℓ hu] }

omit [NeZero N] hℓ in
theorem zeta_pow_pow (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) ℓ) (b : ℕ) : (ζ ^ b) ^ ℓ = 1 := by
  have hζu : IsPrimitiveRoot ζ ℓ := (IsPrimitiveRoot.coe_units_iff).mp hζ
  rw [← pow_mul, mul_comm, pow_mul, hζu.pow_eq_one, one_pow]

def emb (w : charLDegeneracyRoof K N ℓ ≃ₐ[K] charLDegeneracyRoof K N ℓ)
    (hwα : ∀ f, w (heckeAlphaC K N ℓ f) = heckeBetaC K N ℓ f) (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) ℓ)
    (i : Fin (ℓ + 1)) :
    letI := algebraAlong (heckeAlphaC K N ℓ)
    charLDegeneracyRoof K N ℓ →ₐ[modularFunctionFieldC K N] Ebar K N ℓ :=
  Fin.cases (embInf K N ℓ) (fun b : Fin ℓ => embTwist K N ℓ w hwα (ζ ^ (b : ℕ)) (zeta_pow_pow K ℓ ζ hζ b)) i

end Trace

section KaehlerGeneric

variable {K F R L : Type*} [Field K] [Field F] [Field R] [Algebra K F] [Algebra K R]
  [Field L] [Algebra K L]

variable [Algebra F R] [IsScalarTower K F R]

theorem thetaL_eq_of_D_eq_smul_map (σ : R →ₐ[K] LaurentSeries L) {x : F} {b h : R}
    (hD : KaehlerDifferential.D K R b =
      h • KaehlerDifferential.map K K F R (KaehlerDifferential.D K F x)) :
    thetaL L (σ b) = σ h * thetaL L (σ (algebraMap F R x)) := by
  have h1 := (isQExpansionDiffAlong_qExpansionDiffAlong σ).1 b
  rw [hD, qExpansionDiffAlong_smul_map, (isQExpansionDiffAlong_qExpansionDiffAlong _).1 x] at h1
  exact h1.symm

end KaehlerGeneric

section Main

variable {K : Type*} [Field K]

theorem thetaL_jqModC_ne_zero (K : Type*) [Field K] : thetaL K (jqModC K) ≠ 0 := by
  intro h
  have h1 := congrArg (fun s : LaurentSeries K => s.coeff (-1)) h
  rw [thetaL_coeff, coeff_jqModC_neg_one, HahnSeries.coeff_zero, mul_one] at h1
  norm_num at h1

variable (K) (N ℓ : ℕ) [NeZero N] [hℓ : Fact ℓ.Prime]

end Main

end ModularCurve.CharQHeckeDiff
p2m_reactivate "P2MW.S_ModularCurve_hasse_smul_traceAlong_smul_pullbackAlong_smul_D_jGeomGen_eq.ModularCurve P2MW.S_ModularCurve_hasse_smul_traceAlong_smul_pullbackAlong_smul_D_jGeomGen_eq.ModularCurve.CharQHeckeDiff"
p2m_reactivate "P2MW.S_ModularCurve_hasse_smul_traceAlong_smul_pullbackAlong_smul_D_jGeomGen_eq.ModularCurve"

namespace KSHecke

p2m_open "ModularCurve P2MW.S_ModularCurve_hasse_smul_traceAlong_smul_pullbackAlong_smul_D_jGeomGen_eq.ModularCurve AlgebraicCurve P2MW.S_ModularCurve_hasse_smul_traceAlong_smul_pullbackAlong_smul_D_jGeomGen_eq.ModularCurve.CharQHeckeDiff"

variable (K : Type) [Field K] (N ℓ : ℕ) [NeZero N] [hℓ : Fact ℓ.Prime]

theorem trace_beta_eq_trace_alpha_w
    (w : charLDegeneracyRoof K N ℓ ≃ₐ[K] charLDegeneracyRoof K N ℓ)
    (hwβ : ∀ f, w (heckeBetaC K N ℓ f) = heckeAlphaC K N ℓ f) (y : charLDegeneracyRoof K N ℓ) :
    (letI := algebraAlong (heckeBetaC K N ℓ); Algebra.trace (modularFunctionFieldC K N) (charLDegeneracyRoof K N ℓ) y)
      = (letI := algebraAlong (heckeAlphaC K N ℓ); Algebra.trace (modularFunctionFieldC K N) (charLDegeneracyRoof K N ℓ) (w y)) := by
  have key := @Algebra.trace_eq_of_algEquiv (modularFunctionFieldC K N) (charLDegeneracyRoof K N ℓ) (charLDegeneracyRoof K N ℓ) _ _ _
    (algebraAlong (heckeBetaC K N ℓ)) (algebraAlong (heckeAlphaC K N ℓ))
    (@AlgEquiv.ofRingEquiv (modularFunctionFieldC K N) (charLDegeneracyRoof K N ℓ) (charLDegeneracyRoof K N ℓ) _ _ _
      (algebraAlong (heckeBetaC K N ℓ)) (algebraAlong (heckeAlphaC K N ℓ)) w.toRingEquiv (fun c => hwβ c)) y
  exact key.symm

end KSHecke
p2m_reactivate "P2MW.S_ModularCurve_hasse_smul_traceAlong_smul_pullbackAlong_smul_D_jGeomGen_eq.ModularCurve P2MW.S_ModularCurve_hasse_smul_traceAlong_smul_pullbackAlong_smul_D_jGeomGen_eq.ModularCurve.CharQHeckeDiff"

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_hasse_smul_traceAlong_smul_pullbackAlong_smul_D_jGeomGen_eq.ModularCurve AlgebraicCurve ModularCurve.CharQHeckeDiff KaehlerDifferential in
theorem solution
    (p : ℕ) [Fact p.Prime] (hp5 : 5 ≤ p) (K : Type) [Field K] [CharP K p] [IsAlgClosed K] [DecidableEq K]
    (N ℓ : ℕ) [NeZero N] [Fact ℓ.Prime] [NeZero ℓ]
    [IsCurveOver K ↥(modularFunctionFieldC K N)] [IsCurveOver K ↥(charLDegeneracyRoof K N ℓ)]
    (hN : (N : K) ≠ 0) (hpN : ¬ p ∣ N) (hℓN : ¬ ℓ ∣ N) (hℓp : ℓ ≠ p)
    (m m' : ℕ) (hm : 1 ≤ m) (hm' : 1 ≤ m') (hmm' : m + m' = (p + 1) / 2)
    (hp_ : ↥(modularFunctionFieldC K N)) (hh : (hp_ : LaurentSeries K) = thetaL K (jqModC K) ^ (-(((p : ℤ) - 1) / 2)))
    (f : ↥(modularFunctionFieldC K N)) :
    letI := AlgebraicCurve.algebraAlong (heckeAlphaC K N ℓ)
    (algebraMap K ↥(modularFunctionFieldC K N) ((ℓ : K) ^ (p - 2 * m)) * hp_) •
        Differential.traceAlong (heckeBetaC K N ℓ)
          ((algebraMap K ↥(charLDegeneracyRoof K N ℓ) ((ℓ : K) ^ (m - 1)) * ModularCurve.heckeMultiplier N K ℓ ^ m) •
            Differential.pullbackAlong (heckeAlphaC K N ℓ)
              (f • KaehlerDifferential.D K ↥(modularFunctionFieldC K N) (jGeomGen K N)))
      = (algebraMap K ↥(modularFunctionFieldC K N) ((ℓ : K) ^ (m' - 1)) *
          Algebra.trace ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ)
            (heckeBetaC K N ℓ (f * hp_) * ModularCurve.heckeMultiplier N K ℓ ^ m')) •
        KaehlerDifferential.D K ↥(modularFunctionFieldC K N) (jGeomGen K N) := by
  letI iA : Algebra ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) := algebraAlong (heckeAlphaC K N ℓ)
  haveI := isScalarTower_along (heckeAlphaC K N ℓ)
  have hℓK : (ℓ : K) ≠ 0 := by
    intro h0
    have : p ∣ ℓ := (CharP.cast_eq_zero_iff K p ℓ).mp h0
    exact hℓp (((Nat.prime_dvd_prime_iff_eq (Fact.out : p.Prime) (Fact.out : ℓ.Prime)).mp this).symm)

  have hD : KaehlerDifferential.D K ↥(charLDegeneracyRoof K N ℓ) (heckeBetaC K N ℓ (jGeomGen K N))
      = ModularCurve.heckeMultiplier N K ℓ • KaehlerDifferential.map K K ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ)
          (KaehlerDifferential.D K ↥(modularFunctionFieldC K N) (jGeomGen K N)) :=
    ModularCurve.SSHeckeV2.heckeMultiplier_spec p hp5 K N hN ℓ hℓN hℓK
  obtain ⟨w, hwα, hwβ⟩ := exists_atkinLehner K N ℓ hN hℓN hℓK

  have hsepβ : SeparableAlong K (heckeBetaC K N ℓ) :=
    (ModularCurve.separableAlong_heckeAlphaC_heckeBetaC K N ℓ (fun hdiv => by
      rcases (Nat.Prime.dvd_mul (Fact.out : p.Prime)).mp hdiv with h1 | h2
      · exact hpN h1
      · exact hℓp (((Nat.prime_dvd_prime_iff_eq (Fact.out : p.Prime) (Fact.out : ℓ.Prime)).mp h2).symm))).2

  have hθ0 : thetaL K (jqModC K) ≠ 0 := thetaL_jqModC_ne_zero K

  have hE1 : ((ModularCurve.heckeMultiplier N K ℓ : ↥(charLDegeneracyRoof K N ℓ)) : LaurentSeries K) * thetaL K (jqModC K)
      = HahnSeries.C (ℓ : K) * qExpand K ℓ (thetaL K (jqModC K)) := by
    have h1 := thetaL_eq_of_D_eq_smul_map (charLDegeneracyRoof K N ℓ).val hD
    have e1 : (charLDegeneracyRoof K N ℓ).val (heckeBetaC K N ℓ (jGeomGen K N)) = qExpand K ℓ (jqModC K) := rfl
    have e2 : (charLDegeneracyRoof K N ℓ).val
        (algebraMap ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) (jGeomGen K N)) = jqModC K := rfl
    rw [e1, e2, thetaL_qExpand, ← HahnSeries.C_mul_eq_smul] at h1
    exact h1.symm
  have hE2 : ((w (ModularCurve.heckeMultiplier N K ℓ) : ↥(charLDegeneracyRoof K N ℓ)) : LaurentSeries K) *
      (HahnSeries.C (ℓ : K) * qExpand K ℓ (thetaL K (jqModC K))) = thetaL K (jqModC K) := by
    have h1 := thetaL_eq_of_D_eq_smul_map ((charLDegeneracyRoof K N ℓ).val.comp w.toAlgHom) hD
    have e1 : ((charLDegeneracyRoof K N ℓ).val.comp w.toAlgHom) (heckeBetaC K N ℓ (jGeomGen K N)) = jqModC K := by
      show ((w (heckeBetaC K N ℓ (jGeomGen K N)) : ↥(charLDegeneracyRoof K N ℓ)) : LaurentSeries K) = _
      rw [hwβ]; rfl
    have e2 : ((charLDegeneracyRoof K N ℓ).val.comp w.toAlgHom)
          (algebraMap ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) (jGeomGen K N)) = qExpand K ℓ (jqModC K) := by
      show ((w (heckeAlphaC K N ℓ (jGeomGen K N)) : ↥(charLDegeneracyRoof K N ℓ)) : LaurentSeries K) = _
      rw [hwα]; rfl
    rw [e1, e2, thetaL_qExpand, ← HahnSeries.C_mul_eq_smul] at h1
    exact h1.symm

  have hwH : w (ModularCurve.heckeMultiplier N K ℓ) * ModularCurve.heckeMultiplier N K ℓ = 1 := by
    apply Subtype.ext
    rw [IntermediateField.coe_mul, IntermediateField.coe_one]
    have h3 : ((w (ModularCurve.heckeMultiplier N K ℓ) : ↥(charLDegeneracyRoof K N ℓ)) : LaurentSeries K) *
        ((ModularCurve.heckeMultiplier N K ℓ : ↥(charLDegeneracyRoof K N ℓ)) : LaurentSeries K) * thetaL K (jqModC K)
          = thetaL K (jqModC K) := by
      rw [mul_assoc, hE1, hE2]
    exact (mul_eq_right₀ hθ0).mp h3
  have hH0 : (ModularCurve.heckeMultiplier N K ℓ : ↥(charLDegeneracyRoof K N ℓ)) ≠ 0 := right_ne_zero_of_mul_eq_one hwH
  have hwHinv : w (ModularCurve.heckeMultiplier N K ℓ) = (ModularCurve.heckeMultiplier N K ℓ)⁻¹ :=
    eq_inv_of_mul_eq_one_left hwH

  have hodd : p % 2 = 1 := Nat.odd_iff.mp ((Fact.out : p.Prime).odd_of_ne_two (by omega))
  have hk : (p - 1) / 2 = m' + (m - 1) := by omega
  have hexp : (p - 2 * m) + (m - 1) = (m' - 1) + (p - 1) / 2 := by omega
  have hkz : (((p - 1) / 2 : ℕ) : ℤ) = ((p : ℤ) - 1) / 2 := by
    rw [Int.natCast_div, Nat.cast_sub (by omega : 1 ≤ p)]; norm_num
  have hh' : (hp_ : LaurentSeries K) = thetaL K (jqModC K) ^ (-(((p - 1) / 2 : ℕ) : ℤ)) := by rw [hh, hkz]

  have hCℓ : (HahnSeries.C (ℓ : K) : LaurentSeries K) ≠ 0 := by
    intro h0; exact hℓK (HahnSeries.C_injective (by rw [h0, map_zero]))
  have hHL : ((ModularCurve.heckeMultiplier N K ℓ : ↥(charLDegeneracyRoof K N ℓ)) : LaurentSeries K) ≠ 0 := by
    intro h0; exact hH0 (Subtype.ext (by rw [h0]; rfl))
  have hqθ : qExpand K ℓ (thetaL K (jqModC K))
      = (HahnSeries.C (ℓ : K))⁻¹ * ((ModularCurve.heckeMultiplier N K ℓ : ↥(charLDegeneracyRoof K N ℓ)) : LaurentSeries K) *
          thetaL K (jqModC K) := by
    rw [mul_assoc, hE1, ← mul_assoc, inv_mul_cancel₀ hCℓ, one_mul]
  have hcoeℓ : (((ℓ : ℕ) : ↥(charLDegeneracyRoof K N ℓ)) : LaurentSeries K) = (ℓ : LaurentSeries K) :=
    map_natCast (charLDegeneracyRoof K N ℓ).val ℓ
  have hβhp : heckeBetaC K N ℓ hp_
      = ((ℓ : ℕ) : ↥(charLDegeneracyRoof K N ℓ)) ^ ((p - 1) / 2) *
          ((ModularCurve.heckeMultiplier N K ℓ)⁻¹) ^ ((p - 1) / 2) * heckeAlphaC K N ℓ hp_ := by
    apply Subtype.ext
    rw [coe_heckeBetaC, IntermediateField.coe_mul, IntermediateField.coe_mul, IntermediateField.coe_pow,
      IntermediateField.coe_pow, IntermediateField.coe_inv, hcoeℓ, coe_heckeAlphaC, hh', map_zpow₀, hqθ,
      ← map_natCast (HahnSeries.C (Γ := ℤ) (R := K)) ℓ]
    simp only [zpow_neg, zpow_natCast, mul_pow, inv_pow, mul_inv, inv_inv]

  obtain ⟨m₀, rfl⟩ : ∃ m₀, m = m₀ + 1 := ⟨m - 1, by omega⟩
  have hm0 : m₀ + 1 - 1 = m₀ := Nat.add_sub_cancel m₀ 1
  rw [hm0]
  have hpullD : Differential.pullbackAlong (heckeAlphaC K N ℓ)
        (KaehlerDifferential.D K ↥(modularFunctionFieldC K N) (jGeomGen K N))
      = KaehlerDifferential.map K K ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ)
          (KaehlerDifferential.D K ↥(modularFunctionFieldC K N) (jGeomGen K N)) := rfl
  have hDβ : KaehlerDifferential.D K ↥(charLDegeneracyRoof K N ℓ) (heckeBetaC K N ℓ (jGeomGen K N))
      = Differential.pullbackAlong (heckeBetaC K N ℓ) (KaehlerDifferential.D K ↥(modularFunctionFieldC K N) (jGeomGen K N)) :=
    (Differential.pullbackAlong_D (heckeBetaC K N ℓ) (jGeomGen K N)).symm
  set X : ↥(charLDegeneracyRoof K N ℓ) := heckeBetaC K N ℓ f * ((ModularCurve.heckeMultiplier N K ℓ)⁻¹) ^ m₀ with hXdef
  set g : ↥(charLDegeneracyRoof K N ℓ) :=
    algebraMap K ↥(charLDegeneracyRoof K N ℓ) ((ℓ : K) ^ m₀) * heckeAlphaC K N ℓ f * ModularCurve.heckeMultiplier N K ℓ ^ m₀ with hgdef
  have hLHS : Differential.traceAlong (heckeBetaC K N ℓ)
        ((algebraMap K ↥(charLDegeneracyRoof K N ℓ) ((ℓ : K) ^ m₀) * ModularCurve.heckeMultiplier N K ℓ ^ (m₀ + 1)) •
          Differential.pullbackAlong (heckeAlphaC K N ℓ)
            (f • KaehlerDifferential.D K ↥(modularFunctionFieldC K N) (jGeomGen K N)))
      = (letI := algebraAlong (heckeBetaC K N ℓ);
          Algebra.trace ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) g) •
        KaehlerDifferential.D K ↥(modularFunctionFieldC K N) (jGeomGen K N) := by
    rw [Differential.pullbackAlong_smul, hpullD, smul_smul]
    have hu : algebraMap K ↥(charLDegeneracyRoof K N ℓ) ((ℓ : K) ^ m₀) * ModularCurve.heckeMultiplier N K ℓ ^ (m₀ + 1) *
        heckeAlphaC K N ℓ f = g * ModularCurve.heckeMultiplier N K ℓ := by
      rw [hgdef]; ring
    rw [hu, mul_smul, ← hD, hDβ, Differential.traceAlong_smul_pullbackAlong _ hsepβ]

  have htr := KSHecke.trace_beta_eq_trace_alpha_w K N ℓ w hwβ g
  have hwg : w g = algebraMap K ↥(charLDegeneracyRoof K N ℓ) ((ℓ : K) ^ m₀) * X := by
    rw [hgdef, hXdef, map_mul, map_mul, hwα, map_pow w (ModularCurve.heckeMultiplier N K ℓ) m₀, hwHinv, AlgEquiv.commutes,
      mul_assoc]

  have hk' : (p - 1) / 2 = m' + m₀ := by omega
  have hinner : heckeBetaC K N ℓ (f * hp_) * ModularCurve.heckeMultiplier N K ℓ ^ m'
      = ((ℓ : ℕ) : ↥(charLDegeneracyRoof K N ℓ)) ^ ((p - 1) / 2) * heckeAlphaC K N ℓ hp_ * X := by
    rw [map_mul, hβhp, hXdef, hk', pow_add ((ModularCurve.heckeMultiplier N K ℓ)⁻¹) m' m₀]
    have hHm' : ((ModularCurve.heckeMultiplier N K ℓ)⁻¹) ^ m' * ModularCurve.heckeMultiplier N K ℓ ^ m' = 1 := by
      rw [inv_pow, inv_mul_cancel₀ (pow_ne_zero _ hH0)]
    linear_combination (heckeBetaC K N ℓ f * ((ℓ : ℕ) : ↥(charLDegeneracyRoof K N ℓ)) ^ (m' + m₀) *
      ((ModularCurve.heckeMultiplier N K ℓ)⁻¹) ^ m₀ * heckeAlphaC K N ℓ hp_) * hHm'

  have htrX : ∀ a : ↥(modularFunctionFieldC K N),
      Algebra.trace ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ)
          (algebraMap ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) a * X)
        = a * Algebra.trace ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) X := by
    intro a
    rw [← Algebra.smul_def, LinearMap.map_smul, smul_eq_mul]
  have hKR : ∀ c : K, algebraMap K ↥(charLDegeneracyRoof K N ℓ) c
      = algebraMap ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) (algebraMap K ↥(modularFunctionFieldC K N) c) :=
    fun c => IsScalarTower.algebraMap_apply K ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) c
  have hαhp : heckeAlphaC K N ℓ hp_ = algebraMap ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) hp_ := rfl
  have hKF : ∀ a : ℕ, algebraMap K ↥(charLDegeneracyRoof K N ℓ) ((ℓ : K) ^ a)
      = algebraMap ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) (((ℓ : ℕ) : ↥(modularFunctionFieldC K N)) ^ a) := by
    intro a; rw [map_pow, map_pow, map_natCast, map_natCast]
  have hNR : ∀ a : ℕ, ((ℓ : ℕ) : ↥(charLDegeneracyRoof K N ℓ)) ^ a
      = algebraMap ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) (((ℓ : ℕ) : ↥(modularFunctionFieldC K N)) ^ a) := by
    intro a; rw [map_pow, map_natCast]
  have hL : Algebra.trace ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ)
        (algebraMap K ↥(charLDegeneracyRoof K N ℓ) ((ℓ : K) ^ m₀) * X)
      = ((ℓ : ℕ) : ↥(modularFunctionFieldC K N)) ^ m₀ *
          Algebra.trace ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) X := by
    rw [hKF, htrX]
  have hR : Algebra.trace ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ)
        (((ℓ : ℕ) : ↥(charLDegeneracyRoof K N ℓ)) ^ ((p - 1) / 2) * heckeAlphaC K N ℓ hp_ * X)
      = ((((ℓ : ℕ) : ↥(modularFunctionFieldC K N)) ^ ((p - 1) / 2)) * hp_) *
          Algebra.trace ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) X := by
    rw [hNR, hαhp, ← map_mul, htrX]
  have hexp' : (p - 2 * (m₀ + 1)) + m₀ = (m' - 1) + (p - 1) / 2 := by omega

  rw [hLHS, htr, hwg, hinner, smul_smul, hL, hR]
  refine congrArg (fun c : ↥(modularFunctionFieldC K N) => c • KaehlerDifferential.D K ↥(modularFunctionFieldC K N) (jGeomGen K N)) ?_
  rw [map_pow, map_pow, map_natCast]
  have hℓpow : (((ℓ : ℕ) : ↥(modularFunctionFieldC K N)) ^ (p - 2 * (m₀ + 1))) * ((ℓ : ℕ) : ↥(modularFunctionFieldC K N)) ^ m₀
        = ((ℓ : ℕ) : ↥(modularFunctionFieldC K N)) ^ (m' - 1) * ((ℓ : ℕ) : ↥(modularFunctionFieldC K N)) ^ ((p - 1) / 2) := by
    rw [← pow_add, ← pow_add, hexp']
  linear_combination (hp_ * Algebra.trace ↥(modularFunctionFieldC K N) ↥(charLDegeneracyRoof K N ℓ) X) * hℓpow
