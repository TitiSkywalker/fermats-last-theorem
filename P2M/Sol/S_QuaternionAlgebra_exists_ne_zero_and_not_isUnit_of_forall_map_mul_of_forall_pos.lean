import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Rat.Star
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_QuaternionAlgebra_exists_ne_zero_and_not_isUnit_of_forall_map_mul_of_forall_pos

set_option autoImplicit false

open scoped Quaternion

namespace P2mKcCompAlg

variable {a b : ℚ}

theorem sq_expand (κ : ℍ[ℚ, a, b]) (c : ℚ) (hκ : κ * κ = c • (1 : ℍ[ℚ, a, b])) (x y : ℚ) :
    (x • (1 : ℍ[ℚ, a, b]) + y • κ) * (x • 1 + y • κ) = (x * x + c * y * y) • (1 : ℍ[ℚ, a, b]) + (2 * x * y) • κ := by
  have e : (x • (1 : ℍ[ℚ, a, b]) + y • κ) * (x • 1 + y • κ) =
      (x * x) • (1 : ℍ[ℚ, a, b]) + (2 * x * y) • κ + (y * y) • (κ * κ) := by
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  rw [e, hκ, smul_smul]
  module

theorem key (Q : QuadraticMap ℚ ℍ[ℚ, a, b] ℚ) (hmul : ∀ x y, Q (x * y) = Q x * Q y)
    (hpos : ∀ x, x ≠ 0 → 0 < Q x) (κ : ℍ[ℚ, a, b]) (c : ℚ) (hc : 0 < c)
    (hκ : κ * κ = c • (1 : ℍ[ℚ, a, b])) (hκ1 : ∀ r : ℚ, κ ≠ r • 1) :
    ∃ x : ℍ[ℚ, a, b], x ≠ 0 ∧ ¬ IsUnit x := by
  have hQ1 : Q 1 = 1 := by
    have h := hmul 1 1
    rw [mul_one] at h
    have hp := hpos 1 one_ne_zero
    have : Q 1 * (Q 1 - 1) = 0 := by linear_combination -h
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 hp.ne'
    · linarith
  set γ := Q κ with hγ
  set β := QuadraticMap.polar Q 1 κ with hβ
  have hexp : ∀ x y : ℚ, Q (x • (1 : ℍ[ℚ, a, b]) + y • κ) = x ^ 2 + β * x * y + γ * y ^ 2 := by
    intro x y
    rw [QuadraticMap.map_add ⇑Q, QuadraticMap.map_smul, QuadraticMap.map_smul, QuadraticMap.polar_smul_left,
      QuadraticMap.polar_smul_right, hQ1]
    simp only [smul_eq_mul]
    ring
  have hE : ∀ v : ℚ, (1 + c * v * v) ^ 2 + β * (1 + c * v * v) * (2 * 1 * v) + γ * (2 * 1 * v) ^ 2 =
      (1 ^ 2 + β * 1 * v + γ * v ^ 2) ^ 2 := by
    intro v
    have h := hmul ((1 : ℚ) • (1 : ℍ[ℚ, a, b]) + v • κ) ((1 : ℚ) • 1 + v • κ)
    rw [sq_expand κ c hκ, hexp, hexp] at h
    linear_combination h
  have E1 := hE 1
  have E2 := hE 2
  have E3 := hE 3
  have hc2 : (γ - c) * (γ + c) = 0 := by
    linear_combination (-1/2 : ℚ) * E1 + (1/4 : ℚ) * E2 + (-1/18 : ℚ) * E3
  have hγc : γ = c := by
    have hγ0 : 0 < γ := hpos κ (fun h => hκ1 0 (by rw [h, zero_smul]))
    rcases mul_eq_zero.mp hc2 with h | h
    · linarith
    · linarith
  have hβ2 : β ^ 2 = 4 * c := by
    have : β ^ 2 - 2 * γ - 2 * c = 0 := by
      linear_combination (-3 : ℚ) * E1 + (3/4 : ℚ) * E2 + (-1/9 : ℚ) * E3
    linarith
  refine ⟨κ - (β / 2) • 1, sub_ne_zero.mpr (hκ1 _), fun hu => ?_⟩
  have hy : κ + (β / 2) • (1 : ℍ[ℚ, a, b]) ≠ 0 := by
    intro h
    apply hκ1 (-(β / 2))
    rw [neg_smul]
    exact eq_neg_of_add_eq_zero_left h
  apply hy
  apply (hu.mul_right_eq_zero).mp
  have e : (κ - (β / 2) • (1 : ℍ[ℚ, a, b])) * (κ + (β / 2) • 1) = κ * κ - ((β / 2) * (β / 2)) • (1 : ℍ[ℚ, a, b]) := by
    simp only [sub_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  rw [e, hκ, ← sub_smul]
  have : c - β / 2 * (β / 2) = 0 := by linear_combination (-1/4 : ℚ) * hβ2
  rw [this, zero_smul]

end P2mKcCompAlg

open P2mKcCompAlg

theorem solution
    {a b : ℚ} (hab : 0 < a ∨ 0 < b) (Q : QuadraticMap ℚ ℍ[ℚ, a, b] ℚ)
    (hmul : ∀ x y : ℍ[ℚ, a, b], Q (x * y) = Q x * Q y) (hpos : ∀ x : ℍ[ℚ, a, b], x ≠ 0 → 0 < Q x) :
    ∃ x : ℍ[ℚ, a, b], x ≠ 0 ∧ ¬ IsUnit x := by
  rcases hab with ha | hb
  · refine key Q hmul hpos ⟨0, 1, 0, 0⟩ a ha ?_ ?_
    · ext <;> simp
    · intro r h
      have := congrArg QuaternionAlgebra.imI h
      simp at this
  · refine key Q hmul hpos ⟨0, 0, 1, 0⟩ b hb ?_ ?_
    · ext <;> simp
    · intro r h
      have := congrArg QuaternionAlgebra.imJ h
      simp at this

end S_QuaternionAlgebra_exists_ne_zero_and_not_isUnit_of_forall_map_mul_of_forall_pos
end P2MW

-- merged from Theorems/Thm_QuaternionAlgebra_exists_ne_zero_and_not_isUnit_of_forall_map_mul_of_forall_pos.lean
section
set_option autoImplicit false

open scoped Quaternion

theorem QuaternionAlgebra.exists_ne_zero_and_not_isUnit_of_forall_map_mul_of_forall_pos
    {a b : ℚ} (hab : 0 < a ∨ 0 < b) (Q : QuadraticMap ℚ ℍ[ℚ, a, b] ℚ)
    (hmul : ∀ x y : ℍ[ℚ, a, b], Q (x * y) = Q x * Q y) (hpos : ∀ x : ℍ[ℚ, a, b], x ≠ 0 → 0 < Q x) :
    ∃ x : ℍ[ℚ, a, b], x ≠ 0 ∧ ¬ IsUnit x := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_exists_ne_zero_and_not_isUnit_of_forall_map_mul_of_forall_pos.solution

end
