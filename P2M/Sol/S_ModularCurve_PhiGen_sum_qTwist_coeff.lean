module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_PhiGen
public import Definitions.Def_ModularCurve_DegeneracyTower
public import Theorems.Thm_ModularCurve_coeffMap_qExpand
public import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot
public import Theorems.Thm_ModularCurve_minpoly_jqN_eq_toAdjoin
public import Theorems.Thm_ModularCurve_exists_phiIrreducible
public import Theorems.Thm_ModularCurve_aeval_jqN_toAdjoin
public import Mathlib.RingTheory.Trace.Basic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve~coeffEmb_qExpand P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve ModularCurve.PhiGen P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.PhiGen"
open scoped IntermediateField

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin modularFunctionFieldFull coeffEmb coeffEmb_coeff laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime minpoly_jqN_eq_toAdjoin exists_phiIrreducible aeval_jqN_toAdjoin"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

def TS (K : Type*) [Field K] [Algebra ℚ K] (e : ℕ) [NeZero e] (u : Kˣ) : LaurentSeries K :=
  qExpand K e (qTwist u (coeffEmb K jq))

private theorem conj_zero_eq (p : ℕ) [Fact p.Prime] (ζ : Kˣ) : conj p ζ (0 : Fin (p + 1)) = TS K (p * p) 1 := by
  rw [conj_zero, TS, qTwist_one_apply]

private theorem conj_succ_eq (p : ℕ) [Fact p.Prime] (ζ : Kˣ) (b : Fin p) : conj p ζ b.succ = TS K 1 (ζ ^ (b : ℕ)) := by
  rw [conj_succ, TS, qExpand_one_apply]

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin modularFunctionFieldFull coeffEmb coeffEmb_coeff laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime minpoly_jqN_eq_toAdjoin exists_phiIrreducible aeval_jqN_toAdjoin"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

def qTwistEquiv (u : Kˣ) : LaurentSeries K ≃+* LaurentSeries K where
  toFun := qTwist u
  invFun := qTwist u⁻¹
  left_inv := fun f => by
    show qTwist u⁻¹ (qTwist u f) = f
    rw [qTwist_qTwist, inv_mul_cancel, qTwist_one_apply]
  right_inv := fun f => by
    show qTwist u (qTwist u⁻¹ f) = f
    rw [qTwist_qTwist, mul_inv_cancel, qTwist_one_apply]
  map_mul' := map_mul _
  map_add' := map_add _

omit [Algebra ℚ K] in
@[scoped simp] theorem qTwistEquiv_apply (u : Kˣ) (f : LaurentSeries K) : qTwistEquiv u f = qTwist u f := rfl

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin modularFunctionFieldFull coeffEmb coeffEmb_coeff laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime minpoly_jqN_eq_toAdjoin exists_phiIrreducible aeval_jqN_toAdjoin"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin modularFunctionFieldFull coeffEmb coeffEmb_coeff laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime minpoly_jqN_eq_toAdjoin exists_phiIrreducible aeval_jqN_toAdjoin"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

private theorem prod_form_ne_zero (N : ℕ) (ζ : Kˣ) (p : ℕ) [NeZero p] (e : ℕ) [NeZero e]
    (u : Kˣ) :
    (Polynomial.X - Polynomial.C (qExpand K (p * (p * e)) (qTwist (u ^ (p * p)) (coeffEmb K jq)))) *
        ∏ b ∈ Finset.range p,
          (Polynomial.X - Polynomial.C (qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq)))) ≠ 0 :=
  mul_ne_zero (Polynomial.X_sub_C_ne_zero _)
    (Polynomial.monic_prod_of_monic _ _ fun _ _ => Polynomial.monic_X_sub_C _).ne_zero

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin modularFunctionFieldFull coeffEmb coeffEmb_coeff laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime minpoly_jqN_eq_toAdjoin exists_phiIrreducible aeval_jqN_toAdjoin"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin modularFunctionFieldFull coeffEmb coeffEmb_coeff laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime minpoly_jqN_eq_toAdjoin exists_phiIrreducible aeval_jqN_toAdjoin"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

private theorem geom_telescope {K : Type*} [Field K] (x : K) (n : ℕ) :
    (∑ i ∈ Finset.range n, x ^ i) * (x - 1) = x ^ n - 1 := by
  induction n with
  | zero => simp
  | succ m ih => rw [Finset.sum_range_succ, add_mul, ih]; ring

open Classical in
private theorem sum_pow_of_pow_eq_one {K : Type*} [Field K] {x : K} {ℓ : ℕ} (hx : x ^ ℓ = 1) :
    ∑ b ∈ Finset.range ℓ, x ^ b = if x = 1 then (ℓ : K) else 0 := by
  by_cases h1 : x = 1
  · subst h1
    simp
  · rw [if_neg h1]
    have h2 := geom_telescope x ℓ
    rw [hx, sub_self] at h2
    rcases mul_eq_zero.mp h2 with h | h
    · exact h
    · exact absurd (sub_eq_zero.mp h) h1

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin modularFunctionFieldFull coeffEmb coeffEmb_coeff laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime minpoly_jqN_eq_toAdjoin exists_phiIrreducible aeval_jqN_toAdjoin" namespace PhiGen p2m_export "ModularCurve.PhiGen" "conj conj_zero conj_succ phiProd splits_prime_at_slot splits_of_prime" end ModularCurve.PhiGen
p2m_open_scoped "ModularCurve ModularCurve.PhiGen" in
private theorem ModularCurve.PhiGen.sum_qTwist_coeff {K : Type*} [Field K] [Algebra ℚ K] (ℓ : ℕ)
    (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) ℓ) (f : LaurentSeries K) (k : ℤ) :
    (∑ b ∈ Finset.range ℓ, qTwist (ζ ^ b) f).coeff k
      = if (ℓ : ℤ) ∣ k then (ℓ : K) * f.coeff k else 0 := by
  rw [HahnSeries.coeff_sum]
  have hval : ∀ b ∈ Finset.range ℓ, (qTwist (ζ ^ b) f).coeff k
      = ((ζ ^ k : Kˣ) : K) ^ b * f.coeff k := by
    intro b _
    rw [qTwist_coeff]
    congr 1
    rw [← Units.val_pow_eq_pow_val]
    congr 1
    rw [← zpow_natCast ζ b, ← zpow_mul, mul_comm (b : ℤ) k, zpow_mul, zpow_natCast]
  rw [Finset.sum_congr rfl hval, ← Finset.sum_mul]
  have hx1 : ((ζ ^ k : Kˣ) : K) ^ ℓ = 1 := by
    have h1 : (ζ : K) ^ ℓ = 1 := hζ.pow_eq_one
    have h2 : ((ζ ^ k) ^ ℓ : Kˣ) = 1 := by
      rw [← zpow_natCast (ζ ^ k) ℓ, ← zpow_mul, mul_comm k (ℓ : ℤ), zpow_mul, zpow_natCast]
      refine Units.ext ?_
      rw [Units.val_zpow_eq_zpow_val, Units.val_pow_eq_pow_val, h1, Units.val_one, one_zpow]
    calc ((ζ ^ k : Kˣ) : K) ^ ℓ = (((ζ ^ k) ^ ℓ : Kˣ) : K) := by
          rw [Units.val_pow_eq_pow_val]
      _ = 1 := by rw [h2, Units.val_one]
  rw [ModularCurve.W1.sum_pow_of_pow_eq_one hx1]
  have hiff : ((ζ ^ k : Kˣ) : K) = 1 ↔ (ℓ : ℤ) ∣ k := by
    rw [Units.val_zpow_eq_zpow_val]
    exact hζ.zpow_eq_one_iff_dvd k
  by_cases hd : (ℓ : ℤ) ∣ k
  · rw [if_pos hd, if_pos (hiff.mpr hd)]
  · rw [if_neg hd, if_neg (fun h => hd (hiff.mp h)), zero_mul]

p2m_open_scoped "ModularCurve ModularCurve.PhiGen" in
private theorem ModularCurve.PhiGen.coeff_sum_slots {K : Type*} [Field K] [Algebra ℚ K] (ℓ : ℕ)
    [NeZero ℓ] (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) ℓ) (f : LaurentSeries K) (n : ℤ) :
    (qExpand K (ℓ * ℓ) f + ∑ b ∈ Finset.range ℓ, qTwist (ζ ^ b) f).coeff ((ℓ : ℤ) * n)
      = (if (ℓ : ℤ) ∣ n then f.coeff (n / ℓ) else 0) + (ℓ : K) * f.coeff ((ℓ : ℤ) * n) := by
  have hℓ0 : (ℓ : ℤ) ≠ 0 := Int.natCast_ne_zero.mpr (NeZero.ne ℓ)
  rw [HahnSeries.coeff_add, sum_qTwist_coeff ℓ ζ hζ, if_pos (Dvd.intro n rfl)]
  congr 1
  by_cases hd : (ℓ : ℤ) ∣ n
  · obtain ⟨n', rfl⟩ := hd
    rw [if_pos (Dvd.intro n' rfl)]
    have h1 : (ℓ : ℤ) * ((ℓ : ℤ) * n') = ((ℓ * ℓ : ℕ) : ℤ) * n' := by push_cast; ring
    rw [h1, qExpand_coeff_mul, Int.mul_ediv_cancel_left n' hℓ0]
  · rw [if_neg hd]
    refine qExpand_coeff_of_not_dvd (R := K) (N := ℓ * ℓ) f ?_
    intro hcon
    refine hd ?_
    obtain ⟨c, hc⟩ := hcon
    refine ⟨c, ?_⟩
    have h2 : (ℓ : ℤ) * n = (ℓ : ℤ) * ((ℓ : ℤ) * c) := by
      rw [hc]; push_cast; ring
    exact mul_left_cancel₀ hℓ0 h2

p2m_open_scoped "ModularCurve ModularCurve.PhiGen" in
private theorem ModularCurve.PhiGen.coeff_sum_slots_not_dvd {K : Type*} [Field K] [Algebra ℚ K]
    (ℓ : ℕ) [NeZero ℓ] (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) ℓ) (f : LaurentSeries K)
    {k : ℤ} (hk : ¬ (ℓ : ℤ) ∣ k) :
    (qExpand K (ℓ * ℓ) f + ∑ b ∈ Finset.range ℓ, qTwist (ζ ^ b) f).coeff k = 0 := by
  rw [HahnSeries.coeff_add, sum_qTwist_coeff ℓ ζ hζ, if_neg hk]
  rw [qExpand_coeff_of_not_dvd (R := K) (N := ℓ * ℓ) f (fun hcon => hk ?_), add_zero]
  obtain ⟨c, hc⟩ := hcon
  exact ⟨(ℓ : ℤ) * c, by rw [hc]; push_cast; ring⟩

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin modularFunctionFieldFull coeffEmb coeffEmb_coeff laurentBaseChange qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand heckeBetaBar coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime minpoly_jqN_eq_toAdjoin exists_phiIrreducible aeval_jqN_toAdjoin" end ModularCurve
p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.coeff_trace_heckeBeta (L : Type*) [Field L] [Algebra ℚ L] (N ℓ : ℕ)
    [NeZero N] [NeZero ℓ] (ζ : Lˣ) (hζ : IsPrimitiveRoot (ζ : L) ℓ)
    (hle : laurentBaseChange L (modularFunctionFieldFull N)
      ≤ laurentBaseChange L (modularFunctionFieldFull (N * ℓ)))
    (g : laurentBaseChange L (modularFunctionFieldFull N))
    (htr : qExpand L ℓ
        ((Algebra.trace (laurentBaseChange L (modularFunctionFieldFull N))
            (IntermediateField.extendScalars hle)
            ⟨(heckeBetaBar L N ℓ g : LaurentSeries L),
              (IntermediateField.mem_extendScalars hle).mpr (heckeBetaBar L N ℓ g).2⟩
          : LaurentSeries L))
      = qExpand L (ℓ * ℓ) (g : LaurentSeries L)
          + ∑ b ∈ Finset.range ℓ, qTwist (ζ ^ b) (g : LaurentSeries L)) (n : ℤ) :
    ((Algebra.trace (laurentBaseChange L (modularFunctionFieldFull N))
        (IntermediateField.extendScalars hle)
        ⟨(heckeBetaBar L N ℓ g : LaurentSeries L),
          (IntermediateField.mem_extendScalars hle).mpr (heckeBetaBar L N ℓ g).2⟩
      : LaurentSeries L)).coeff n
      = (if (ℓ : ℤ) ∣ n then (g : LaurentSeries L).coeff (n / ℓ) else 0)
          + (ℓ : L) * (g : LaurentSeries L).coeff ((ℓ : ℤ) * n) := by
  have h1 := congrArg (fun s : LaurentSeries L => s.coeff ((ℓ : ℤ) * n)) htr
  beta_reduce at h1
  rw [qExpand_coeff_mul, ModularCurve.PhiGen.coeff_sum_slots ℓ ζ hζ] at h1
  exact h1

p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.trace_jqN_prime {K : Type*} [Field K] [Algebra ℚ K] (ℓ : ℕ)
    [hp : Fact (Nat.Prime ℓ)] (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) ℓ) :
    coeffEmb K (qExpand ℚ ℓ ((Algebra.trace ℚ⟮jq⟯ ℚ⟮jq⟯⟮jqN ℓ⟯
        (IntermediateField.AdjoinSimple.gen ℚ⟮jq⟯ (jqN ℓ)) : LaurentSeries ℚ)))
      = qExpand K (ℓ * ℓ) (coeffEmb K jq)
          + ∑ b ∈ Finset.range ℓ, qTwist (ζ ^ b) (coeffEmb K jq) := by
  haveI : NeZero ℓ := ⟨hp.out.ne_zero⟩
  obtain ⟨data, hirr⟩ := ModularCurve.exists_phiIrreducible ℓ

  have haev : Polynomial.aeval (jqN ℓ) data.toAdjoin = 0 := aeval_jqN_toAdjoin data
  have hα : IsIntegral ℚ⟮jq⟯ (jqN ℓ) :=
    ⟨data.toAdjoin, data.toAdjoin_monic, by rw [← Polynomial.aeval_def]; exact haev⟩
  haveI : FiniteDimensional ℚ⟮jq⟯ ℚ⟮jq⟯⟮jqN ℓ⟯ :=
    IntermediateField.adjoin.finiteDimensional hα

  letI : Algebra ℚ⟮jq⟯ (LaurentSeries K) :=
    ((((coeffEmb K).comp (qExpand ℚ ℓ))).comp
      (algebraMap ℚ⟮jq⟯ (LaurentSeries ℚ))).toAlgebra
  set gen := IntermediateField.AdjoinSimple.gen ℚ⟮jq⟯ (jqN ℓ) with hgen

  have hming : minpoly ℚ⟮jq⟯ gen = data.toAdjoin := by
    rw [hgen, IntermediateField.minpoly_gen, minpoly_jqN_eq_toAdjoin data hirr]

  have hmap : (minpoly ℚ⟮jq⟯ gen).map (algebraMap ℚ⟮jq⟯ (LaurentSeries K))
      = phiProd ℓ (conj ℓ ζ) := by
    rw [hming, ModularPolynomialData.toAdjoin, Polynomial.map_map]
    have hcomp : (algebraMap ℚ⟮jq⟯ (LaurentSeries K)).comp evalAtJGen
        = ((coeffEmb K).comp (qExpand ℚ ℓ)).comp evalAtJ := by
      have h0 : algebraMap ℚ⟮jq⟯ (LaurentSeries K)
          = (((coeffEmb K).comp (qExpand ℚ ℓ))).comp
            (algebraMap ℚ⟮jq⟯ (LaurentSeries ℚ)) := rfl
      rw [h0, RingHom.comp_assoc, algebraMap_comp_evalAtJGen]
    rw [hcomp]
    exact ModularCurve.PhiGen.splits_of_prime ℓ ζ hζ data

  have hprod : phiProd ℓ (conj ℓ ζ)
      = ((Finset.univ.val.map (conj ℓ ζ)).map
          (fun r => Polynomial.X - Polynomial.C r)).prod := by
    rw [phiProd, Finset.prod_eq_multiset_prod, Multiset.map_map]
    rfl
  have hroots : ((minpoly ℚ⟮jq⟯ gen).map
      (algebraMap ℚ⟮jq⟯ (LaurentSeries K))).roots = Finset.univ.val.map (conj ℓ ζ) := by
    rw [hmap, hprod]
    exact Polynomial.roots_multiset_prod_X_sub_C _

  have hdegmap : ((minpoly ℚ⟮jq⟯ gen).map
      (algebraMap ℚ⟮jq⟯ (LaurentSeries K))).natDegree = ℓ + 1 := by
    rw [hmap, hprod]
    have hmon : ∀ f ∈ (Finset.univ.val.map (conj ℓ ζ)).map
        (fun r => Polynomial.X - Polynomial.C r), f.Monic := by
      intro f hf
      obtain ⟨r, -, rfl⟩ := Multiset.mem_map.mp hf
      exact Polynomial.monic_X_sub_C r
    rw [Polynomial.natDegree_multiset_prod_of_monic _ hmon, Multiset.map_map]
    have h1 : ((Finset.univ.val.map (conj ℓ ζ)).map
        (Polynomial.natDegree ∘ fun r => Polynomial.X - Polynomial.C r))
        = (Finset.univ.val.map (conj ℓ ζ)).map (fun _ => 1) :=
      Multiset.map_congr rfl fun r _ => Polynomial.natDegree_X_sub_C r
    rw [h1, Multiset.map_const', Multiset.sum_replicate, Multiset.card_map, smul_eq_mul,
      mul_one]
    simp
  have hsp : ((minpoly ℚ⟮jq⟯ gen).map
      (algebraMap ℚ⟮jq⟯ (LaurentSeries K))).Splits := by
    rw [Polynomial.splits_iff_card_roots, hroots, hdegmap, Multiset.card_map]
    simp

  have hgint : IsIntegral ℚ⟮jq⟯ gen := IsIntegral.of_finite ℚ⟮jq⟯ gen
  have hfin1 : Module.finrank ℚ⟮jq⟯⟮gen⟯ ℚ⟮jq⟯⟮jqN ℓ⟯ = 1 := by
    have htow := Module.finrank_mul_finrank ℚ⟮jq⟯ ℚ⟮jq⟯⟮gen⟯ ℚ⟮jq⟯⟮jqN ℓ⟯
    have ha : Module.finrank ℚ⟮jq⟯ ℚ⟮jq⟯⟮gen⟯ = (minpoly ℚ⟮jq⟯ gen).natDegree :=
      IntermediateField.adjoin.finrank hgint
    have hb : Module.finrank ℚ⟮jq⟯ ℚ⟮jq⟯⟮jqN ℓ⟯ = (minpoly ℚ⟮jq⟯ (jqN ℓ)).natDegree :=
      IntermediateField.adjoin.finrank hα
    have hc : (minpoly ℚ⟮jq⟯ gen).natDegree = (minpoly ℚ⟮jq⟯ (jqN ℓ)).natDegree := by
      rw [hgen, IntermediateField.minpoly_gen]
    have hpos : 0 < Module.finrank ℚ⟮jq⟯ ℚ⟮jq⟯⟮jqN ℓ⟯ := Module.finrank_pos
    rw [ha, hc, ← hb] at htow
    exact Nat.eq_of_mul_eq_mul_left hpos (by rw [htow, Nat.mul_one])

  have htr := trace_eq_sum_roots (F := LaurentSeries K) (x := gen) hsp
  rw [hfin1, one_smul, Polynomial.aroots_def, hroots] at htr

  have hlhs : algebraMap ℚ⟮jq⟯ (LaurentSeries K) (Algebra.trace ℚ⟮jq⟯ ℚ⟮jq⟯⟮jqN ℓ⟯ gen)
      = coeffEmb K (qExpand ℚ ℓ ((Algebra.trace ℚ⟮jq⟯ ℚ⟮jq⟯⟮jqN ℓ⟯ gen : ℚ⟮jq⟯)
        : LaurentSeries ℚ)) := rfl
  have hsum : (Finset.univ.val.map (conj ℓ ζ)).sum
      = qExpand K (ℓ * ℓ) (coeffEmb K jq)
        + ∑ b ∈ Finset.range ℓ, qTwist (ζ ^ b) (coeffEmb K jq) := by
    have h1 : (Finset.univ.val.map (conj ℓ ζ)).sum = ∑ i : Fin (ℓ + 1), conj ℓ ζ i :=
      (Finset.sum_eq_multiset_sum _ _).symm
    rw [h1, Fin.sum_univ_succ]
    congr 1
    · have h2 : conj ℓ ζ 0 = ModularCurve.W1.TS K (ℓ * ℓ) 1 :=
        ModularCurve.W1.conj_zero_eq ℓ ζ
      have h3 : ModularCurve.W1.TS K (ℓ * ℓ) 1
          = qExpand K (ℓ * ℓ) (qTwist 1 (coeffEmb K jq)) := rfl
      rw [h2, h3, qTwist_one_apply]
    · rw [← Fin.sum_univ_eq_sum_range (fun b => qTwist (ζ ^ b) (coeffEmb K jq)) ℓ]
      refine Finset.sum_congr rfl fun b _ => ?_
      have h4 : conj ℓ ζ b.succ = ModularCurve.W1.TS K 1 (ζ ^ (b : ℕ)) :=
        ModularCurve.W1.conj_succ_eq ℓ ζ b
      have h5 : ModularCurve.W1.TS K 1 (ζ ^ (b : ℕ))
          = qExpand K 1 (qTwist (ζ ^ (b : ℕ)) (coeffEmb K jq)) := rfl
      rw [h4, h5, qExpand_one_apply]
  rw [hlhs] at htr
  rw [htr, hsum]

end
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.W1"

p2m_open "ModularCurve~coeffEmb_qExpand" in open _root_.P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve _root_.ModularCurve.PhiGen _root_.P2MW.S_ModularCurve_PhiGen_sum_qTwist_coeff.ModularCurve.PhiGen in

theorem solution {K : Type*} [Field K] [Algebra ℚ K] (ℓ : ℕ) (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) ℓ) (f : LaurentSeries K) (k : ℤ) : (∑ b ∈ Finset.range ℓ, qTwist (ζ ^ b) f).coeff k = if (ℓ : ℤ) ∣ k then (ℓ : K) * f.coeff k else 0 :=
  ModularCurve.PhiGen.sum_qTwist_coeff ℓ ζ hζ f k

