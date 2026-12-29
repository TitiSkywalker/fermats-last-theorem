module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_PhiGen
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Tactic.Linarith
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_PhiGen_intCoeffs_jq_pow

set_option autoImplicit false

noncomputable section

open Polynomial

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd algebraMap_apply_eq_single jNum jNumQ jq ofPowerSeries_coeff_of_neg jq_pow coeff_jq_pow_self coeff_jq_pow_of_lt qTwist qTwist_coeff"
p2m_open "ModularCurve"
namespace PhiGen
p2m_export "ModularCurve.PhiGen" "conj phiProd TPoleOrderLE JSimplePole IntCoeffs"
p2m_open "ModularCurve.PhiGen"

namespace TPoleOrderLE

private theorem _root_.ModularCurve.PhiGen.TPoleOrderLE.mono {K : Type*} [Field K] {f : LaurentSeries K} {m n : ℕ}
    (hf : TPoleOrderLE f m) (hmn : m ≤ n) : TPoleOrderLE f n :=
  fun k hk => hf k (by omega)

end TPoleOrderLE
p2m_export "ModularCurve.PhiGen" "TPoleOrderLE.mono"
@[scoped simp]
theorem tPoleOrderLE_zero {K : Type*} [Field K] (n : ℕ) :
    TPoleOrderLE (0 : LaurentSeries K) n :=
  fun _ _ => rfl

namespace TPoleOrderLE
private theorem _root_.ModularCurve.PhiGen.TPoleOrderLE.neg {K : Type*} [Field K] {f : LaurentSeries K} {n : ℕ}
    (hf : TPoleOrderLE f n) : TPoleOrderLE (-f) n := by
  intro m hm
  rw [HahnSeries.coeff_neg, hf m hm, neg_zero]

end TPoleOrderLE
p2m_export "ModularCurve.PhiGen" "TPoleOrderLE.neg"
namespace TPoleOrderLE

private theorem _root_.ModularCurve.PhiGen.TPoleOrderLE.mul {K : Type*} [Field K] {f g : LaurentSeries K} {m n : ℕ}
    (hf : TPoleOrderLE f m) (hg : TPoleOrderLE g n) : TPoleOrderLE (f * g) (m + n) := by
  intro k hk
  rw [HahnSeries.coeff_mul]
  refine Finset.sum_eq_zero fun ij hij => ?_
  obtain ⟨-, -, hsum⟩ := Finset.mem_antidiagonal.mp hij
  by_cases hi : ij.1 < -(m : ℤ)
  · rw [hf ij.1 hi, zero_mul]
  · refine mul_eq_zero_of_right _ (hg ij.2 ?_)
    push_cast at hk
    omega

end TPoleOrderLE
p2m_export "ModularCurve.PhiGen" "TPoleOrderLE.mul"
namespace TPoleOrderLE

private theorem _root_.ModularCurve.PhiGen.TPoleOrderLE.qTwist {K : Type*} [Field K] {f : LaurentSeries K} {n : ℕ}
    (hf : TPoleOrderLE f n) (u : Kˣ) : TPoleOrderLE (ModularCurve.qTwist u f) n := by
  intro m hm
  rw [qTwist_coeff, hf m hm, mul_zero]

end TPoleOrderLE
p2m_export "ModularCurve.PhiGen" "TPoleOrderLE.qTwist"
namespace TPoleOrderLE

private theorem _root_.ModularCurve.PhiGen.TPoleOrderLE.qExpand {K : Type*} [Field K] {f : LaurentSeries K} {n : ℕ}
    (hf : TPoleOrderLE f n) (N : ℕ) [NeZero N] :
    TPoleOrderLE (ModularCurve.qExpand K N f) (N * n) := by
  intro m hm
  by_cases hdvd : (N : ℤ) ∣ m
  · obtain ⟨c, rfl⟩ := hdvd
    rw [qExpand_coeff_mul]
    refine hf c ?_
    have hN : 0 < (N : ℤ) := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne N)
    push_cast at hm
    nlinarith
  · exact qExpand_coeff_of_not_dvd N f hdvd

end TPoleOrderLE
p2m_export "ModularCurve.PhiGen" "TPoleOrderLE.qExpand"

private theorem tPoleOrderLE_of_jSimplePole {K : Type*} [Field K] (J : LaurentSeries K)
    (hJ : JSimplePole J) : TPoleOrderLE J 1 := by
  intro m hm
  exact hJ m (by push_cast at hm; omega)

private def conjPoleBound (ℓ : ℕ) : Fin (ℓ + 1) → ℕ :=
  fun i => if i = 0 then ℓ * ℓ else 1

@[scoped simp]
private theorem conjPoleBound_zero (ℓ : ℕ) : conjPoleBound ℓ 0 = ℓ * ℓ := if_pos rfl

@[scoped simp]
private theorem conjPoleBound_succ (ℓ : ℕ) (b : Fin ℓ) : conjPoleBound ℓ b.succ = 1 :=
  if_neg (Fin.succ_ne_zero b)

private theorem sum_conjPoleBound (ℓ : ℕ) :
    ∑ i : Fin (ℓ + 1), conjPoleBound ℓ i = ℓ * ℓ + ℓ := by
  rw [Fin.sum_univ_succ, conjPoleBound_zero]
  congr 1
  simp only [conjPoleBound_succ]
  simp

private theorem tPoleOrderLE_conj_zero {K : Type*} [Field K] {ℓ : ℕ} [hℓ : Fact (Nat.Prime ℓ)]
    {J : LaurentSeries K} {conj : Fin (ℓ + 1) → LaurentSeries K}
    (hconj0 : conj 0 = qExpand K (ℓ * ℓ) J) (hJ : JSimplePole J) :
    TPoleOrderLE (conj 0) (ℓ * ℓ) := by
  rw [hconj0]
  have h := (tPoleOrderLE_of_jSimplePole J hJ).qExpand (ℓ * ℓ)
  simpa using h

private theorem tPoleOrderLE_conj_succ {K : Type*} [Field K] {ℓ : ℕ} {ζ : Kˣ}
    {J : LaurentSeries K} {conj : Fin (ℓ + 1) → LaurentSeries K}
    (hconjS : ∀ b : Fin ℓ, conj b.succ = ModularCurve.qTwist (ζ ^ (b : ℕ)) J)
    (hJ : JSimplePole J) (b : Fin ℓ) : TPoleOrderLE (conj b.succ) 1 := by
  rw [hconjS b]
  exact (tPoleOrderLE_of_jSimplePole J hJ).qTwist _

private theorem tPoleOrderLE_conj {K : Type*} [Field K] {ℓ : ℕ} [hℓ : Fact (Nat.Prime ℓ)]
    {ζ : Kˣ} {J : LaurentSeries K} {conj : Fin (ℓ + 1) → LaurentSeries K}
    (hconj0 : conj 0 = qExpand K (ℓ * ℓ) J)
    (hconjS : ∀ b : Fin ℓ, conj b.succ = ModularCurve.qTwist (ζ ^ (b : ℕ)) J)
    (hJ : JSimplePole J) (i : Fin (ℓ + 1)) :
    TPoleOrderLE (conj i) (conjPoleBound ℓ i) := by
  rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨b, rfl⟩
  · rw [conjPoleBound_zero]
    exact tPoleOrderLE_conj_zero hconj0 hJ
  · rw [conjPoleBound_succ]
    exact tPoleOrderLE_conj_succ hconjS hJ b

private theorem phiProd_def {K : Type*} [Field K] (ℓ : ℕ)
    (conj : Fin (ℓ + 1) → LaurentSeries K) :
    phiProd ℓ conj = ∏ i : Fin (ℓ + 1), (Polynomial.X - Polynomial.C (conj i)) := rfl

namespace IntCoeffs
private theorem _root_.ModularCurve.PhiGen.IntCoeffs.sub {f g : LaurentSeries ℚ} (hf : IntCoeffs f) (hg : IntCoeffs g) :
    IntCoeffs (f - g) := by
  intro m
  obtain ⟨a, ha⟩ := hf m
  obtain ⟨b, hb⟩ := hg m
  exact ⟨a - b, by rw [HahnSeries.coeff_sub, ha, hb]; push_cast; ring⟩

end IntCoeffs
p2m_export "ModularCurve.PhiGen" "IntCoeffs.sub"

private theorem intCoeffs_jq_pow (n : ℕ) : IntCoeffs (jq ^ n) := by
  intro m
  rw [jq_pow, HahnSeries.coeff_single_mul, one_mul]
  by_cases hneg : (m - -(n : ℤ)) < 0
  · exact ⟨0, by rw [ofPowerSeries_coeff_of_neg _ hneg, Int.cast_zero]⟩
  · refine ⟨(PowerSeries.coeff (m - -(n : ℤ)).toNat (jNum ^ n) : ℤ), ?_⟩
    have hcast : (m - -(n : ℤ)) = (((m - -(n : ℤ)).toNat : ℕ) : ℤ) :=
      (Int.toNat_of_nonneg (not_lt.mp hneg)).symm
    rw [hcast, HahnSeries.ofPowerSeries_apply_coeff]
    show PowerSeries.coeff _ (jNumQ ^ n) = _
    rw [jNumQ, ← map_pow, PowerSeries.coeff_map]
    rfl

private theorem coeff_aeval_jq_neg (P : Polynomial ℚ) {m : ℕ} (hm : P.natDegree ≤ m) :
    (Polynomial.aeval jq P).coeff (-(m : ℤ)) = P.coeff m := by
  rw [Polynomial.aeval_def, Polynomial.eval₂_eq_sum_range, HahnSeries.coeff_sum,
    Finset.sum_eq_single m]
  · rw [algebraMap_apply_eq_single, HahnSeries.coeff_single_zero_mul, coeff_jq_pow_self,
      mul_one]
  · intro i hi hin
    have hilt : i < m :=
      lt_of_le_of_ne (le_trans (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)) hm) hin
    rw [algebraMap_apply_eq_single, HahnSeries.coeff_single_zero_mul,
      coeff_jq_pow_of_lt (by omega), mul_zero]
  · intro hm'
    rw [algebraMap_apply_eq_single, HahnSeries.coeff_single_zero_mul,
      Polynomial.coeff_eq_zero_of_natDegree_lt
        (by simp only [Finset.mem_range] at hm'; omega),
      zero_mul]

end PhiGen
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_intCoeffs_jq_pow.ModularCurve.PhiGen"
end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_intCoeffs_jq_pow.ModularCurve.PhiGen P2MW.S_ModularCurve_PhiGen_intCoeffs_jq_pow.ModularCurve"

end
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_intCoeffs_jq_pow.ModularCurve.PhiGen P2MW.S_ModularCurve_PhiGen_intCoeffs_jq_pow.ModularCurve"

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_PhiGen_intCoeffs_jq_pow.ModularCurve _root_.ModularCurve.PhiGen _root_.P2MW.S_ModularCurve_PhiGen_intCoeffs_jq_pow.ModularCurve.PhiGen in

theorem solution (n : ℕ) : IntCoeffs (jq ^ n) :=
  ModularCurve.PhiGen.intCoeffs_jq_pow n

