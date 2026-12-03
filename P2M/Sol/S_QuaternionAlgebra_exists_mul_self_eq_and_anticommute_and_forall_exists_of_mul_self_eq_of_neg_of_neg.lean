import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Rat.Star
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HahnSeries.Multiplication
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
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.Addition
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

namespace P2MW.S_QuaternionAlgebra_exists_mul_self_eq_and_anticommute_and_forall_exists_of_mul_self_eq_of_neg_of_neg

set_option autoImplicit false

open scoped Quaternion

namespace AntiComm

open QuaternionAlgebra

variable {c d : ℚ}

theorem linearIndependent_of_relations (y z w : ℍ[ℚ,c,d]) (t c' : ℚ) (ht : t ≠ 0) (hc' : c' ≠ 0)
    (hyre : y.re = 0) (hzre : z.re = 0) (hwre : w.re = 0)
    (hyy : y * y = t • (1 : ℍ[ℚ,c,d])) (hzz : z * z = c' • (1 : ℍ[ℚ,c,d]))
    (hyz : y * z = w) (hyw : y * w = t • z) (hwz : w * z = c' • y) (hww : w * w = (-(t * c')) • (1 : ℍ[ℚ,c,d])) :
    LinearIndependent ℚ ![(1 : ℍ[ℚ,c,d]), y, z, w] := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have hS : g 0 • (1 : ℍ[ℚ,c,d]) + g 1 • y + g 2 • z + g 3 • w = 0 := by
    simpa [Fin.sum_univ_four] using hg

  have e0 : g 0 = 0 := by
    have := congrArg QuaternionAlgebra.re hS
    simpa [hyre, hzre, hwre] using this

  have e1 : g 1 = 0 := by
    have h1 : y * (g 0 • (1 : ℍ[ℚ,c,d]) + g 1 • y + g 2 • z + g 3 • w) = 0 := by rw [hS, mul_zero]
    simp only [mul_add, mul_smul_comm, mul_one, hyy, hyz, hyw] at h1
    have := congrArg QuaternionAlgebra.re h1
    simp [hyre, hzre, hwre] at this
    rcases this with h | h
    · exact h
    · exact absurd h ht

  have e2 : g 2 = 0 := by
    have h2 : (g 0 • (1 : ℍ[ℚ,c,d]) + g 1 • y + g 2 • z + g 3 • w) * z = 0 := by rw [hS, zero_mul]
    simp only [add_mul, smul_mul_assoc, one_mul, hzz, hyz, hwz] at h2
    have := congrArg QuaternionAlgebra.re h2
    simp [hyre, hzre, hwre] at this
    rcases this with h | h
    · exact h
    · exact absurd h hc'

  have e3 : g 3 = 0 := by
    rw [e0, e1, e2, zero_smul, zero_smul, zero_smul, zero_add, zero_add, zero_add] at hS
    rcases smul_eq_zero.1 hS with h | h
    · exact h
    · exfalso
      have := congrArg QuaternionAlgebra.re hww
      rw [h, mul_zero] at this
      simp at this
      rcases this with h' | h'
      · exact ht h'
      · exact hc' h'
  intro i
  fin_cases i <;> assumption

theorem span_of_linearIndependent (y z w : ℍ[ℚ,c,d]) (hli : LinearIndependent ℚ ![(1 : ℍ[ℚ,c,d]), y, z, w]) :
    ∀ u : ℍ[ℚ,c,d], ∃ α β γ δ : ℚ, u = α • 1 + β • y + γ • z + δ • w := by
  have hspan := hli.span_eq_top_of_card_eq_finrank' (by simp [QuaternionAlgebra.finrank_eq_four])
  intro u
  have hu : u ∈ Submodule.span ℚ (Set.range ![(1 : ℍ[ℚ,c,d]), y, z, w]) := by rw [hspan]; trivial
  obtain ⟨f, hf⟩ := (Submodule.mem_span_range_iff_exists_fun ℚ).1 hu
  refine ⟨f 0, f 1, f 2, f 3, ?_⟩
  rw [← hf]
  simp [Fin.sum_univ_four]

theorem main (hc : c < 0) (hd : d < 0) (y : ℍ[ℚ,c,d]) (t : ℚ) (ht : t < 0)
    (hy : y * y = algebraMap ℚ ℍ[ℚ,c,d] t) :
    ∃ (z : ℍ[ℚ,c,d]) (c' : ℚ), c' < 0 ∧ z * z = algebraMap ℚ ℍ[ℚ,c,d] c' ∧ y * z = -(z * y) ∧
      ∀ u : ℍ[ℚ,c,d], ∃ α β γ δ : ℚ, u = α • 1 + β • y + γ • z + δ • (y * z) := by
  obtain ⟨y₁, y₂, y₃, y₄⟩ := y

  have hre := congrArg QuaternionAlgebra.re hy
  have hI := congrArg QuaternionAlgebra.imI hy
  have hJ := congrArg QuaternionAlgebra.imJ hy
  have hK := congrArg QuaternionAlgebra.imK hy
  simp [algebraMap_eq] at hre hI hJ hK

  have hy₁ : y₁ = 0 := by
    by_contra h
    have h2 : y₂ = 0 := by
      rcases mul_eq_zero.1 (by linarith [hI] : y₁ * y₂ = 0) with h' | h' <;> [exact absurd h' h; exact h']
    have h3 : y₃ = 0 := by
      rcases mul_eq_zero.1 (by linarith [hJ] : y₁ * y₃ = 0) with h' | h' <;> [exact absurd h' h; exact h']
    have h4 : y₄ = 0 := by
      rcases mul_eq_zero.1 (by linarith [hK] : y₁ * y₄ = 0) with h' | h' <;> [exact absurd h' h; exact h']
    subst h2 h3 h4
    nlinarith [hre, sq_nonneg y₁]
  subst hy₁
  simp at hre

  by_cases hJK : y₃ = 0 ∧ y₄ = 0
  ·
    obtain ⟨rfl, rfl⟩ := hJK
    have hy₂ : y₂ ≠ 0 := by rintro rfl; simp at hre; linarith
    refine ⟨⟨0, 0, 1, 0⟩, d, hd, ?_, ?_, ?_⟩
    · ext <;> simp [algebraMap_eq]
    · ext <;> simp <;> ring
    · refine span_of_linearIndependent _ _ _ (linearIndependent_of_relations _ _ _ t d ht.ne hd.ne
        rfl rfl ?_ ?_ ?_ rfl ?_ ?_ ?_)
      · simp
      · ext <;> simp <;> (subst t; ring)
      · ext <;> simp
      · ext <;> simp <;> (subst t; ring)
      · ext <;> simp <;> ring
      · ext <;> simp <;> (subst t; ring)
  ·
    have hpos : 0 < y₃ * y₃ - c * y₄ * y₄ := by
      rcases not_and_or.1 hJK with h | h
      · have : 0 < y₃ * y₃ := mul_self_pos.2 h
        nlinarith [mul_self_nonneg y₄]
      · have : 0 < y₄ * y₄ := mul_self_pos.2 h
        nlinarith [mul_self_nonneg y₃]
    refine ⟨⟨0, 0, c * y₄, y₃⟩, c * d * (c * y₄ * y₄ - y₃ * y₃), ?_, ?_, ?_, ?_⟩
    · have hcd : 0 < c * d := mul_pos_of_neg_of_neg hc hd
      nlinarith
    · ext <;> simp [algebraMap_eq] <;> ring
    · ext <;> simp <;> ring
    · refine span_of_linearIndependent _ _ _ (linearIndependent_of_relations _ _ _ t
        (c * d * (c * y₄ * y₄ - y₃ * y₃)) ht.ne ?_ rfl rfl ?_ ?_ ?_ rfl ?_ ?_ ?_)
      · have hcd : 0 < c * d := mul_pos_of_neg_of_neg hc hd
        nlinarith
      · simp; ring
      · ext <;> simp <;> (subst t; ring)
      · ext <;> simp <;> ring
      · ext <;> simp <;> (subst t; ring)
      · ext <;> simp <;> ring
      · ext <;> simp <;> (subst t; ring)

end AntiComm

theorem solution
    {c d : ℚ} (hc : c < 0) (hd : d < 0) (y : ℍ[ℚ, c, d]) (t : ℚ) (ht : t < 0)
    (hy : y * y = algebraMap ℚ ℍ[ℚ, c, d] t) :
    ∃ (z : ℍ[ℚ, c, d]) (c' : ℚ), c' < 0 ∧ z * z = algebraMap ℚ ℍ[ℚ, c, d] c' ∧ y * z = -(z * y) ∧
      ∀ u : ℍ[ℚ, c, d], ∃ α β γ δ : ℚ, u = α • 1 + β • y + γ • z + δ • (y * z) :=
  AntiComm.main hc hd y t ht hy

end S_QuaternionAlgebra_exists_mul_self_eq_and_anticommute_and_forall_exists_of_mul_self_eq_of_neg_of_neg
end P2MW

-- merged from Theorems/Thm_QuaternionAlgebra_exists_mul_self_eq_and_anticommute_and_forall_exists_of_mul_self_eq_of_neg_of_neg.lean
section
set_option autoImplicit false

open scoped Quaternion

theorem QuaternionAlgebra.exists_mul_self_eq_and_anticommute_and_forall_exists_of_mul_self_eq_of_neg_of_neg
    {c d : ℚ} (hc : c < 0) (hd : d < 0) (y : ℍ[ℚ, c, d]) (t : ℚ) (ht : t < 0)
    (hy : y * y = algebraMap ℚ ℍ[ℚ, c, d] t) :
    ∃ (z : ℍ[ℚ, c, d]) (c' : ℚ), c' < 0 ∧ z * z = algebraMap ℚ ℍ[ℚ, c, d] c' ∧ y * z = -(z * y) ∧
      ∀ u : ℍ[ℚ, c, d], ∃ α β γ δ : ℚ, u = α • 1 + β • y + γ • z + δ • (y * z) := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_exists_mul_self_eq_and_anticommute_and_forall_exists_of_mul_self_eq_of_neg_of_neg.solution

end
