module
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Algebra.InfiniteSum.NatInt
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_UnramifiedWhittaker_summable_heckeRecursionSeq_mul_heckeRecursionSeq_mul_pow

set_option autoImplicit false

open Polynomial UnramifiedWhittaker

namespace RS9

section Algebra

variable {R : Type*} [CommRing R]

end Algebra

section Analytic

theorem pow_mul_heckeRecursionSeq_rec (N lam om : ℂ) (hN : N ≠ 0) :
    (N ^ 0 * heckeRecursionSeq N lam om 0 = 1) ∧ (N ^ 1 * heckeRecursionSeq N lam om 1 = lam) ∧
      ∀ m, N ^ (m + 2) * heckeRecursionSeq N lam om (m + 2) =
        lam * (N ^ (m + 1) * heckeRecursionSeq N lam om (m + 1))
          - N * om * (N ^ m * heckeRecursionSeq N lam om m) := by
  refine ⟨by simp [heckeRecursionSeq], by rw [heckeRecursionSeq, pow_one]; field_simp, fun m => ?_⟩
  rw [heckeRecursionSeq]
  field_simp
  ring

theorem norm_pow_mul_heckeRecursionSeq_le (N lam om : ℂ) (hN : N ≠ 0) (m : ℕ) :
    ‖N ^ m * heckeRecursionSeq N lam om m‖ ≤ (max 1 (‖lam‖ + ‖N * om‖)) ^ m := by
  obtain ⟨a0, a1, ha⟩ := pow_mul_heckeRecursionSeq_rec N lam om hN
  set M := max 1 (‖lam‖ + ‖N * om‖) with hM
  have hM1 : 1 ≤ M := le_max_left _ _
  have hlam : ‖lam‖ ≤ M := le_trans (le_add_of_nonneg_right (norm_nonneg _)) (le_max_right _ _)
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    match m, ih with
    | 0, _ => simp [heckeRecursionSeq]
    | 1, _ => rw [a1, pow_one]; exact hlam
    | m + 2, ih =>
      rw [ha m]
      have i1 := ih (m + 1) (by omega)
      have i0 := ih m (by omega)
      calc ‖lam * (N ^ (m + 1) * heckeRecursionSeq N lam om (m + 1)) -
              N * om * (N ^ m * heckeRecursionSeq N lam om m)‖
          ≤ ‖lam‖ * M ^ (m + 1) + ‖N * om‖ * M ^ m := by
            refine (norm_sub_le _ _).trans (add_le_add ?_ ?_)
            · rw [norm_mul]; exact mul_le_mul_of_nonneg_left i1 (norm_nonneg _)
            · rw [norm_mul]; exact mul_le_mul_of_nonneg_left i0 (norm_nonneg _)
        _ ≤ ‖lam‖ * M ^ (m + 1) + ‖N * om‖ * M ^ (m + 1) := by
            have hp : M ^ m ≤ M ^ (m + 1) := pow_le_pow_right₀ hM1 (Nat.le_succ m)
            have := mul_le_mul_of_nonneg_left hp (norm_nonneg (N * om))
            linarith
        _ = (‖lam‖ + ‖N * om‖) * M ^ (m + 1) := by ring
        _ ≤ M * M ^ (m + 1) := by gcongr; exact le_max_right _ _
        _ = M ^ (m + 2) := by ring

theorem summable_heckeRecursionSeq_mul_heckeRecursionSeq_mul_pow
    (N lam om lam' om' : ℂ) (hN : N ≠ 0) (y : ℂ)
    (hy : ‖y‖ * (max 1 (‖lam‖ + ‖N * om‖)) * (max 1 (‖lam'‖ + ‖N * om'‖)) < ‖N‖ ^ 2) :
    Summable fun m : ℕ => heckeRecursionSeq N lam om m * heckeRecursionSeq N lam' om' m * y ^ m := by
  set M := max 1 (‖lam‖ + ‖N * om‖)
  set M' := max 1 (‖lam'‖ + ‖N * om'‖)
  have hNn : 0 < ‖N‖ ^ 2 := by positivity
  set r : ℝ := ‖y‖ * M * M' / ‖N‖ ^ 2 with hr
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by rw [hr, div_lt_one hNn]; exact hy
  refine Summable.of_norm_bounded (summable_geometric_of_lt_one hr0 hr1) (fun m => ?_)
  have e : heckeRecursionSeq N lam om m * heckeRecursionSeq N lam' om' m * y ^ m =
      (N ^ m * heckeRecursionSeq N lam om m) * (N ^ m * heckeRecursionSeq N lam' om' m) * (y / N ^ 2) ^ m := by
    rw [div_pow, ← pow_mul, mul_comm 2 m, pow_mul]
    field_simp
  rw [e, norm_mul, norm_mul, norm_pow, norm_div, norm_pow, hr,
    show (‖y‖ * M * M' / ‖N‖ ^ 2) ^ m = M ^ m * M' ^ m * (‖y‖ / ‖N‖ ^ 2) ^ m by ring]
  have b1 := norm_pow_mul_heckeRecursionSeq_le N lam om hN m
  have b2 := norm_pow_mul_heckeRecursionSeq_le N lam' om' hN m
  have : ‖N ^ m * heckeRecursionSeq N lam om m‖ * ‖N ^ m * heckeRecursionSeq N lam' om' m‖ ≤ M ^ m * M' ^ m :=
    mul_le_mul b1 b2 (norm_nonneg _) (by positivity)
  gcongr

end Analytic

end RS9

theorem solution
    (N lam om lam' om' : ℂ) (hN : N ≠ 0) (y : ℂ)
    (hy : ‖y‖ * (max 1 (‖lam‖ + ‖N * om‖)) * (max 1 (‖lam'‖ + ‖N * om'‖)) < ‖N‖ ^ 2) :
    Summable fun m : ℕ =>
      heckeRecursionSeq N lam om m * heckeRecursionSeq N lam' om' m * y ^ m :=
  RS9.summable_heckeRecursionSeq_mul_heckeRecursionSeq_mul_pow N lam om lam' om' hN y hy
