module
public import Mathlib
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_IgusaFunctionFieldX1
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_JWidth
public import Definitions.Def_ModularCurve_QExpansionDiff
public import Definitions.Def_ModularCurve_KroneckerTransport
public import Definitions.Def_ModularCurve_ModularUnit
public import Theorems.Thm_ModularCurve_thetaL_jq_pow_six
public import Theorems.Thm_ModularCurve_transcendental_jqModC
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_pow_twelve_mul_pow_sub_one_eq_of_coe_eq_hasseRootFn_pow
attribute [-instance] ModularCurve.instIsElliptic_tateLaurent ModularCurve.PhiGen.instNeZeroPhiGenCosetA
attribute [-simp] ModularCurve.tateLaurent_a₆ ModularCurve.tatePowerSeries_a₄ ModularCurve.tatePowerSeries_a₆ ModularCurve.tateLaurent_a₄ ModularCurve.tatePowerSeries_a₁ ModularCurve.tatePowerSeries_a₂ ModularCurve.tatePowerSeries_a₃ ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.coe_towerInclBar ModularCurve.coe_towerSubstBar ModularCurve.coe_heckeBetaBarRingHom ModularCurve.coe_heckeBetaBar ModularCurve.coe_heckeAlphaBar ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

open AlgebraicCurve ModularCurve Polynomial

namespace HasseOrdBody

section Ord

variable {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F)

end Ord

section OrdPoly

variable {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F)

end OrdPoly

section ThetaR

open HahnSeries

variable {R : Type*} [CommRing R]

noncomputable def thetaR (f : LaurentSeries R) : LaurentSeries R :=
  single (1 : ℤ) (1 : R) * LaurentSeries.derivative R f

theorem coeff_single_one_mul_derivative_add_one (f : LaurentSeries R) (m : ℤ) :
    (single (1 : ℤ) (1 : R) * LaurentSeries.derivative R f).coeff (m + 1) =
      ((m + 1 : ℤ) : R) * f.coeff (m + 1) := by
  rw [HahnSeries.coeff_single_mul_add, one_mul, LaurentSeries.derivative_apply,
    LaurentSeries.hasseDeriv_coeff, Ring.choose_one_right, zsmul_eq_mul]
  simp only [Nat.cast_one]

theorem coeff_single_one_mul_derivative (f : LaurentSeries R) (n : ℤ) :
    (single (1 : ℤ) (1 : R) * LaurentSeries.derivative R f).coeff n = (n : R) * f.coeff n := by
  have h := coeff_single_one_mul_derivative_add_one f (n - 1)
  simp only [sub_add_cancel] at h
  exact h

theorem coeff_thetaR (f : LaurentSeries R) (n : ℤ) : (thetaR f).coeff n = (n : R) * f.coeff n :=
  coeff_single_one_mul_derivative f n

theorem laurentMap_thetaR {k : Type*} [Field k] (φ : R →+* k) (f : LaurentSeries R) :
    laurentMap φ (thetaR f) = thetaL k (laurentMap φ f) := by
  ext n
  rw [thetaL_apply, coeff_single_one_mul_derivative, laurentMap_coeff, coeff_thetaR, map_mul,
    map_intCast, laurentMap_coeff]

end ThetaR

theorem laurentMap_jqInt_eq_jqModC (k : Type*) [CommRing k] :
    laurentMap (Int.castRingHom k) jqInt = jqModC k := by
  rw [jqInt, map_mul, laurentMap_single, laurentMap_ofPowerSeries, map_one]
  rfl

section QSeries

variable (κ : Type*) [Field κ]

theorem theta_pow_six :
    thetaL κ (jqModC κ) ^ 6 = jqModC κ ^ 4 * (jqModC κ - 1728) ^ 3 *
      intSeriesC κ (PowerSeries.X * dedekindEtaUnit) := by
  have hZ : thetaR jqInt ^ 6 = jqInt ^ 4 * (jqInt - 1728) ^ 3 *
      (HahnSeries.single (1 : ℤ) (1 : ℤ) * HahnSeries.ofPowerSeries ℤ ℤ dedekindEtaUnit) := by
    apply laurentMap_injective (f := Int.castRingHom ℚ) Int.cast_injective
    rw [map_pow, laurentMap_thetaR, map_mul, map_mul, map_mul, map_pow, map_pow, map_sub,
      laurentMap_single, laurentMap_ofPowerSeries, laurentMap_jqInt, map_ofNat, map_one]
    exact thetaL_jq_pow_six
  have h := congrArg (laurentMap (Int.castRingHom κ)) hZ
  rw [map_pow, laurentMap_thetaR, map_mul, map_mul, map_mul, map_pow, map_pow, map_sub,
    laurentMap_single, laurentMap_ofPowerSeries, laurentMap_jqInt_eq_jqModC, map_ofNat, map_one] at h
  rw [h, intSeriesC, map_mul, PowerSeries.map_X, map_mul, HahnSeries.ofPowerSeries_X]

theorem intSeriesC_pow (q : PowerSeries ℤ) (n : ℕ) : intSeriesC κ (q ^ n) = intSeriesC κ q ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, intSeriesC_mul, ih, pow_succ]

theorem intSeriesC_X : intSeriesC κ PowerSeries.X = HahnSeries.single 1 1 := by
  rw [intSeriesC, PowerSeries.map_X, HahnSeries.ofPowerSeries_X]

theorem intSeriesC_ne_zero_of_constantCoeff {q : PowerSeries ℤ} (hq : PowerSeries.constantCoeff q = 1) :
    intSeriesC κ q ≠ 0 := by
  intro h0
  have h1 := HahnSeries.ofPowerSeries_injective (h0.trans (map_zero _).symm)
  have h2 := congrArg (PowerSeries.coeff 0) h1
  rw [PowerSeries.coeff_map, PowerSeries.coeff_zero_eq_constantCoeff_apply, hq, map_one, map_zero] at h2
  exact one_ne_zero h2

theorem aeval_jqModC_ne_zero {Q : κ[X]} (hQ : Q ≠ 0) : aeval (jqModC κ) Q ≠ 0 :=
  fun h => ModularCurve.transcendental_jqModC κ ⟨Q, hQ, h⟩

end QSeries

end HasseOrdBody

namespace HasseIdBody

open HasseOrdBody

theorem elim' {L : Type*} [Field L] {θ j k D S σ : L} {N m e₄ e₆ : ℕ}
    (hN : N = 6 * m + 2 * e₄ + 3 * e₆) (hσ : σ ^ 12 = 1)
    (hS : θ ^ N * S = σ * (j ^ (4 * m + e₄ + 2 * e₆) * k ^ (3 * m + e₄ + e₆)))
    (h6 : θ ^ 6 = j ^ 4 * k ^ 3 * D) (hj : j ≠ 0) (hk : k ≠ 0) :
    j ^ (4 * e₄) * k ^ (6 * e₆) * S ^ 12 * D ^ (2 * N) = 1 := by
  have eq2 : D ^ (2 * N) * (j ^ (8 * N) * k ^ (6 * N)) = θ ^ (12 * N) := by
    rw [show θ ^ (12 * N) = (θ ^ 6) ^ (2 * N) by ring, h6]; ring
  have eq3 : θ ^ (12 * N) * S ^ 12 = j ^ (12 * (4 * m + e₄ + 2 * e₆)) * k ^ (12 * (3 * m + e₄ + e₆)) := by
    calc θ ^ (12 * N) * S ^ 12 = (θ ^ N * S) ^ 12 := by ring
      _ = (σ * (j ^ (4 * m + e₄ + 2 * e₆) * k ^ (3 * m + e₄ + e₆))) ^ 12 := by rw [hS]
      _ = _ := by rw [mul_pow, hσ, one_mul]; ring
  have key : j ^ (4 * e₄) * k ^ (6 * e₆) * S ^ 12 * D ^ (2 * N) * (j ^ (8 * N) * k ^ (6 * N)) =
      1 * (j ^ (8 * N) * k ^ (6 * N)) := by
    calc j ^ (4 * e₄) * k ^ (6 * e₆) * S ^ 12 * D ^ (2 * N) * (j ^ (8 * N) * k ^ (6 * N))
        = j ^ (4 * e₄) * k ^ (6 * e₆) * (D ^ (2 * N) * (j ^ (8 * N) * k ^ (6 * N))) * S ^ 12 := by ring
      _ = j ^ (4 * e₄) * k ^ (6 * e₆) * (θ ^ (12 * N) * S ^ 12) := by rw [eq2]; ring
      _ = j ^ (4 * e₄) * k ^ (6 * e₆) * (j ^ (12 * (4 * m + e₄ + 2 * e₆)) * k ^ (12 * (3 * m + e₄ + e₆))) := by
          rw [eq3]
      _ = 1 * (j ^ (8 * N) * k ^ (6 * N)) := by subst hN; ring
  exact mul_right_cancel₀ (mul_ne_zero (pow_ne_zero _ hj) (pow_ne_zero _ hk)) key

end HasseIdBody

open HasseOrdBody HasseIdBody

theorem solution
    (p : ℕ) [Fact p.Prime] (hp5 : 5 ≤ p) (κ : Type) [Field κ] [CharP κ p] [IsAlgClosed κ] [DecidableEq κ]
    (M : ℕ) [NeZero M] (hM : 4 ≤ M) (hpM : ¬ p ∣ M)
    (w : ModularCurve.IntegralWeightOneForm κ M)
    (m e₄ e₆ : ℕ) (S : Polynomial κ)
    (hS : 12 * m + 4 * e₄ + 6 * e₆ = p - 1 ∧ e₄ ≤ 1 ∧ e₆ ≤ 1 ∧
      S.Monic ∧ S.Separable ∧ S.natDegree = m ∧ S.eval 0 ≠ 0 ∧ S.eval 1728 ≠ 0 ∧
      thetaL κ (jqModC κ) ^ ((p - 1) / 2) * Polynomial.aeval (jqModC κ) S =
        (-1) ^ ((p - 1) / 2) *
          (jqModC κ ^ (4 * m + e₄ + 2 * e₆) * (jqModC κ - 1728) ^ (3 * m + e₄ + e₆)))
    (J : ↥(ModularCurve.x1FunctionFieldC κ M)) (hJ : (J : LaurentSeries κ) = jqModC κ)
    (b : ↥(ModularCurve.x1FunctionFieldC κ M)) (hb : (b : LaurentSeries κ) = w.hasseRootFn ^ (p - 1))
    (T : ↥(ModularCurve.x1FunctionFieldC κ M))
    (hT : (T : LaurentSeries κ) =
      intSeriesC κ (w.series ^ 12) / intSeriesC κ (PowerSeries.X * ModularCurve.dedekindEtaUnit)) :
    b ^ 12 * T ^ (p - 1) =
      J ^ (4 * e₄) * (J - algebraMap κ ↥(ModularCurve.x1FunctionFieldC κ M) 1728) ^ (6 * e₆) * (Polynomial.aeval J S) ^ 12 := by
  have hp : p.Prime := Fact.out
  obtain ⟨hm, -, -, hSmonic, -, -, -, -, hSeq⟩ := hS
  obtain ⟨N, hN⟩ := hp.even_sub_one (by omega)
  have hNdiv : (p - 1) / 2 = N := by omega
  have hpN : p - 1 = 2 * N := by omega
  have hNm : N = 6 * m + 2 * e₄ + 3 * e₆ := by omega
  rw [hNdiv] at hSeq

  have hf : intSeriesC κ w.series ≠ 0 := w.intSeriesC_ne_zero
  have hD : intSeriesC κ (PowerSeries.X * dedekindEtaUnit) ≠ 0 := by
    rw [intSeriesC_mul, intSeriesC_X]
    refine mul_ne_zero ?_ (intSeriesC_ne_zero_of_constantCoeff κ constantCoeff_dedekindEtaUnit)
    intro h; exact one_ne_zero ((HahnSeries.single_eq_zero_iff).mp h)
  have hj : jqModC κ ≠ 0 := by
    have h := aeval_jqModC_ne_zero κ (Q := X) X_ne_zero
    rwa [aeval_X] at h
  have hk : jqModC κ - 1728 ≠ 0 := by
    have h := aeval_jqModC_ne_zero κ (Q := X - C 1728) (X_sub_C_ne_zero 1728)
    rwa [map_sub, aeval_X, aeval_C, map_ofNat] at h
  have hσ : ((-1 : LaurentSeries κ) ^ N) ^ 12 = 1 := by
    rw [← pow_mul, mul_comm, pow_mul]; norm_num

  have hL : jqModC κ ^ (4 * e₄) * (jqModC κ - 1728) ^ (6 * e₆) * (aeval (jqModC κ) S) ^ 12 *
      intSeriesC κ (PowerSeries.X * dedekindEtaUnit) ^ (2 * N) = 1 :=
    elim' hNm hσ hSeq (theta_pow_six κ) hj hk

  have hcoeaeval : ∀ Q : κ[X], ((aeval J Q : ↥(ModularCurve.x1FunctionFieldC κ M)) : LaurentSeries κ) = aeval (jqModC κ) Q := fun Q => by
    rw [← hJ, show ((aeval J Q : ↥(ModularCurve.x1FunctionFieldC κ M)) : LaurentSeries κ) =
      (ModularCurve.x1FunctionFieldC κ M).val (aeval J Q) from rfl, ← aeval_algHom_apply]
    rfl
  have hcoe1728 : ((algebraMap κ ↥(ModularCurve.x1FunctionFieldC κ M) 1728 : ↥(ModularCurve.x1FunctionFieldC κ M)) : LaurentSeries κ) = 1728 := by
    show algebraMap κ (LaurentSeries κ) 1728 = 1728
    rw [map_ofNat]

  apply Subtype.ext
  simp only [MulMemClass.coe_mul, SubmonoidClass.coe_pow, AddSubgroupClass.coe_sub, hcoeaeval, hcoe1728, hb, hT, hJ,
    hpN]

  rw [IntegralWeightOneForm.hasseRootFn, intSeriesC_pow]
  have hLHS : ((intSeriesC κ w.series)⁻¹ ^ (2 * N)) ^ 12 *
      (intSeriesC κ w.series ^ 12 / intSeriesC κ (PowerSeries.X * dedekindEtaUnit)) ^ (2 * N) =
      (intSeriesC κ (PowerSeries.X * dedekindEtaUnit) ^ (2 * N))⁻¹ := by
    rw [← pow_mul, div_pow, ← pow_mul, inv_pow, mul_comm (2 * N) 12, div_eq_mul_inv, ← mul_assoc,
      inv_mul_cancel₀ (pow_ne_zero _ hf), one_mul]
  rw [hLHS, eq_comm, ← mul_eq_one_iff_eq_inv₀ (pow_ne_zero _ hD)]
  exact hL
