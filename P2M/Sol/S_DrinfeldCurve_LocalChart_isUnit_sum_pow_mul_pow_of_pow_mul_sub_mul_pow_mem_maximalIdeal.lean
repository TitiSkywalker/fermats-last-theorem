import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_DrinfeldCurve_LocalChart_isUnit_sum_pow_mul_pow_of_pow_mul_sub_mul_pow_mem_maximalIdeal

set_option autoImplicit false

open IsLocalRing

theorem solution
    (q : ℕ) [Fact q.Prime] (W : Type) [CommRing W] [IsLocalRing W] (hqW : (q : W) ∈ maximalIdeal W)
    (a b : W) (hab : a ∉ maximalIdeal W ∨ b ∉ maximalIdeal W)
    (hdir : a ^ q * b - a * b ^ q ∈ maximalIdeal W) :
    IsUnit (∑ i ∈ Finset.range (q + 1), a ^ ((q - 1) * i) * b ^ ((q - 1) * (q - i))) := by
  classical
  have hq2 : 2 ≤ q := (Fact.out : q.Prime).two_le
  have hq1 : 1 ≤ q - 1 := by omega
  set k := ResidueField W with hk
  set π : W →+* k := IsLocalRing.residue W with hπ
  have hπmem : ∀ x : W, x ∈ maximalIdeal W ↔ π x = 0 := fun x => (IsLocalRing.residue_eq_zero_iff x).symm
  have key : ∀ x : W, π x ≠ 0 → IsUnit x := by
    intro x hx
    by_contra h
    exact hx ((hπmem x).mp ((IsLocalRing.mem_maximalIdeal x).mpr h))
  apply key
  rw [map_sum]
  simp only [map_mul, map_pow]
  have hqk : (q : k) = 0 := by
    have := (hπmem _).mp hqW
    simpa using this
  have hdir' : π a ^ q * π b = π a * π b ^ q := by
    have := (hπmem _).mp hdir
    rw [map_sub, sub_eq_zero] at this
    simpa [map_mul, map_pow] using this
  have hab' : π a ≠ 0 ∨ π b ≠ 0 := by
    rcases hab with h | h
    · exact Or.inl fun h0 => h ((hπmem a).mpr h0)
    · exact Or.inr fun h0 => h ((hπmem b).mpr h0)

  have hsum : (∑ i ∈ Finset.range (q + 1), π a ^ ((q - 1) * i) * π b ^ ((q - 1) * (q - i))) =
      ∑ i ∈ Finset.range (q + 1), (π a ^ (q - 1)) ^ i * (π b ^ (q - 1)) ^ (q - i) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← pow_mul, ← pow_mul]
  rw [hsum]
  set α := π a ^ (q - 1) with hα
  set β := π b ^ (q - 1) with hβ
  by_cases hA : π a = 0
  · have hB : π b ≠ 0 := hab'.resolve_left (not_not.mpr hA)
    have hα0 : α = 0 := by rw [hα, hA]; exact zero_pow (by omega)
    rw [Finset.sum_eq_single_of_mem 0 (by simp) (fun j hj hj0 => by
      rw [hα0, zero_pow hj0, zero_mul])]
    simp only [pow_zero, one_mul, Nat.sub_zero]
    exact pow_ne_zero _ (pow_ne_zero _ hB)
  · by_cases hB : π b = 0
    · have hβ0 : β = 0 := by rw [hβ, hB]; exact zero_pow (by omega)
      rw [Finset.sum_eq_single_of_mem q (by simp) (fun j hj hjq => by
        have hjq' : q - j ≠ 0 := by
          have : j < q + 1 := Finset.mem_range.mp hj
          omega
        rw [hβ0, zero_pow hjq', mul_zero])]
      simp only [Nat.sub_self, pow_zero, mul_one]
      exact pow_ne_zero _ (pow_ne_zero _ hA)
    ·
      have hαβ : α = β := by
        have h1 : π a * π b * (α - β) = 0 := by
          have e1 : π a ^ q = π a * α := by
            rw [hα, ← pow_succ']; congr 1; omega
          have e2 : π b ^ q = π b * β := by
            rw [hβ, ← pow_succ']; congr 1; omega
          have := hdir'
          rw [e1, e2] at this
          linear_combination this
        rcases mul_eq_zero.mp h1 with h2 | h2
        · rcases mul_eq_zero.mp h2 with h3 | h3
          · exact absurd h3 hA
          · exact absurd h3 hB
        · exact sub_eq_zero.mp h2
      have hterm : ∀ i ∈ Finset.range (q + 1), α ^ i * β ^ (q - i) = α ^ q := by
        intro i hi
        have : i ≤ q := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
        rw [← hαβ, ← pow_add]; congr 1; omega
      rw [Finset.sum_congr rfl hterm, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
      have : ((q + 1 : ℕ) : k) = 1 := by push_cast; rw [hqk, zero_add]
      rw [this, one_mul]
      exact pow_ne_zero _ (by rw [hα]; exact pow_ne_zero _ hA)

end S_DrinfeldCurve_LocalChart_isUnit_sum_pow_mul_pow_of_pow_mul_sub_mul_pow_mem_maximalIdeal
end P2MW

-- merged from Theorems/Thm_DrinfeldCurve_LocalChart_isUnit_sum_pow_mul_pow_of_pow_mul_sub_mul_pow_mem_maximalIdeal.lean
section
set_option autoImplicit false

open IsLocalRing

theorem DrinfeldCurve.LocalChart.isUnit_sum_pow_mul_pow_of_pow_mul_sub_mul_pow_mem_maximalIdeal
    (q : ℕ) [Fact q.Prime] (W : Type) [CommRing W] [IsLocalRing W] (hqW : (q : W) ∈ maximalIdeal W)
    (a b : W) (hab : a ∉ maximalIdeal W ∨ b ∉ maximalIdeal W)
    (hdir : a ^ q * b - a * b ^ q ∈ maximalIdeal W) :
    IsUnit (∑ i ∈ Finset.range (q + 1), a ^ ((q - 1) * i) * b ^ ((q - 1) * (q - i))) := by p2m_exact_reverting @_root_.P2MW.S_DrinfeldCurve_LocalChart_isUnit_sum_pow_mul_pow_of_pow_mul_sub_mul_pow_mem_maximalIdeal.solution

end
