import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_DivisorClassGroup
import P2M.Util

namespace P2MW.S_IsNonarchimedean_abv_apply_eq_one_of_iSup_abv_mul_sub_mul_lt_one

set_option autoImplicit false

open AlgebraicCurve

namespace P2MCH

theorem bddAbove_range {ι : Type*} [Fintype ι] (f : ι → ℝ) : BddAbove (Set.range f) :=
  (Set.finite_range f).bddAbove

theorem le_ciSup_fin {ι : Type*} [Fintype ι] (f : ι → ℝ) (i : ι) : f i ≤ ⨆ j, f j :=
  le_ciSup (bddAbove_range f) i

variable {K : Type*} [Field K] (μ : AbsoluteValue K ℝ)

theorem abv_sub_eq_of_lt (hμ : IsNonarchimedean μ) {a b : K} (ha : μ a = 1) (hb : μ b < 1) : μ (a - b) = 1 := by
  apply le_antisymm
  · have := hμ a (-b); rw [← sub_eq_add_neg, map_neg_eq_map] at this
    exact this.trans (max_le ha.le hb.le)
  · have h2 := hμ (a - b) b
    rw [sub_add_cancel, ha] at h2
    rcases le_max_iff.mp h2 with h | h
    · exact h
    · exact absurd h (not_le.mpr hb)

theorem CH3 (hμ : IsNonarchimedean μ) {r : ℕ}
    (x v : Fin r → K) (hx : ∀ l, μ (x l) ≤ 1) (hv : ∀ l, μ (v l) ≤ 1) (hv1 : ∃ j, μ (v j) = 1)
    (hlt : (⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1)) < 1)
    (i : Fin r) (hi : μ (x i) = 1) : μ (v i) = 1 := by
  by_contra hne
  have hvi : μ (v i) < 1 := lt_of_le_of_ne (hv i) hne
  obtain ⟨j, hj⟩ := hv1
  have h1 : μ (x i * v j) = 1 := by rw [map_mul, hi, hj, one_mul]
  have h2 : μ (x j * v i) < 1 := by
    rw [map_mul]
    calc μ (x j) * μ (v i) ≤ 1 * μ (v i) := mul_le_mul_of_nonneg_right (hx j) (μ.nonneg _)
      _ < 1 := by rw [one_mul]; exact hvi
  have h3 : μ (x i * v j - x j * v i) = 1 := abv_sub_eq_of_lt μ hμ h1 h2
  have h4 := le_ciSup_fin (fun p : Fin r × Fin r => μ (x p.1 * v p.2 - x p.2 * v p.1)) (i, j)
  simp only at h4
  rw [h3] at h4
  exact absurd (lt_of_le_of_lt h4 hlt) (lt_irrefl 1)

end P2MCH

theorem solution {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) (hμ : IsNonarchimedean μ) {r : ℕ}
    (x v : Fin r → K) (hx : ∀ l, μ (x l) ≤ 1) (hv : ∀ l, μ (v l) ≤ 1) (hv1 : ∃ j, μ (v j) = 1)
    (hlt : (⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1)) < 1)
    (i : Fin r) (hi : μ (x i) = 1) : μ (v i) = 1 :=
  P2MCH.CH3 μ hμ x v hx hv hv1 hlt i hi

end S_IsNonarchimedean_abv_apply_eq_one_of_iSup_abv_mul_sub_mul_lt_one
end P2MW

-- merged from Theorems/Thm_IsNonarchimedean_abv_apply_eq_one_of_iSup_abv_mul_sub_mul_lt_one.lean
section
set_option autoImplicit false

open AlgebraicCurve

theorem IsNonarchimedean.abv_apply_eq_one_of_iSup_abv_mul_sub_mul_lt_one
    {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) (hμ : IsNonarchimedean μ) {r : ℕ}
    (x v : Fin r → K) (hx : ∀ l, μ (x l) ≤ 1) (hv : ∀ l, μ (v l) ≤ 1) (hv1 : ∃ j, μ (v j) = 1)
    (hlt : (⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1)) < 1)
    (i : Fin r) (hi : μ (x i) = 1) : μ (v i) = 1 := by p2m_exact_reverting @_root_.P2MW.S_IsNonarchimedean_abv_apply_eq_one_of_iSup_abv_mul_sub_mul_lt_one.solution

end
