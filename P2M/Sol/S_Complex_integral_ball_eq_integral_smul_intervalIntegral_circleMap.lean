import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Quaternion
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.Computability.Primrec.Basic
import Mathlib.Order.Grade
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib
import P2M.Sol.S_Complex_integral_ball_eq_integral_smul_circleMap
import P2M.Sol.S_Complex_integrableOn_ball_iff_integrableOn_smul_circleMap

namespace P2MW.S_Complex_integral_ball_eq_integral_smul_intervalIntegral_circleMap

open MeasureTheory Metric Real Set

namespace PolarDiscAux

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem integral_Ioo_neg_pi_pi_circleMap (f : ℂ → E) (c : ℂ) (r : ℝ) :
    ∫ θ in Ioo (-π) π, f (circleMap c r θ) = ∫ θ in 0..2 * π, f (circleMap c r θ) := by
  rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le (by linarith [pi_pos])]
  have hper : Function.Periodic (fun θ ↦ f (circleMap c r θ)) (2 * π) :=
    fun θ ↦ by simp [periodic_circleMap c r θ]
  have := hper.intervalIntegral_add_eq (-π) 0
  simp only [zero_add] at this
  rw [← this]
  congr 1
  ring

end PolarDiscAux

open PolarDiscAux in
theorem solution {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {f : ℂ → E} {c : ℂ} {R : ℝ}
    (hf : IntegrableOn f (ball c R)) :
    ∫ z in ball c R, f z = ∫ r in Ioo 0 R, r • ∫ θ in 0..2 * π, f (circleMap c r θ) := by
  rw [Complex.integral_ball_eq_integral_smul_circleMap]
  have hi := (Complex.integrableOn_ball_iff_integrableOn_smul_circleMap f c R).mp hf
  rw [IntegrableOn, Measure.volume_eq_prod, ← Measure.prod_restrict] at hi
  rw [Measure.volume_eq_prod, setIntegral_prod _ (by rwa [IntegrableOn, ← Measure.prod_restrict])]
  refine setIntegral_congr_fun measurableSet_Ioo fun r _ ↦ ?_
  simp only
  rw [integral_smul, integral_Ioo_neg_pi_pi_circleMap]

end S_Complex_integral_ball_eq_integral_smul_intervalIntegral_circleMap
end P2MW

-- merged from Theorems/Thm_Complex_integral_ball_eq_integral_smul_intervalIntegral_circleMap.lean
section
theorem Complex.integral_ball_eq_integral_smul_intervalIntegral_circleMap {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] {f : ℂ → E} {c : ℂ} {R : ℝ}
    (hf : MeasureTheory.IntegrableOn f (Metric.ball c R)) :
    ∫ z in Metric.ball c R, f z = ∫ r in Set.Ioo 0 R, r • ∫ θ in 0..2 * Real.pi, f (circleMap c r θ) := by p2m_exact_reverting @_root_.P2MW.S_Complex_integral_ball_eq_integral_smul_intervalIntegral_circleMap.solution

end
