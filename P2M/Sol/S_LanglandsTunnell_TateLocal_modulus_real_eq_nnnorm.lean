module
public import Definitions.Def_LanglandsTunnell_TateLocalZeta
public import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_TateLocal_modulus_real_eq_nnnorm

open MeasureTheory LanglandsTunnell.TateLocal Metric
open scoped NNReal ENNReal Pointwise

namespace P7Rows
namespace ArchE1

section Complex

end Complex

section Real

theorem distribHaarChar_real_eq_nnnorm (x : ℝˣ) :
    distribHaarChar ℝ x = ‖(x : ℝ)‖₊ := by
  refine distribHaarChar_eq_of_measure_smul_eq_mul (μ := volume) (s := closedBall 0 1)
    (measure_closedBall_pos volume (0:ℝ) one_pos).ne'
    measure_closedBall_lt_top.ne ?_
  rw [Units.smul_def, smul_closedBall' x.ne_zero, smul_zero, mul_one,
    show ‖(x:ℝ)‖ = ‖(x:ℝ)‖ * 1 by ring,
    Measure.addHaar_closedBall_mul volume (0:ℝ) (norm_nonneg _) zero_le_one,
    Module.finrank_self, pow_one]
  simp only [ofReal_norm, enorm_eq_nnnorm]

theorem modulus_real_eq_nnnorm (x : ℝ) : modulus x = ‖x‖₊ := by
  rcases eq_or_ne x 0 with rfl | hx
  · simp
  · rw [modulus_of_ne_zero hx, distribHaarChar_real_eq_nnnorm]
    simp

end Real

end P7Rows.ArchE1

theorem solution : ∀ (x : ℝ), modulus x = ‖x‖₊ :=
  P7Rows.ArchE1.modulus_real_eq_nnnorm
