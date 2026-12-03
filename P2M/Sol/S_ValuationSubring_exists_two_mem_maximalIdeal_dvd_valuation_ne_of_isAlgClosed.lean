import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_exists_two_mem_maximalIdeal_dvd_valuation_ne_of_isAlgClosed

set_option autoImplicit false

open IsLocalRing

theorem solution
    {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    (m : ↥A) (hm : m ∈ maximalIdeal ↥A) (hm0 : (m : L) ≠ 0) :
    ∃ c₁ c₂ : ↥A, c₁ ∈ maximalIdeal ↥A ∧ c₂ ∈ maximalIdeal ↥A ∧ (c₁ : L) ≠ 0 ∧ (c₂ : L) ≠ 0 ∧
      (∃ m₁ ∈ maximalIdeal ↥A, (m : L) = c₁ * m₁) ∧ (∃ m₂ ∈ maximalIdeal ↥A, (m : L) = c₂ * m₂) ∧
      A.valuation (c₁ : L) ≠ A.valuation (c₂ : L) := by
  obtain ⟨r₂, hr₂⟩ := IsAlgClosed.exists_pow_nat_eq (m : L) (by norm_num : 0 < 2)
  obtain ⟨r₃, hr₃⟩ := IsAlgClosed.exists_pow_nat_eq (m : L) (by norm_num : 0 < 3)
  set v := A.valuation with hv
  have hvm1 : v (m : L) < 1 := (A.valuation_lt_one_iff m).mp hm
  have hvm0 : v (m : L) ≠ 0 := (Valuation.ne_zero_iff _).mpr hm0
  have hv2 : v r₂ ^ 2 = v (m : L) := by rw [← map_pow, hr₂]
  have hv3 : v r₃ ^ 3 = v (m : L) := by rw [← map_pow, hr₃]
  have hr₂0 : r₂ ≠ 0 := by rintro rfl; apply hm0; rw [← hr₂]; simp
  have hr₃0 : r₃ ≠ 0 := by rintro rfl; apply hm0; rw [← hr₃]; simp

  have hlt₂ : v r₂ < 1 := by
    by_contra h
    have h1 : 1 ≤ v r₂ := not_lt.mp h
    have : 1 ≤ v r₂ ^ 2 := one_le_pow₀ h1
    exact absurd (hv2 ▸ this) (not_le.mpr hvm1)
  have hlt₃ : v r₃ < 1 := by
    by_contra h
    have h1 : 1 ≤ v r₃ := not_lt.mp h
    have : 1 ≤ v r₃ ^ 3 := one_le_pow₀ h1
    exact absurd (hv3 ▸ this) (not_le.mpr hvm1)
  have hmem₂ : r₂ ∈ A := (A.valuation_le_one_iff r₂).mp hlt₂.le
  have hmem₃ : r₃ ∈ A := (A.valuation_le_one_iff r₃).mp hlt₃.le
  have hmax₂ : (⟨r₂, hmem₂⟩ : ↥A) ∈ maximalIdeal ↥A := (A.valuation_lt_one_iff ⟨r₂, hmem₂⟩).mpr hlt₂
  have hmax₃ : (⟨r₃, hmem₃⟩ : ↥A) ∈ maximalIdeal ↥A := (A.valuation_lt_one_iff ⟨r₃, hmem₃⟩).mpr hlt₃
  have hsq₃ : (⟨r₃, hmem₃⟩ * ⟨r₃, hmem₃⟩ : ↥A) ∈ maximalIdeal ↥A := Ideal.mul_mem_left _ _ hmax₃
  refine ⟨⟨r₂, hmem₂⟩, ⟨r₃, hmem₃⟩, hmax₂, hmax₃, hr₂0, hr₃0, ⟨⟨r₂, hmem₂⟩, hmax₂, ?_⟩,
    ⟨⟨r₃, hmem₃⟩ * ⟨r₃, hmem₃⟩, hsq₃, ?_⟩, ?_⟩
  · show (m : L) = r₂ * r₂
    rw [← hr₂]; ring
  · show (m : L) = r₃ * (r₃ * r₃)
    rw [← hr₃]; ring
  ·
    intro heq
    change v r₂ = v r₃ at heq
    have hne0 : v r₂ ≠ 0 := (Valuation.ne_zero_iff _).mpr hr₂0
    have h23 : v r₂ ^ 2 = v r₂ ^ 3 := by rw [hv2, ← hv3, heq]
    have h2ne : v r₂ ^ 2 ≠ 0 := pow_ne_zero _ hne0
    have : v r₂ = 1 := by
      have h : v r₂ ^ 2 * v r₂ = v r₂ ^ 2 * 1 := by rw [mul_one, ← pow_succ, ← h23]
      exact mul_left_cancel₀ h2ne h
    exact absurd this (ne_of_lt hlt₂)

end S_ValuationSubring_exists_two_mem_maximalIdeal_dvd_valuation_ne_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_two_mem_maximalIdeal_dvd_valuation_ne_of_isAlgClosed.lean
section
set_option autoImplicit false

open IsLocalRing

theorem ValuationSubring.exists_two_mem_maximalIdeal_dvd_valuation_ne_of_isAlgClosed
    {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    (m : ↥A) (hm : m ∈ maximalIdeal ↥A) (hm0 : (m : L) ≠ 0) :
    ∃ c₁ c₂ : ↥A, c₁ ∈ maximalIdeal ↥A ∧ c₂ ∈ maximalIdeal ↥A ∧ (c₁ : L) ≠ 0 ∧ (c₂ : L) ≠ 0 ∧
      (∃ m₁ ∈ maximalIdeal ↥A, (m : L) = c₁ * m₁) ∧ (∃ m₂ ∈ maximalIdeal ↥A, (m : L) = c₂ * m₂) ∧
      A.valuation (c₁ : L) ≠ A.valuation (c₂ : L) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_two_mem_maximalIdeal_dvd_valuation_ne_of_isAlgClosed.solution

end
