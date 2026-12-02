import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import P2M.Util

namespace P2MW.S_NumberField_mixedEmbedding_trace_mixedEmbedding

set_option autoImplicit false

open NumberField NumberField.mixedEmbedding Module
open scoped Classical

theorem solution
    (K : Type*) [Field K] [NumberField K] (x : K) :
    Algebra.trace ℝ (mixedSpace K) (mixedEmbedding K x) = (Algebra.trace ℚ K x : ℝ) := by
  rw [Algebra.trace_eq_matrix_trace (latticeBasis K) (mixedEmbedding K x),
    Algebra.trace_eq_matrix_trace (integralBasis K) x, Matrix.trace, Matrix.trace, Rat.cast_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Matrix.diag_apply, Matrix.diag_apply, Algebra.leftMulMatrix_eq_repr_mul,
    Algebra.leftMulMatrix_eq_repr_mul, latticeBasis_apply, ← map_mul, latticeBasis_repr_apply]

end S_NumberField_mixedEmbedding_trace_mixedEmbedding
end P2MW

-- merged from Theorems/Thm_NumberField_mixedEmbedding_trace_mixedEmbedding.lean
section
open NumberField NumberField.mixedEmbedding
open scoped Classical
theorem NumberField.mixedEmbedding.trace_mixedEmbedding
    (K : Type*) [Field K] [NumberField K] (x : K) :
    Algebra.trace ℝ (mixedSpace K) (mixedEmbedding K x) = (Algebra.trace ℚ K x : ℝ) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_trace_mixedEmbedding.solution

end
