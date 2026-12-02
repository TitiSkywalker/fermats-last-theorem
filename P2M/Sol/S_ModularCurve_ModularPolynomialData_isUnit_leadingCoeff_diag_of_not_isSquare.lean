import Definitions.Def_ModularCurve_X0
import Definitions.Def_ModularCurve_LaurentCoeff
import Definitions.Def_ModularCurve_PhiGen
import Theorems.Thm_ModularCurve_coeffMap_qExpand
import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot
import Theorems.Thm_ModularCurve_minpoly_jqN_map_eq_prod_slots
import Theorems.Thm_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi
import Theorems.Thm_ModularCurve_modularFunctionField_eq_full
import Theorems.Thm_ModularCurve_PhiGen_evalAtJ_injective
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.NumberTheory.Cyclotomic.Basic
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
import P2M.Util
namespace P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve~coeffEmb_qExpand P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve ModularCurve.PhiGen"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_pow_self coeff_jq_pow_of_lt coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots finrank_adjoin_jqN_eq_dedekindPsi modularFunctionField_eq_full"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

def TS (K : Type*) [Field K] [Algebra ℚ K] (e : ℕ) [NeZero e] (u : Kˣ) : LaurentSeries K :=
  qExpand K e (qTwist u (coeffEmb K jq))

theorem TS_coeff_mul (e : ℕ) [NeZero e] (u : Kˣ) (n : ℤ) :
    (TS K e u).coeff ((e : ℤ) * n) = ((u ^ n : Kˣ) : K) * algebraMap ℚ K (jq.coeff n) := by
  rw [TS, qExpand_coeff_mul, qTwist_coeff, coeffEmb_coeff]

theorem TS_coeff_of_not_dvd (e : ℕ) [NeZero e] (u : Kˣ) {k : ℤ} (hk : ¬ (e : ℤ) ∣ k) :
    (TS K e u).coeff k = 0 := by
  exact qExpand_coeff_of_not_dvd (R := K) (N := e) _ hk

theorem TS_coeff_neg (e : ℕ) [NeZero e] (u : Kˣ) : (TS K e u).coeff (-(e : ℤ)) = ((u⁻¹ : Kˣ) : K) := by
  have h := TS_coeff_mul (K := K) e u (-1)
  rw [mul_neg_one] at h
  rw [h, coeff_jq_neg_one, map_one, mul_one, zpow_neg_one]

theorem TS_coeff_of_lt (e : ℕ) [NeZero e] (u : Kˣ) {k : ℤ} (hk : k < -(e : ℤ)) : (TS K e u).coeff k = 0 := by
  by_cases hd : (e : ℤ) ∣ k
  · obtain ⟨n, rfl⟩ := hd
    have he : (0 : ℤ) < e := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne e)
    have hn : n < -1 := by
      by_contra hcon
      push Not at hcon
      have : -(e : ℤ) ≤ (e : ℤ) * n := by nlinarith
      exact absurd hk (not_lt.mpr this)
    rw [TS_coeff_mul, coeff_jq_of_lt hn, map_zero, mul_zero]
  · exact TS_coeff_of_not_dvd e u hd

theorem TS_ne_zero (e : ℕ) [NeZero e] (u : Kˣ) : TS K e u ≠ 0 := by
  intro h
  have := TS_coeff_neg (K := K) e u
  rw [h, HahnSeries.coeff_zero] at this
  exact (u⁻¹).ne_zero this.symm

theorem coeffEmb_qExpand (n : ℕ) [NeZero n] (x : LaurentSeries ℚ) :
    coeffEmb K (qExpand ℚ n x) = qExpand K n (coeffEmb K x) :=
  coeffMap_qExpand (algebraMap ℚ K) n x

theorem iota_jq (N : ℕ) [NeZero N] : coeffEmb K (qExpand ℚ N jq) = TS K N 1 := by
  rw [coeffEmb_qExpand, TS, qTwist_one_apply]

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_pow_self coeff_jq_pow_of_lt coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots finrank_adjoin_jqN_eq_dedekindPsi modularFunctionField_eq_full"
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

theorem exists_isPrimitiveRoot_cyclotomicField (N : ℕ) [NeZero N] :
    ∃ z : CyclotomicField N ℚ, IsPrimitiveRoot z N := by
  haveI : NeZero ((N : ℕ) : ℚ) := ⟨Nat.cast_ne_zero.mpr (NeZero.ne N)⟩
  haveI : IsCyclotomicExtension {N} ℚ (CyclotomicField N ℚ) := CyclotomicField.isCyclotomicExtension N ℚ
  exact IsCyclotomicExtension.exists_isPrimitiveRoot ℚ (CyclotomicField N ℚ) (Set.mem_singleton N) (NeZero.ne N)

def cycUnit (N : ℕ) [NeZero N] : (CyclotomicField N ℚ)ˣ :=
  ((exists_isPrimitiveRoot_cyclotomicField N).choose_spec.isUnit (NeZero.ne N)).unit

theorem cycUnit_spec (N : ℕ) [NeZero N] :
    IsPrimitiveRoot ((cycUnit N : (CyclotomicField N ℚ)ˣ) : CyclotomicField N ℚ) N := by
  rw [cycUnit, IsUnit.unit_spec]
  exact (exists_isPrimitiveRoot_cyclotomicField N).choose_spec

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_pow_self coeff_jq_pow_of_lt coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots finrank_adjoin_jqN_eq_dedekindPsi modularFunctionField_eq_full"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_pow_self coeff_jq_pow_of_lt coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots finrank_adjoin_jqN_eq_dedekindPsi modularFunctionField_eq_full"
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
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_pow_self coeff_jq_pow_of_lt coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots finrank_adjoin_jqN_eq_dedekindPsi modularFunctionField_eq_full"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_pow_self coeff_jq_pow_of_lt coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots finrank_adjoin_jqN_eq_dedekindPsi modularFunctionField_eq_full"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

section U2Kit

variable {K : Type*} [Field K] [Algebra ℚ K]

omit [Algebra ℚ K] in

private theorem w1_order_eq {x : LaurentSeries K} {a : ℤ}
    (hne : x.coeff a ≠ 0) (hlow : ∀ k, k < a → x.coeff k = 0) :
    x.order = a ∧ x.leadingCoeff = x.coeff a := by
  have hx0 : x ≠ 0 := fun h0 => hne (by simp [h0])
  have h1 : x.order = a := by
    refine le_antisymm (HahnSeries.order_le_of_coeff_ne_zero hne) (not_lt.mp fun hlt => ?_)
    exact hx0 (HahnSeries.coeff_order_eq_zero.mp (hlow _ hlt))
  exact ⟨h1, by rw [HahnSeries.leadingCoeff_eq, h1]⟩

private theorem w1_order_TS (e : ℕ) [NeZero e] (u : Kˣ) :
    (TS K e u).order = -(e : ℤ) ∧ (TS K e u).leadingCoeff = ((u⁻¹ : Kˣ) : K) := by
  have h := w1_order_eq (x := TS K e u) (a := -(e : ℤ))
    (by rw [TS_coeff_neg]; exact Units.ne_zero _) (fun k hk => TS_coeff_of_lt (K := K) e u hk)
  exact ⟨h.1, by rw [h.2, TS_coeff_neg]⟩

omit [Algebra ℚ K] in

private theorem w1_order_sub_right {x y : LaurentSeries K}
    (h : y.order < x.order) (hy : y ≠ 0) :
    (x - y).order = y.order ∧ (x - y).leadingCoeff = -y.leadingCoeff := by
  have hat : (x - y).coeff y.order = -y.leadingCoeff := by
    rw [HahnSeries.coeff_sub, HahnSeries.coeff_eq_zero_of_lt_order h, zero_sub,
      HahnSeries.leadingCoeff_eq]
  have h' := w1_order_eq (x := x - y) (a := y.order)
    (by rw [hat, neg_ne_zero]; exact fun h0 => hy (HahnSeries.leadingCoeff_eq_zero.mp h0))
    (fun k hk => by
      rw [HahnSeries.coeff_sub, HahnSeries.coeff_eq_zero_of_lt_order (hk.trans h),
        HahnSeries.coeff_eq_zero_of_lt_order hk, sub_zero])
  exact ⟨h'.1, by rw [h'.2, hat]⟩

omit [Algebra ℚ K] in

private theorem w1_order_sub_left {x y : LaurentSeries K}
    (h : x.order < y.order) (hx : x ≠ 0) :
    (x - y).order = x.order ∧ (x - y).leadingCoeff = x.leadingCoeff := by
  have hat : (x - y).coeff x.order = x.leadingCoeff := by
    rw [HahnSeries.coeff_sub, HahnSeries.coeff_eq_zero_of_lt_order h, sub_zero,
      HahnSeries.leadingCoeff_eq]
  have h' := w1_order_eq (x := x - y) (a := x.order)
    (by rw [hat]; exact fun h0 => hx (HahnSeries.leadingCoeff_eq_zero.mp h0))
    (fun k hk => by
      rw [HahnSeries.coeff_sub, HahnSeries.coeff_eq_zero_of_lt_order hk,
        HahnSeries.coeff_eq_zero_of_lt_order (hk.trans h), sub_zero])
  exact ⟨h'.1, by rw [h'.2, hat]⟩

omit [Algebra ℚ K] in

private theorem w1_prod_ne_zero_leadingCoeff {α : Type*} (s : Finset α)
    (F : α → LaurentSeries K) (h : ∀ i ∈ s, F i ≠ 0) :
    (∏ i ∈ s, F i) ≠ 0 ∧ (∏ i ∈ s, F i).leadingCoeff = ∏ i ∈ s, (F i).leadingCoeff := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    obtain ⟨h0, hlc⟩ := ih fun i hi => h i (Finset.mem_insert_of_mem hi)
    have ha0 : F a ≠ 0 := h a (Finset.mem_insert_self a s)
    have hne : (F a).leadingCoeff * (∏ i ∈ s, F i).leadingCoeff ≠ 0 :=
      mul_ne_zero (fun hz => ha0 (HahnSeries.leadingCoeff_eq_zero.mp hz))
        (fun hz => h0 (HahnSeries.leadingCoeff_eq_zero.mp hz))
    rw [Finset.prod_insert ha, Finset.prod_insert ha]
    exact ⟨mul_ne_zero ha0 h0,
      by rw [HahnSeries.leadingCoeff_mul_of_ne_zero hne, hlc]⟩

private theorem w1_slot_factor (N a b : ℕ) [NeZero N] [NeZero a] (hN : ¬ IsSquare N)
    (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) N) :
    (TS K N 1 - TS K (a * a) (ζ ^ (b * a))) ≠ 0 ∧
      (TS K N 1 - TS K (a * a) (ζ ^ (b * a))).leadingCoeff ^ (2 * N) = 1 := by
  have hne : a * a ≠ N := fun h => hN ⟨a, h.symm⟩
  rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
  ·
    obtain ⟨hoN, hlN⟩ := w1_order_TS (K := K) N 1
    obtain ⟨hoa, _⟩ := w1_order_TS (K := K) (a * a) (ζ ^ (b * a))
    have hord : (TS K N 1).order < (TS K (a * a) (ζ ^ (b * a))).order := by
      rw [hoN, hoa]
      push_cast
      omega
    obtain ⟨_, hlc⟩ := w1_order_sub_left hord (TS_ne_zero (K := K) N 1)
    have hlc1 : (TS K N 1 - TS K (a * a) (ζ ^ (b * a))).leadingCoeff = 1 := by
      rw [hlc, hlN, inv_one, Units.val_one]
    refine ⟨fun h0 => one_ne_zero (α := K) ?_, by rw [hlc1, one_pow]⟩
    rw [← hlc1, h0, HahnSeries.leadingCoeff_eq_zero.mpr rfl]
  ·
    obtain ⟨hoN, _⟩ := w1_order_TS (K := K) N 1
    obtain ⟨hoa, hla⟩ := w1_order_TS (K := K) (a * a) (ζ ^ (b * a))
    have hord : (TS K (a * a) (ζ ^ (b * a))).order < (TS K N 1).order := by
      rw [hoN, hoa]
      push_cast
      omega
    obtain ⟨_, hlc⟩ := w1_order_sub_right hord (TS_ne_zero (K := K) (a * a) (ζ ^ (b * a)))
    have hlcv : (TS K N 1 - TS K (a * a) (ζ ^ (b * a))).leadingCoeff =
        -((ζ : K) ^ (b * a))⁻¹ := by
      rw [hlc, hla, Units.val_inv_eq_inv_val, Units.val_pow_eq_pow_val]
    have hvne : -((ζ : K) ^ (b * a))⁻¹ ≠ 0 := by
      rw [neg_ne_zero]
      exact inv_ne_zero (pow_ne_zero _ (Units.ne_zero ζ))
    refine ⟨fun h0 => hvne ?_, ?_⟩
    · rw [← hlcv, h0, HahnSeries.leadingCoeff_eq_zero.mpr rfl]
    · have hzN : (ζ : K) ^ N = 1 := hζ.pow_eq_one
      have hv : (((ζ : K) ^ (b * a)) ^ (2 * N) : K) = 1 := by
        rw [← pow_mul, show b * a * (2 * N) = N * (2 * (b * a)) by ring, pow_mul, hzN, one_pow]
      have heven : Even (2 * N) := ⟨N, by ring⟩
      rw [hlcv, heven.neg_pow, inv_pow, hv, inv_one]

end U2Kit
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"

open scoped IntermediateField

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_pow_self coeff_jq_pow_of_lt coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots finrank_adjoin_jqN_eq_dedekindPsi modularFunctionField_eq_full"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

private theorem w1_evalAtJGen_injective : Function.Injective evalAtJGen := by
  have h : Function.Injective ((algebraMap ℚ⟮jq⟯ (LaurentSeries ℚ)) ∘ evalAtJGen) := by
    rw [← RingHom.coe_comp, algebraMap_comp_evalAtJGen]
    exact evalAtJ_injective
  exact h.of_comp

private theorem w1_aeval_jqN_toAdjoin {N : ℕ} [NeZero N] (data : ModularPolynomialData N) :
    Polynomial.aeval (jqN N) data.toAdjoin = 0 := by
  rw [ModularPolynomialData.toAdjoin, Polynomial.aeval_def, Polynomial.eval₂_map,
    algebraMap_comp_evalAtJGen]
  exact data.eval_eq_zero

private theorem w1_natDegree_toAdjoin {N : ℕ} [NeZero N] (data : ModularPolynomialData N) :
    data.toAdjoin.natDegree = dedekindPsi N := by
  rw [ModularPolynomialData.toAdjoin, data.monic.natDegree_map, data.natDegree_eq]

private theorem w1_toAdjoin_eq_minpoly (N : ℕ) [NeZero N] (data : ModularPolynomialData N) :
    data.toAdjoin = minpoly ℚ⟮jq⟯ (jqN N) := by
  have hint : IsIntegral ℚ⟮jq⟯ (jqN N) := ⟨data.toAdjoin, data.toAdjoin_monic, by
    simpa [Polynomial.aeval_def] using w1_aeval_jqN_toAdjoin data⟩
  have hdeg : (minpoly ℚ⟮jq⟯ (jqN N)).natDegree = dedekindPsi N := by
    rw [← IntermediateField.adjoin.finrank hint]
    exact finrank_adjoin_jqN_eq_dedekindPsi N
  refine Polynomial.eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint) data.toAdjoin_monic
    (minpoly.dvd _ _ (w1_aeval_jqN_toAdjoin data)) ?_
  rw [hdeg, w1_natDegree_toAdjoin]

private theorem w1_diag_lc_pow (N : ℕ) [NeZero N] (hN : ¬ IsSquare N)
    (data : ModularPolynomialData N) :
    (data.Φ.eval₂ (RingHom.id (Polynomial ℤ)) Polynomial.X).leadingCoeff ^ (2 * N) = 1 := by
  classical
  set D : Polynomial ℤ := data.Φ.eval₂ (RingHom.id (Polynomial ℤ)) Polynomial.X with hD
  set K := CyclotomicField N ℚ with hK
  set ζ : Kˣ := cycUnit N with hζdef
  have hζ := cycUnit_spec N
  set f : LaurentSeries ℚ →+* LaurentSeries K := (coeffEmb K).comp (qExpand ℚ N) with hf
  set W : LaurentSeries ℚ := evalAtJ D with hW

  have hcensus := minpoly_jqN_map_eq_prod_slots (K := K) N ζ hζ
    (fun d _ _ => ⟨finrank_adjoin_jqN_eq_dedekindPsi d, modularFunctionField_eq_full d⟩)

  have hhom : ((((coeffEmb K).comp (qExpand ℚ N)).comp
      (algebraMap ℚ⟮jq⟯ (LaurentSeries ℚ))).comp evalAtJGen) = f.comp evalAtJ := by
    rw [RingHom.comp_assoc, algebraMap_comp_evalAtJGen, hf]
  have hmaps : data.Φ.map (f.comp evalAtJ) =
      ∏ a ∈ N.divisors, ∏ b ∈ (Finset.range (N / a)).filter
        (fun b => Nat.gcd (Nat.gcd a b) (N / a) = 1),
        (Polynomial.X - Polynomial.C (if h : a = 0 then 0 else
          letI : NeZero a := ⟨h⟩; qExpand K (a * a) (qTwist (ζ ^ (b * a)) (coeffEmb K jq)))) := by
    rw [← hcensus, ← w1_toAdjoin_eq_minpoly N data, ModularPolynomialData.toAdjoin,
      Polynomial.map_map, hhom]

  have hfjq : f jq = TS K N 1 := iota_jq N
  have hfact : f W = ∏ a ∈ N.divisors, ∏ b ∈ (Finset.range (N / a)).filter
      (fun b => Nat.gcd (Nat.gcd a b) (N / a) = 1),
      (TS K N 1 - (if h : a = 0 then 0 else
        letI : NeZero a := ⟨h⟩; qExpand K (a * a) (qTwist (ζ ^ (b * a)) (coeffEmb K jq)))) := by
    have h1 : f W = (data.Φ.map (f.comp evalAtJ)).eval (f jq) := by
      rw [hW, ← RingHom.comp_apply, hD, Polynomial.hom_eval₂, RingHom.comp_id,
        Polynomial.eval₂_eq_eval_map, RingHom.comp_apply, evalAtJ_X]
    rw [h1, hmaps, Polynomial.eval_prod]
    refine Finset.prod_congr rfl fun a _ => ?_
    rw [Polynomial.eval_prod]
    refine Finset.prod_congr rfl fun b _ => ?_
    rw [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, hfjq]

  have hinner : ∀ a ∈ N.divisors,
      (∏ b ∈ (Finset.range (N / a)).filter (fun b => Nat.gcd (Nat.gcd a b) (N / a) = 1),
        (TS K N 1 - (if h : a = 0 then 0 else
          letI : NeZero a := ⟨h⟩; qExpand K (a * a) (qTwist (ζ ^ (b * a)) (coeffEmb K jq))))) ≠ 0 ∧
      ((∏ b ∈ (Finset.range (N / a)).filter (fun b => Nat.gcd (Nat.gcd a b) (N / a) = 1),
        (TS K N 1 - (if h : a = 0 then 0 else
          letI : NeZero a := ⟨h⟩; qExpand K (a * a) (qTwist (ζ ^ (b * a)) (coeffEmb K jq))))).leadingCoeff)
        ^ (2 * N) = 1 := by
    intro a ha
    have ha0 : a ≠ 0 := (Nat.pos_of_mem_divisors ha).ne'
    haveI : NeZero a := ⟨ha0⟩
    have hdval : ∀ b : ℕ, (if h : a = 0 then (0 : LaurentSeries K) else
        letI : NeZero a := ⟨h⟩; qExpand K (a * a) (qTwist (ζ ^ (b * a)) (coeffEmb K jq))) =
        TS K (a * a) (ζ ^ (b * a)) := fun b => by rw [dif_neg ha0]; rfl
    simp only [hdval]
    obtain ⟨hne, hlc⟩ := w1_prod_ne_zero_leadingCoeff (K := K)
      ((Finset.range (N / a)).filter (fun b => Nat.gcd (Nat.gcd a b) (N / a) = 1))
      (fun b => TS K N 1 - TS K (a * a) (ζ ^ (b * a)))
      (fun b _ => (w1_slot_factor N a b hN ζ hζ).1)
    refine ⟨hne, ?_⟩
    rw [hlc, ← Finset.prod_pow]
    exact Finset.prod_eq_one fun b _ => (w1_slot_factor N a b hN ζ hζ).2

  obtain ⟨houter_ne, houter_lc⟩ := w1_prod_ne_zero_leadingCoeff (K := K) N.divisors _
    (fun a ha => (hinner a ha).1)
  have hfW_ne : f W ≠ 0 := by rw [hfact]; exact houter_ne
  have hfW_pow : (f W).leadingCoeff ^ (2 * N) = 1 := by
    rw [hfact, houter_lc, ← Finset.prod_pow]
    exact Finset.prod_eq_one fun a ha => (hinner a ha).2

  have hW_ne : W ≠ 0 := fun h0 => hfW_ne (by rw [h0, map_zero])
  have hD0 : D ≠ 0 := fun h0 => hW_ne (by rw [hW, h0, map_zero])
  have hEJ : evalAtJ = Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries ℚ)) jq := by
    refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
    simp [evalAtJ, Polynomial.coe_eval₂RingHom]
  have hsum : evalAtJ D = ∑ i ∈ Finset.range (D.natDegree + 1), (D.coeff i) • jq ^ i := by
    rw [hEJ]
    show Polynomial.eval₂ (Int.castRingHom (LaurentSeries ℚ)) jq D = _
    rw [Polynomial.eval₂_eq_sum_range]
    exact Finset.sum_congr rfl fun i _ => (zsmul_eq_mul _ _).symm
  have hWcoeff : ∀ m : ℤ, W.coeff m =
      ∑ i ∈ Finset.range (D.natDegree + 1), (D.coeff i) • (jq ^ i).coeff m := by
    intro m
    rw [hW, hsum, HahnSeries.coeff_sum]
    exact Finset.sum_congr rfl fun i _ => HahnSeries.coeff_smul
  have hlow : ∀ m : ℤ, m < -(D.natDegree : ℤ) → W.coeff m = 0 := by
    intro m hm
    rw [hWcoeff]
    refine Finset.sum_eq_zero fun i hi => ?_
    rw [coeff_jq_pow_of_lt, smul_zero]
    have : i ≤ D.natDegree := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    omega
  have htop : W.coeff (-(D.natDegree : ℤ)) = (D.leadingCoeff : ℚ) := by
    rw [hWcoeff]
    rw [Finset.sum_eq_single D.natDegree]
    · rw [coeff_jq_pow_self, Polynomial.leadingCoeff]
      rw [zsmul_eq_mul, mul_one]
    · intro i hi hne
      have hilt : i < D.natDegree :=
        lt_of_le_of_ne (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)) hne
      rw [coeff_jq_pow_of_lt (by omega), smul_zero]
    · intro h
      exact absurd (Finset.mem_range.mpr D.natDegree.lt_succ_self) h

  have hPcoeff : ∀ m : ℤ, (f W).coeff ((N : ℤ) * m) = algebraMap ℚ K (W.coeff m) := by
    intro m
    rw [hf, RingHom.comp_apply, coeffEmb_coeff, qExpand_coeff_mul]
  have hPnd : ∀ k : ℤ, ¬ (N : ℤ) ∣ k → (f W).coeff k = 0 := by
    intro k hk
    rw [hf, RingHom.comp_apply, coeffEmb_coeff, qExpand_coeff_of_not_dvd N W hk, map_zero]
  have hcoeff_at : (f W).coeff ((N : ℤ) * (-(D.natDegree : ℤ))) =
      algebraMap ℚ K ((D.leadingCoeff : ℚ)) := by
    rw [hPcoeff, htop]
  have hlcD : (f W).leadingCoeff = algebraMap ℚ K ((D.leadingCoeff : ℚ)) := by
    have hne_at : (f W).coeff ((N : ℤ) * (-(D.natDegree : ℤ))) ≠ 0 := by
      rw [hcoeff_at]
      intro h0
      have : (D.leadingCoeff : ℚ) = 0 := (algebraMap ℚ K).injective (by rw [h0, map_zero])
      exact Polynomial.leadingCoeff_ne_zero.mpr hD0 (by exact_mod_cast this)
    have hbelow : ∀ k : ℤ, k < (N : ℤ) * (-(D.natDegree : ℤ)) → (f W).coeff k = 0 := by
      intro k hk
      by_cases hdvd : (N : ℤ) ∣ k
      · obtain ⟨m, rfl⟩ := hdvd
        rw [hPcoeff]
        have hNpos : (0 : ℤ) < N := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne N)
        rw [hlow m (lt_of_mul_lt_mul_left hk hNpos.le), map_zero]
      · exact hPnd _ hdvd
    obtain ⟨_, hlc_eq⟩ := w1_order_eq hne_at hbelow
    rw [hlc_eq, hcoeff_at]

  have hQpow : ((D.leadingCoeff : ℚ)) ^ (2 * N) = 1 := by
    refine (algebraMap ℚ K).injective ?_
    rw [map_pow, map_one, ← hlcD]
    exact hfW_pow
  exact_mod_cast hQpow

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_pow_self coeff_jq_pow_of_lt coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData evalAtJGen algebraMap_comp_evalAtJGen ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap_qExpand PhiGen.splits_prime_at_slot minpoly_jqN_map_eq_prod_slots finrank_adjoin_jqN_eq_dedekindPsi modularFunctionField_eq_full" namespace ModularPolynomialData p2m_export "ModularCurve.ModularPolynomialData" "toAdjoin toAdjoin_monic monic eval_eq_zero natDegree_eq Φ" end ModularCurve.ModularPolynomialData
p2m_open_scoped "ModularCurve ModularCurve.ModularPolynomialData" in

private theorem ModularCurve.ModularPolynomialData.isUnit_leadingCoeff_diag_of_not_isSquare
    (N : ℕ) [NeZero N] (hN : ¬ IsSquare N) (data : ModularCurve.ModularPolynomialData N) :
    IsUnit (data.Φ.eval₂ (RingHom.id (Polynomial ℤ)) Polynomial.X).leadingCoeff := by
  have h := ModularCurve.W1.w1_diag_lc_pow N hN data
  have h1 : (data.Φ.eval₂ (RingHom.id (Polynomial ℤ)) Polynomial.X).leadingCoeff.natAbs
      ^ (2 * N) = 1 := by
    have h' := congrArg Int.natAbs h
    rwa [Int.natAbs_pow] at h'
  have h2 : (data.Φ.eval₂ (RingHom.id (Polynomial ℤ)) Polynomial.X).leadingCoeff.natAbs = 1 := by
    rcases Nat.pow_eq_one.mp h1 with h' | h'
    · exact h'
    · have := NeZero.ne N
      omega
  exact Int.isUnit_iff.mpr ((Int.natAbs_eq_iff.mp h2).imp id (by simp))

end
p2m_reactivate "P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve.W1"

p2m_open "ModularCurve~coeffEmb_qExpand" in open _root_.P2MW.S_ModularCurve_ModularPolynomialData_isUnit_leadingCoeff_diag_of_not_isSquare.ModularCurve in

theorem solution (N : ℕ) [NeZero N] (hN : ¬ IsSquare N) (data : ModularCurve.ModularPolynomialData N) : IsUnit (data.Φ.eval₂ (RingHom.id (Polynomial ℤ)) Polynomial.X).leadingCoeff :=
  ModularCurve.ModularPolynomialData.isUnit_leadingCoeff_diag_of_not_isSquare N hN data

