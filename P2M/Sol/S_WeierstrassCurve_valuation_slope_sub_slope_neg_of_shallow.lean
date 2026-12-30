module

public import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.RingTheory.Valuation.ValuationSubring
public import Mathlib.Algebra.Algebra.Rat
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.FieldSimp
public import Definitions.Def_FLTPrelim_GaloisRep
public import P2M.Util
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_Ramification

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_valuation_slope_sub_slope_neg_of_shallow

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

noncomputable section

namespace S04V

variable {K : Type*} [Field K] (A : ValuationSubring K)

local notation "v" => A.valuation

lemma le_one {z : K} (hz : z ∈ A) : v z ≤ 1 := (A.valuation_le_one_iff z).mpr hz

lemma mem {z : K} (hz : v z ≤ 1) : z ∈ A := (A.valuation_le_one_iff z).mp hz

lemma intCast_mem' (n : ℤ) : (n : K) ∈ A := intCast_mem A n

lemma intCast_le (n : ℤ) : v (n : K) ≤ 1 := le_one A (intCast_mem' A n)

lemma ofNat_le (n : ℕ) [n.AtLeastTwo] : v (ofNat(n) : K) ≤ 1 := le_one A (ofNat_mem A n)

lemma sub_lt_one {a b : K} (ha : v a < 1) (hb : v b < 1) : v (a - b) < 1 := by
  rw [sub_eq_add_neg]; exact Valuation.map_add_lt _ ha (by rwa [Valuation.map_neg])

lemma add_le_one {a b : K} (ha : v a ≤ 1) (hb : v b ≤ 1) : v (a + b) ≤ 1 :=
  Valuation.map_add_le _ ha hb

lemma mul_lt_one_of_le_of_lt {a b : K} (ha : v a ≤ 1) (hb : v b < 1) : v (a * b) < 1 := by
  rw [Valuation.map_mul]
  calc v a * v b ≤ 1 * v b := mul_le_mul' ha le_rfl
    _ = v b := one_mul _
    _ < 1 := hb

lemma v_mul_le_one {a b : K} (ha : v a ≤ 1) (hb : v b ≤ 1) : v (a * b) ≤ 1 := by
  rw [Valuation.map_mul]; exact mul_le_one' ha hb

lemma add_eq_left {a b : K} (h : v b < v a) : v (a + b) = v a :=
  Valuation.map_add_eq_of_lt_left _ h

lemma sub_eq_left {a b : K} (h : v b < v a) : v (a - b) = v a := by
  rw [sub_eq_add_neg]; exact Valuation.map_add_eq_of_lt_left _ (by rwa [Valuation.map_neg])

lemma unit_add_small {a b : K} (ha : v a = 1) (hb : v b < 1) : v (a + b) = 1 := by
  rw [add_eq_left A (by rwa [ha]), ha]

lemma small_add_unit {a b : K} (ha : v a < 1) (hb : v b = 1) : v (a + b) = 1 := by
  rw [add_comm]; exact unit_add_small A hb ha

lemma eq_one_of_pow_eq_one {s : K} {n : ℕ} (hn : n ≠ 0) (h : v s ^ n = 1) : v s = 1 :=
  (pow_eq_one_iff_of_nonneg zero_le' hn).mp h

end S04V

section Frame

local notation "Qb" => AlgebraicClosure ℚ

variable (W : WeierstrassCurve ℤ)

@[scoped simp] lemma frame_a₁ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.a₁ = (W.a₁ : Qb) := by simp
@[scoped simp] lemma frame_a₂ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.a₂ = (W.a₂ : Qb) := by simp
@[scoped simp] lemma frame_a₃ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.a₃ = (W.a₃ : Qb) := by simp
@[scoped simp] lemma frame_a₄ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.a₄ = (W.a₄ : Qb) := by simp
@[scoped simp] lemma frame_a₆ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.a₆ = (W.a₆ : Qb) := by simp

lemma frame_negY (x y : Qb) :
    ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.negY x y = -y - (W.a₁ : Qb) * x - W.a₃ := by
  simp [negY]

lemma frame_eqn {x y : Qb} (h : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.Nonsingular x y) :
    y ^ 2 + (W.a₁ : Qb) * x * y + W.a₃ * y = x ^ 3 + W.a₂ * x ^ 2 + W.a₄ * x + W.a₆ := by
  have := (equation_iff x y).mp h.left
  exact this

lemma frame_shifted_eqn {x₀ y₀ : Qb}
    (hFy : 2 * y₀ + (W.a₁ : Qb) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : Qb) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    {x y : Qb} (h : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.Nonsingular x y) :
    (y - y₀) ^ 2 + (W.a₁ : Qb) * (x - x₀) * (y - y₀) =
      (x - x₀) ^ 3 + ((W.a₂ : Qb) + 3 * x₀) * (x - x₀) ^ 2
        - (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) := by
  linear_combination frame_eqn W h - (x - x₀) * hFx - (y - y₀) * hFy

variable (A : ValuationSubring Qb)

lemma frame_intCast_le (n : ℤ) : A.valuation (n : Qb) ≤ 1 := S04V.intCast_le A n

theorem S04_n_slope
    {x₀ y₀ : Qb} (hx₀ : x₀ ∈ A) (hy₀ : y₀ ∈ A)
    (hFy : 2 * y₀ + (W.a₁ : Qb) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : Qb) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    {x y : Qb}
    (h : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.Nonsingular x y)
    (hX : A.valuation (x - x₀) < 1)
    (hsh : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < A.valuation (x - x₀) ^ 2) :
    (y - y₀) / (x - x₀) ∈ A ∧ A.valuation (y - y₀) < 1 ∧
      A.valuation (((y - y₀) / (x - x₀)) ^ 2 + (W.a₁ : Qb) * ((y - y₀) / (x - x₀))
        - ((W.a₂ : Qb) + 3 * x₀)) < 1 := by
  have _ := hy₀
  set F₀ := y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)
    with hF₀
  set X := x - x₀ with hXdef
  set Y := y - y₀ with hYdef
  set t := Y / X with ht
  have hX0 : X ≠ 0 := by
    intro h0
    rw [h0, Valuation.map_zero, zero_pow two_ne_zero] at hsh
    exact not_lt_zero hsh
  have hvX0 : 0 < A.valuation X := (Valuation.pos_iff _).mpr hX0
  have heq := frame_shifted_eqn W hFy hFx h
  rw [← hF₀] at heq

  have ht_id : t ^ 2 + (W.a₁ : Qb) * t - ((W.a₂ : Qb) + 3 * x₀) = X - F₀ / X ^ 2 := by
    rw [ht]
    field_simp
    linear_combination heq
  have hsmall : A.valuation (X - F₀ / X ^ 2) < 1 := by
    refine S04V.sub_lt_one A hX ?_
    rw [Valuation.map_div, Valuation.map_pow]
    exact (div_lt_one₀ (pow_pos hvX0 2)).mpr hsh
  have ha₁ : A.valuation (W.a₁ : Qb) ≤ 1 := frame_intCast_le A _
  have ha₂' : A.valuation ((W.a₂ : Qb) + 3 * x₀) ≤ 1 :=
    S04V.add_le_one A (frame_intCast_le A _)
      (S04V.v_mul_le_one A (S04V.ofNat_le A 3) (S04V.le_one A hx₀))

  have htA : A.valuation t ≤ 1 := by
    by_contra hgt
    push Not at hgt
    have ht0 : 0 < A.valuation t := lt_trans zero_lt_one hgt
    have h2 : A.valuation t < A.valuation (t ^ 2) := by
      rw [Valuation.map_pow, pow_two]
      have := mul_lt_mul_of_pos_right hgt ht0
      rwa [one_mul] at this
    have hgt2 : 1 < A.valuation (t ^ 2) := lt_trans hgt h2
    have hs1 : A.valuation (t ^ 2 + (W.a₁ : Qb) * t) = A.valuation (t ^ 2) := by
      apply S04V.add_eq_left A
      calc A.valuation ((W.a₁ : Qb) * t) = A.valuation (W.a₁ : Qb) * A.valuation t :=
            Valuation.map_mul _ _ _
        _ ≤ 1 * A.valuation t := mul_le_mul' ha₁ le_rfl
        _ = A.valuation t := one_mul _
        _ < A.valuation (t ^ 2) := h2
    have hs2 : A.valuation (t ^ 2 + (W.a₁ : Qb) * t - ((W.a₂ : Qb) + 3 * x₀)) =
        A.valuation (t ^ 2) := by
      rw [S04V.sub_eq_left A (by rw [hs1]; exact lt_of_le_of_lt ha₂' hgt2), hs1]
    have hzero : t ^ 2 + (W.a₁ : Qb) * t - ((W.a₂ : Qb) + 3 * x₀) - (X - F₀ / X ^ 2) = 0 := by
      rw [ht_id, sub_self]
    have hs3 : A.valuation (t ^ 2 + (W.a₁ : Qb) * t - ((W.a₂ : Qb) + 3 * x₀) - (X - F₀ / X ^ 2)) =
        A.valuation (t ^ 2) := by
      rw [S04V.sub_eq_left A (by rw [hs2]; exact lt_trans hsmall hgt2), hs2]
    rw [hzero, Valuation.map_zero] at hs3
    rw [← hs3] at hgt2
    exact not_lt_zero hgt2
  refine ⟨S04V.mem A htA, ?_, by rw [ht_id]; exact hsmall⟩

  have hY : Y = t * X := by rw [ht, div_mul_cancel₀ _ hX0]
  rw [hY, Valuation.map_mul]
  calc A.valuation t * A.valuation X ≤ 1 * A.valuation X := mul_le_mul' htA le_rfl
    _ = A.valuation X := one_mul _
    _ < 1 := hX

theorem S04_n_neg
    {x₀ y₀ : Qb} (hx₀ : x₀ ∈ A) (hy₀ : y₀ ∈ A)
    (hFy : 2 * y₀ + (W.a₁ : Qb) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : Qb) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hnode : A.valuation ((W.b₂ : Qb) + 12 * x₀) = 1)
    {x y : Qb}
    (h : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.Nonsingular x y)
    (hX : A.valuation (x - x₀) < 1)
    (hsh : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < A.valuation (x - x₀) ^ 2) :
    A.valuation ((y - y₀) / (x - x₀)
      - (((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.negY x y - y₀) / (x - x₀)) = 1 := by
  obtain ⟨htA, -, hroot⟩ := S04_n_slope W A hx₀ hy₀ hFy hFx h hX hsh
  set t := (y - y₀) / (x - x₀) with ht
  have hX0 : x - x₀ ≠ 0 := by
    intro h0
    rw [h0, Valuation.map_zero, zero_pow two_ne_zero] at hsh
    exact not_lt_zero hsh

  have hdiff : t - (((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.negY x y - y₀) / (x - x₀) =
      2 * t + (W.a₁ : Qb) := by
    rw [frame_negY, ht]
    field_simp
    linear_combination hFy
  rw [hdiff]

  have hsq : (2 * t + (W.a₁ : Qb)) ^ 2 =
      4 * (t ^ 2 + (W.a₁ : Qb) * t - ((W.a₂ : Qb) + 3 * x₀)) + ((W.b₂ : Qb) + 12 * x₀) := by
    simp only [WeierstrassCurve.b₂]; push_cast; ring
  have hunit : A.valuation ((2 * t + (W.a₁ : Qb)) ^ 2) = 1 := by
    rw [hsq]
    exact S04V.small_add_unit A (S04V.mul_lt_one_of_le_of_lt A (S04V.ofNat_le A 4) hroot) hnode
  rw [Valuation.map_pow] at hunit
  exact S04V.eq_one_of_pow_eq_one A two_ne_zero hunit

end Frame

section IdentCore

variable {K : Type*} [Field K]

end IdentCore

section IdentFrame

local notation "Qb" => AlgebraicClosure ℚ

variable (W : WeierstrassCurve ℤ)

end IdentFrame

end

theorem solution
    (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))
    {x₀ y₀ : AlgebraicClosure ℚ} (hx₀ : x₀ ∈ A) (hy₀ : y₀ ∈ A)
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hnode : A.valuation ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀) = 1)
    {x y : AlgebraicClosure ℚ}
    (h : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x y)
    (hX : A.valuation (x - x₀) < 1)
    (hsh : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < A.valuation (x - x₀) ^ 2) :
    A.valuation ((y - y₀) / (x - x₀)
      - (((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.negY x y - y₀) / (x - x₀)) = 1 :=
  S04_n_neg W A hx₀ hy₀ hFy hFx hnode h hX hsh

end S_WeierstrassCurve_valuation_slope_sub_slope_neg_of_shallow
end P2MW
end

-- merged from Theorems/Thm_WeierstrassCurve_valuation_slope_sub_slope_neg_of_shallow.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem WeierstrassCurve.valuation_slope_sub_slope_neg_of_shallow
    (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))
    {x₀ y₀ : AlgebraicClosure ℚ} (hx₀ : x₀ ∈ A) (hy₀ : y₀ ∈ A)
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hnode : A.valuation ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀) = 1)
    {x y : AlgebraicClosure ℚ}
    (h : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x y)
    (hX : A.valuation (x - x₀) < 1)
    (hsh : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < A.valuation (x - x₀) ^ 2) :
    A.valuation ((y - y₀) / (x - x₀)
      - (((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.negY x y - y₀) / (x - x₀)) = 1 := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_valuation_slope_sub_slope_neg_of_shallow.solution

end
