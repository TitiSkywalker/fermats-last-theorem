import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Polynomial.GaussNorm
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.GaussNorm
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

namespace P2MW.S_Polynomial_log_abv_eval_eq_log_gaussNorm_add_sum

set_option autoImplicit false

open Polynomial

private theorem gaussNorm_one_X_sub_C_aux {K : Type*} [Field K] (v : AbsoluteValue K ℝ)
    (hv : IsNonarchimedean v) (a : K) :
    (X - C a).gaussNorm v 1 = max 1 (v a) := by
  have hc1 : (X - C a : K[X]).coeff 1 = 1 := by
    rw [coeff_sub, coeff_X_one, coeff_C_succ, sub_zero]
  have hc0 : (X - C a : K[X]).coeff 0 = -a := by
    rw [coeff_sub, coeff_X_zero, coeff_C_zero, zero_sub]
  apply le_antisymm
  · have h := isNonarchimedean_gaussNorm v hv zero_le_one (X : K[X]) (-C a)
    rw [sub_eq_add_neg]
    refine h.trans (le_of_eq ?_)
    rw [← C_neg, gaussNorm_C, ← monomial_one_one_eq_X, gaussNorm_monomial]
    simp
  · apply max_le
    · have h := (X - C a).le_gaussNorm v zero_le_one 1
      rwa [hc1, map_one, one_pow, mul_one] at h
    · have h := (X - C a).le_gaussNorm v zero_le_one 0
      rwa [hc0, AbsoluteValue.map_neg, pow_zero, mul_one] at h

private theorem gaussNorm_one_multiset_prod_aux {K : Type*} [Field K] (v : AbsoluteValue K ℝ)
    (hv : IsNonarchimedean v) (s : Multiset K[X]) :
    s.prod.gaussNorm v 1 = (s.map fun q => q.gaussNorm v 1).prod := by
  induction s using Multiset.induction_on with
  | empty =>
    rw [Multiset.map_zero, Multiset.prod_zero, Multiset.prod_zero, ← C_1, gaussNorm_C, map_one]
  | cons q s ih =>
    rw [Multiset.prod_cons, Multiset.map_cons, Multiset.prod_cons, gaussNorm_mul hv one_pos, ih]

private theorem abv_eval_eq_gaussNorm_mul_prod_aux {K : Type*} [Field K] [IsAlgClosed K]
    (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) (p : K[X]) {z : K} (hz : v z ≤ 1) :
    v (p.eval z)
      = p.gaussNorm v 1 * ((p.roots.filter fun a => v a ≤ 1).map fun a => v (z - a)).prod := by
  have hout : ∀ a : K, ¬ v a ≤ 1 → v (z - a) = max 1 (v a) := by
    intro a ha'
    have ha := not_le.mp ha'
    have hne : v z ≠ v (-a) := by
      rw [AbsoluteValue.map_neg]
      exact (hz.trans_lt ha).ne
    rw [sub_eq_add_neg, hv.add_eq_max_of_ne hne, AbsoluteValue.map_neg,
      max_eq_right (hz.trans ha.le), max_eq_right ha.le]
  have hin : ∀ a : K, v a ≤ 1 → max 1 (v a) = 1 := fun a ha => max_eq_left ha
  have key : ∀ s : Multiset K, (s.map fun a => v (z - a)).prod
      = (s.map fun a => max 1 (v a)).prod
        * ((s.filter fun a => v a ≤ 1).map fun a => v (z - a)).prod := by
    intro s
    induction s using Multiset.induction_on with
    | empty => simp
    | cons a s ih =>
      by_cases ha : v a ≤ 1
      · rw [Multiset.filter_cons_of_pos (p := fun a => v a ≤ 1) s ha]
        simp only [Multiset.map_cons, Multiset.prod_cons, ih, hin a ha]
        ring
      · rw [Multiset.filter_cons_of_neg (p := fun a => v a ≤ 1) s ha]
        simp only [Multiset.map_cons, Multiset.prod_cons, ih, hout a ha]
        ring
  have hp := (IsAlgClosed.splits p).eq_prod_roots
  have h1 : v (p.eval z) = v p.leadingCoeff * (p.roots.map fun a => v (z - a)).prod := by
    conv_lhs => rw [hp]
    rw [eval_mul, eval_C, eval_multiset_prod, map_mul, map_multiset_prod, Multiset.map_map,
      Multiset.map_map]
    congr 1
    apply congrArg
    apply Multiset.map_congr rfl
    intro a _
    simp
  have h2 : p.gaussNorm v 1 = v p.leadingCoeff * (p.roots.map fun a => max 1 (v a)).prod := by
    conv_lhs => rw [hp]
    rw [gaussNorm_mul hv one_pos, gaussNorm_C, gaussNorm_one_multiset_prod_aux v hv,
      Multiset.map_map]
    congr 1
    apply congrArg
    apply Multiset.map_congr rfl
    intro a _
    simp [gaussNorm_one_X_sub_C_aux v hv]
  rw [h1, h2, key p.roots, mul_assoc]

theorem solution {K : Type*} [Field K] [IsAlgClosed K]
    (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) (p : K[X]) (hp : p ≠ 0)
    {z : K} (hz : v z ≤ 1) (hpz : p.eval z ≠ 0) :
    Real.log (v (p.eval z)) = Real.log (p.gaussNorm v 1)
      + ((p.roots.filter fun a => v a ≤ 1).map fun a => Real.log (v (z - a))).sum := by
  have hne : ∀ a ∈ (p.roots.filter fun a => v a ≤ 1), v (z - a) ≠ 0 := by
    intro a ha h
    have hr : p.eval a = 0 := (mem_roots hp).mp (Multiset.mem_filter.mp ha).1
    rw [AbsoluteValue.eq_zero, sub_eq_zero] at h
    subst h
    exact hpz hr
  have hgN : p.gaussNorm v 1 ≠ 0 :=
    (gaussNorm_eq_zero_iff v p (fun x hx => (AbsoluteValue.eq_zero v).mp hx) one_pos).not.mpr hp
  have hall : ∀ x ∈ ((p.roots.filter fun a => v a ≤ 1).map fun a => v (z - a)), x ≠ 0 := by
    intro x hx
    obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hx
    exact hne a ha
  have hprod : ((p.roots.filter fun a => v a ≤ 1).map fun a => v (z - a)).prod ≠ 0 :=
    Multiset.prod_ne_zero fun h0 => hall 0 h0 rfl
  rw [abv_eval_eq_gaussNorm_mul_prod_aux v hv p hz, Real.log_mul hgN hprod,
    Real.log_multiset_prod hall, Multiset.map_map]
  rfl

end S_Polynomial_log_abv_eval_eq_log_gaussNorm_add_sum
end P2MW

-- merged from Theorems/Thm_Polynomial_log_abv_eval_eq_log_gaussNorm_add_sum.lean
section
set_option autoImplicit false

open Polynomial

theorem Polynomial.log_abv_eval_eq_log_gaussNorm_add_sum {K : Type*} [Field K] [IsAlgClosed K]
    (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) (p : K[X]) (hp : p ≠ 0)
    {z : K} (hz : v z ≤ 1) (hpz : p.eval z ≠ 0) :
    Real.log (v (p.eval z)) = Real.log (p.gaussNorm v 1)
      + ((p.roots.filter fun a => v a ≤ 1).map fun a => Real.log (v (z - a))).sum := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_log_abv_eval_eq_log_gaussNorm_add_sum.solution

end
