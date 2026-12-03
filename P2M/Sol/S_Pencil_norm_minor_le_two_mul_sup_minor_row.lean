import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Lean.Meta.Inductive
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Pencil_norm_minor_le_two_mul_sup_minor_row

theorem solution {r : ℕ} (v w : Fin r → ℂ) {i₀ : Fin r}
    (hi₀ : ∀ i, ‖v i‖ ≤ ‖v i₀‖) (i j : Fin r) :
    ‖v i * w j - v j * w i‖ ≤ 2 * ⨆ l, ‖v i₀ * w l - v l * w i₀‖ := by
  set M := ⨆ l, ‖v i₀ * w l - v l * w i₀‖ with hM
  have hle : ∀ l, ‖v i₀ * w l - v l * w i₀‖ ≤ M := fun l ↦
    le_ciSup (Finite.bddAbove_range fun l ↦ ‖v i₀ * w l - v l * w i₀‖) l
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hle i₀)
  by_cases h0 : v i₀ = 0
  · have hv : ∀ k, v k = 0 := fun k ↦ by
      have hk := hi₀ k
      rw [h0, norm_zero] at hk
      exact norm_eq_zero.mp (le_antisymm hk (norm_nonneg _))
    have hz : v i * w j - v j * w i = 0 := by rw [hv i, hv j]; ring
    rw [hz, norm_zero]
    linarith
  · have hpos : 0 < ‖v i₀‖ := norm_pos_iff.mpr h0
    have key : v i₀ * (v i * w j - v j * w i)
        = v i * (v i₀ * w j - v j * w i₀) - v j * (v i₀ * w i - v i * w i₀) := by ring
    have h1 : ‖v i₀‖ * ‖v i * w j - v j * w i‖ ≤ ‖v i₀‖ * M + ‖v i₀‖ * M := by
      rw [← norm_mul, key]
      refine (norm_sub_le _ _).trans (add_le_add ?_ ?_)
      · rw [norm_mul]; exact mul_le_mul (hi₀ i) (hle j) (norm_nonneg _) (norm_nonneg _)
      · rw [norm_mul]; exact mul_le_mul (hi₀ j) (hle i) (norm_nonneg _) (norm_nonneg _)
    rw [← mul_add] at h1
    have h2 : ‖v i * w j - v j * w i‖ ≤ M + M := le_of_mul_le_mul_left h1 hpos
    linarith

end S_Pencil_norm_minor_le_two_mul_sup_minor_row
end P2MW

-- merged from Theorems/Thm_Pencil_norm_minor_le_two_mul_sup_minor_row.lean
section
theorem Pencil.norm_minor_le_two_mul_sup_minor_row {r : ℕ} (v w : Fin r → ℂ) {i₀ : Fin r}
    (hi₀ : ∀ i, ‖v i‖ ≤ ‖v i₀‖) (i j : Fin r) :
    ‖v i * w j - v j * w i‖ ≤ 2 * ⨆ l, ‖v i₀ * w l - v l * w i₀‖ := by p2m_exact_reverting @_root_.P2MW.S_Pencil_norm_minor_le_two_mul_sup_minor_row.solution

end
