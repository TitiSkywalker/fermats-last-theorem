import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Preadditive.Mat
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
import Mathlib.Order.Partition.Basic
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Pencil_norm_dotProduct_mul_sup_le

theorem solution {r : ℕ} (a v w : Fin r → ℂ) (hav : ∑ i, a i * v i = 0) :
    ‖∑ i, a i * w i‖ * (⨆ i, ‖v i‖)
      ≤ (∑ i, ‖a i‖) * ⨆ p : Fin r × Fin r, ‖v p.1 * w p.2 - v p.2 * w p.1‖ := by
  rcases isEmpty_or_nonempty (Fin r) with hr | hr
  · simp
  set S := ⨆ p : Fin r × Fin r, ‖v p.1 * w p.2 - v p.2 * w p.1‖ with hS_def
  have hS : ∀ p : Fin r × Fin r, ‖v p.1 * w p.2 - v p.2 * w p.1‖ ≤ S := fun p ↦
    le_ciSup (Finite.bddAbove_range fun p : Fin r × Fin r ↦ ‖v p.1 * w p.2 - v p.2 * w p.1‖) p
  obtain ⟨i₀, hi₀⟩ := Finite.exists_max fun i ↦ ‖v i‖
  have hsup : (⨆ i, ‖v i‖) = ‖v i₀‖ :=
    le_antisymm (ciSup_le hi₀) (le_ciSup (Finite.bddAbove_range fun i ↦ ‖v i‖) i₀)
  have hS0 : 0 ≤ S := (norm_nonneg _).trans (hS (i₀, i₀))
  have ha0 : 0 ≤ ∑ i, ‖a i‖ := Finset.sum_nonneg fun i _ ↦ norm_nonneg _
  rw [hsup]
  by_cases h0 : v i₀ = 0
  · rw [h0, norm_zero, mul_zero]; exact mul_nonneg ha0 hS0
  have key : v i₀ * ∑ i, a i * w i = ∑ i, a i * (v i₀ * w i - v i * w i₀) := by
    have h' : ∑ i, a i * (v i₀ * w i - v i * w i₀)
        = v i₀ * ∑ i, a i * w i - w i₀ * ∑ i, a i * v i := by
      rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun i _ ↦ by ring
    rw [h', hav, mul_zero, sub_zero]
  calc ‖∑ i, a i * w i‖ * ‖v i₀‖ = ‖v i₀ * ∑ i, a i * w i‖ := by rw [norm_mul, mul_comm]
    _ = ‖∑ i, a i * (v i₀ * w i - v i * w i₀)‖ := by rw [key]
    _ ≤ ∑ i, ‖a i * (v i₀ * w i - v i * w i₀)‖ := norm_sum_le _ _
    _ ≤ ∑ i, ‖a i‖ * S := Finset.sum_le_sum fun i _ ↦ by
        rw [norm_mul]; exact mul_le_mul_of_nonneg_left (hS (i₀, i)) (norm_nonneg _)
    _ = (∑ i, ‖a i‖) * S := by rw [Finset.sum_mul]

end S_Pencil_norm_dotProduct_mul_sup_le
end P2MW

-- merged from Theorems/Thm_Pencil_norm_dotProduct_mul_sup_le.lean
section
theorem Pencil.norm_dotProduct_mul_sup_le {r : ℕ} (a v w : Fin r → ℂ) (hav : ∑ i, a i * v i = 0) :
    ‖∑ i, a i * w i‖ * (⨆ i, ‖v i‖)
      ≤ (∑ i, ‖a i‖) * ⨆ p : Fin r × Fin r, ‖v p.1 * w p.2 - v p.2 * w p.1‖ := by p2m_exact_reverting @_root_.P2MW.S_Pencil_norm_dotProduct_mul_sup_le.solution

end
