module
public import Mathlib.RingTheory.Valuation.ValuationSubring
public import Mathlib.RingTheory.LocalRing.ResidueField.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.FieldSimp
public import Definitions.Def_FLTPrelim_GaloisRep
public import Definitions.Def_EllipticCurve_ZeroComponentAt
public import Mathlib.Algebra.Algebra.Rat
public import Mathlib.Algebra.Lie.OfAssociative
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_inZeroComponentAt_of_valuation_sub_eq_one

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

noncomputable section

namespace NodeChord

abbrev curve (W : WeierstrassCurve ℤ) : Affine (AlgebraicClosure ℚ) :=
  (W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)

section coefficients

variable (W : WeierstrassCurve ℤ)

lemma curve_a₁ : (curve W).a₁ = (W.a₁ : AlgebraicClosure ℚ) := by
  show algebraMap ℚ (AlgebraicClosure ℚ) ((Int.castRingHom ℚ) W.a₁) = _
  rw [eq_intCast, map_intCast]

lemma curve_a₂ : (curve W).a₂ = (W.a₂ : AlgebraicClosure ℚ) := by
  show algebraMap ℚ (AlgebraicClosure ℚ) ((Int.castRingHom ℚ) W.a₂) = _
  rw [eq_intCast, map_intCast]

lemma curve_a₃ : (curve W).a₃ = (W.a₃ : AlgebraicClosure ℚ) := by
  show algebraMap ℚ (AlgebraicClosure ℚ) ((Int.castRingHom ℚ) W.a₃) = _
  rw [eq_intCast, map_intCast]

lemma curve_a₄ : (curve W).a₄ = (W.a₄ : AlgebraicClosure ℚ) := by
  show algebraMap ℚ (AlgebraicClosure ℚ) ((Int.castRingHom ℚ) W.a₄) = _
  rw [eq_intCast, map_intCast]

lemma curve_a₆ : (curve W).a₆ = (W.a₆ : AlgebraicClosure ℚ) := by
  show algebraMap ℚ (AlgebraicClosure ℚ) ((Int.castRingHom ℚ) W.a₆) = _
  rw [eq_intCast, map_intCast]

lemma equation_iff_cast (x y : AlgebraicClosure ℚ) :
    (curve W).toAffine.Equation x y ↔
      y ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * x * y + (W.a₃ : AlgebraicClosure ℚ) * y
        = x ^ 3 + (W.a₂ : AlgebraicClosure ℚ) * x ^ 2 + (W.a₄ : AlgebraicClosure ℚ) * x
          + (W.a₆ : AlgebraicClosure ℚ) := by
  rw [equation_iff]
  show y ^ 2 + (curve W).a₁ * x * y + (curve W).a₃ * y
      = x ^ 3 + (curve W).a₂ * x ^ 2 + (curve W).a₄ * x + (curve W).a₆ ↔ _
  rw [curve_a₁, curve_a₂, curve_a₃, curve_a₄, curve_a₆]

end coefficients

variable (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))

local notation "v" => ValuationSubring.valuation A

theorem inZeroComponentAt_of_valuation_sub_eq_one {xs ys : AlgebraicClosure ℚ}
    (hxs : xs ∈ A) (hys : ys ∈ A)
    (hFy : 2 * ys + (W.a₁ : AlgebraicClosure ℚ) * xs + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * ys = 3 * xs ^ 2 + 2 * W.a₂ * xs + W.a₄)
    (hbad : v (ys ^ 2 + W.a₁ * xs * ys + W.a₃ * ys
      - (xs ^ 3 + W.a₂ * xs ^ 2 + W.a₄ * xs + W.a₆)) < 1)
    {x y : AlgebraicClosure ℚ} (h : (curve W).toAffine.Nonsingular x y)
    (hx : x ∈ A) (hy : y ∈ A) (hunit : v (x - xs) = 1) :
    W.InZeroComponentAt A (Point.some x y h) := by
  refine Or.inr ⟨x, y, h, rfl, Or.inr ⟨hx, hy, ?_⟩⟩
  have heqK := (equation_iff_cast W x y).mp h.1
  have hF₀A : ys ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * xs * ys + (W.a₃ : AlgebraicClosure ℚ) * ys
      - (xs ^ 3 + (W.a₂ : AlgebraicClosure ℚ) * xs ^ 2 + (W.a₄ : AlgebraicClosure ℚ) * xs
        + (W.a₆ : AlgebraicClosure ℚ)) ∈ A :=
    (A.valuation_le_one_iff _).mp hbad.le

  have heqA : (⟨y, hy⟩ : A) ^ 2 + (W.a₁ : A) * ⟨x, hx⟩ * ⟨y, hy⟩ + (W.a₃ : A) * ⟨y, hy⟩
      = (⟨x, hx⟩ : A) ^ 3 + (W.a₂ : A) * (⟨x, hx⟩ : A) ^ 2 + (W.a₄ : A) * ⟨x, hx⟩ + (W.a₆ : A) := by
    apply Subtype.ext
    push_cast
    exact heqK
  have hidA : ((⟨x, hx⟩ : A) - ⟨xs, hxs⟩)
        * ((W.a₁ : A) * ⟨y, hy⟩ - (3 * (⟨x, hx⟩ : A) ^ 2 + 2 * (W.a₂ : A) * ⟨x, hx⟩ + (W.a₄ : A)))
      + ((⟨y, hy⟩ : A) - ⟨ys, hys⟩) * (2 * (⟨y, hy⟩ : A) + (W.a₁ : A) * ⟨x, hx⟩ + (W.a₃ : A))
      = -((⟨x, hx⟩ : A) - ⟨xs, hxs⟩) ^ 3 - 2 * (⟨_, hF₀A⟩ : A) := by
    apply Subtype.ext
    have h2 : ((2 : A) : AlgebraicClosure ℚ) = 2 := map_ofNat A.subtype 2
    have h3 : ((3 : A) : AlgebraicClosure ℚ) = 3 := map_ofNat A.subtype 3
    push_cast
    rw [h2, h3]
    linear_combination (2 : AlgebraicClosure ℚ) * heqK - (y - ys) * hFy - (x - xs) * hFx

  have hres0 : IsLocalRing.residue A ⟨_, hF₀A⟩ = 0 := by
    rw [IsLocalRing.residue_eq_zero_iff]
    exact (A.valuation_lt_one_iff _).mpr hbad
  have hresX : IsLocalRing.residue A ((⟨x, hx⟩ : A) - ⟨xs, hxs⟩) ≠ 0 := by
    intro h0
    rw [IsLocalRing.residue_eq_zero_iff] at h0
    have hlt := (A.valuation_lt_one_iff _).mp h0
    have hcoe : (((⟨x, hx⟩ : A) - ⟨xs, hxs⟩ : A) : AlgebraicClosure ℚ) = x - xs := rfl
    rw [hcoe, hunit] at hlt
    exact lt_irrefl _ hlt
  have heqk := congrArg (IsLocalRing.residue A) heqA
  have hidk := congrArg (IsLocalRing.residue A) hidA
  simp only [map_add, map_sub, map_mul, map_pow, map_neg, map_intCast, map_ofNat, hres0,
    mul_zero, sub_zero] at heqk hidk
  rw [nonsingular_iff']
  refine ⟨?_, ?_⟩
  · rw [equation_iff]
    simp only [WeierstrassCurve.map_a₁, WeierstrassCurve.map_a₂, WeierstrassCurve.map_a₃,
      WeierstrassCurve.map_a₄, WeierstrassCurve.map_a₆]
    exact heqk
  · simp only [WeierstrassCurve.map_a₁, WeierstrassCurve.map_a₂, WeierstrassCurve.map_a₃,
      WeierstrassCurve.map_a₄, eq_intCast]
    by_contra hboth
    rw [not_or, not_ne_iff, not_ne_iff] at hboth
    obtain ⟨hFx0, hFy0⟩ := hboth
    rw [hFx0, hFy0, mul_zero, mul_zero, add_zero] at hidk

    have hcube : (IsLocalRing.residue A ⟨x, hx⟩ - IsLocalRing.residue A ⟨xs, hxs⟩) ^ 3 = 0 := by
      linear_combination hidk
    apply hresX
    rw [map_sub]
    exact pow_eq_zero_iff (n := 3) (by norm_num) |>.mp hcube

end NodeChord

theorem solution
    (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))
    {x₀ y₀ : AlgebraicClosure ℚ} (hx₀ : x₀ ∈ A) (hy₀ : y₀ ∈ A)
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hbad : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < 1)
    {x y : AlgebraicClosure ℚ}
    (h : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x y)
    (hx : x ∈ A) (hy : y ∈ A) (hunit : A.valuation (x - x₀) = 1) :
    W.InZeroComponentAt A (.some x y h) :=
  NodeChord.inZeroComponentAt_of_valuation_sub_eq_one W A hx₀ hy₀ hFy hFx hbad h hx hy hunit

end
