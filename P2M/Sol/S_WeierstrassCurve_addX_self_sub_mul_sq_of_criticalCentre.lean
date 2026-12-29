module
public import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.RingTheory.Valuation.ValuationSubring
public import Mathlib.Algebra.Algebra.Rat
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.FieldSimp
public import Definitions.Def_FLTPrelim_GaloisRep
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_addX_self_sub_mul_sq_of_criticalCentre

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

noncomputable section

namespace S04V

variable {K : Type*} [Field K] (A : ValuationSubring K)

local notation "v" => A.valuation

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

variable (A : ValuationSubring Qb)

end Frame

section IdentCore

variable {K : Type*} [Field K]

theorem S04_dbl_core (x y x₀ y₀ a₁ a₂ a₆ : K)
    (heqn : y ^ 2 + a₁ * x * y + (-2 * y₀ - a₁ * x₀) * y =
      x ^ 3 + a₂ * x ^ 2 + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) * x + a₆) :
    (3 * x ^ 2 + 2 * a₂ * x + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) - a₁ * y) ^ 2
      + a₁ * (3 * x ^ 2 + 2 * a₂ * x + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) - a₁ * y)
          * (2 * y + a₁ * x + (-2 * y₀ - a₁ * x₀))
      - (a₂ + 2 * x + x₀) * (2 * y + a₁ * x + (-2 * y₀ - a₁ * x₀)) ^ 2
    = (x - x₀) ^ 4
      + 8 * (y₀ ^ 2 + a₁ * x₀ * y₀ + (-2 * y₀ - a₁ * x₀) * y₀
          - (x₀ ^ 3 + a₂ * x₀ ^ 2 + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) * x₀ + a₆)) * (x - x₀)
      + (a₁ ^ 2 + 4 * a₂ + 12 * x₀)
        * (y₀ ^ 2 + a₁ * x₀ * y₀ + (-2 * y₀ - a₁ * x₀) * y₀
          - (x₀ ^ 3 + a₂ * x₀ ^ 2 + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) * x₀ + a₆)) := by
  linear_combination (-(a₁ ^ 2 + 4 * a₂ + 12 * x₀) - 8 * (x - x₀)) * heqn

end IdentCore

section IdentFrame

local notation "Qb" => AlgebraicClosure ℚ

variable (W : WeierstrassCurve ℤ)

theorem S04_dbl_ident {x₀ y₀ : Qb}
    (hFy : 2 * y₀ + (W.a₁ : Qb) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : Qb) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    {x y : Qb} (h : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.Nonsingular x y)
    (hΨ : 2 * y + (W.a₁ : Qb) * x + W.a₃ ≠ 0) :
    (((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.addX x x
        (((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.slope x x y y) - x₀)
      * (2 * y + (W.a₁ : Qb) * x + W.a₃) ^ 2 =
    (x - x₀) ^ 4
      + 8 * (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
          * (x - x₀)
      + ((W.b₂ : Qb) + 12 * x₀)
          * (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) := by
  have ha₃ : (W.a₃ : Qb) = -2 * y₀ - (W.a₁ : Qb) * x₀ := by linear_combination hFy
  have ha₄ : (W.a₄ : Qb) = (W.a₁ : Qb) * y₀ - 3 * x₀ ^ 2 - 2 * (W.a₂ : Qb) * x₀ := by
    linear_combination -hFx
  have heqn := frame_eqn W h
  have hy : y ≠ ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.negY x y := by
    rw [frame_negY]; intro hyy; apply hΨ; linear_combination hyy
  have hden : y - ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.negY x y =
      2 * y + (W.a₁ : Qb) * x + W.a₃ := by
    rw [frame_negY]; ring
  rw [slope_of_Y_ne rfl hy, hden]
  simp only [addX, frame_a₁, frame_a₂, frame_a₄, WeierstrassCurve.b₂]
  push_cast
  rw [ha₃] at hΨ
  rw [ha₃, ha₄] at heqn ⊢
  set N := 3 * x ^ 2 + 2 * (W.a₂ : Qb) * x + ((W.a₁ : Qb) * y₀ - 3 * x₀ ^ 2 - 2 * (W.a₂ : Qb) * x₀)
    - (W.a₁ : Qb) * y with hN
  set D := 2 * y + (W.a₁ : Qb) * x + (-2 * y₀ - (W.a₁ : Qb) * x₀) with hD
  have hND : N / D * D = N := div_mul_cancel₀ N hΨ
  have key : ((N / D) ^ 2 + (W.a₁ : Qb) * (N / D) - (W.a₂ : Qb) - x - x - x₀) * D ^ 2
      = N ^ 2 + (W.a₁ : Qb) * N * D - ((W.a₂ : Qb) + 2 * x + x₀) * D ^ 2 := by
    have e : ((N / D) ^ 2 + (W.a₁ : Qb) * (N / D) - (W.a₂ : Qb) - x - x - x₀) * D ^ 2
        = (N / D * D) ^ 2 + (W.a₁ : Qb) * (N / D * D) * D - ((W.a₂ : Qb) + 2 * x + x₀) * D ^ 2 := by
      ring
    rw [e, hND]
  rw [key, hN, hD]
  linear_combination S04_dbl_core x y x₀ y₀ (W.a₁ : Qb) (W.a₂ : Qb) (W.a₆ : Qb) heqn

end IdentFrame

end

theorem solution
    (W : WeierstrassCurve ℤ) {x₀ y₀ : AlgebraicClosure ℚ}
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    {x y : AlgebraicClosure ℚ}
    (h : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x y)
    (hΨ : 2 * y + (W.a₁ : AlgebraicClosure ℚ) * x + W.a₃ ≠ 0) :
    (((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.addX x x
        (((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.slope x x y y) - x₀)
      * (2 * y + (W.a₁ : AlgebraicClosure ℚ) * x + W.a₃) ^ 2 =
    (x - x₀) ^ 4
      + 8 * (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
          * (x - x₀)
      + ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀)
          * (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) :=
  S04_dbl_ident W hFy hFx h hΨ
