import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_map_algebraMap_localizationAtPrime_eq_span_of_le_span_sup_mul

set_option autoImplicit false

universe u v

theorem solution
    {P : Type u} [CommRing P] [IsNoetherianRing P] (J : Ideal P) (𝔫 : Ideal P) [𝔫.IsPrime]
    {ι : Type v} (h : ι → P) (hh : ∀ i, h i ∈ J)
    (hle : J ≤ Ideal.span (Set.range h) ⊔ 𝔫 * J) :
    Ideal.map (algebraMap P (Localization.AtPrime 𝔫)) J =
      Ideal.span (Set.range fun i => algebraMap P (Localization.AtPrime 𝔫) (h i)) := by
  classical
  set S := Localization.AtPrime 𝔫 with hS
  set M : Ideal S := J.map (algebraMap P S) with hM
  set N : Ideal S := Ideal.span (Set.range fun i => algebraMap P S (h i)) with hN
  have hNeq : N = (Ideal.span (Set.range h)).map (algebraMap P S) := by
    rw [Ideal.map_span, ← Set.range_comp]; rfl
  have hNM : N ≤ M := by
    rw [hNeq]
    exact Ideal.map_mono (Ideal.span_le.2 (Set.range_subset_iff.2 hh))
  refine le_antisymm ?_ hNM

  have hMfg : M.FG := IsNoetherian.noetherian M
  refine Submodule.le_of_le_smul_of_le_jacobson_bot hMfg (IsLocalRing.maximalIdeal_le_jacobson ⊥) ?_

  have h1 : M ≤ (Ideal.span (Set.range h) ⊔ 𝔫 * J).map (algebraMap P S) := Ideal.map_mono hle
  refine h1.trans ?_
  rw [Ideal.map_sup, Ideal.map_mul, ← hNeq]
  refine sup_le le_sup_left (le_sup_right.trans' ?_)
  rw [Ideal.smul_eq_mul]
  refine Ideal.mul_mono_left ?_
  exact (Localization.AtPrime.map_eq_maximalIdeal (I := 𝔫)).le

end S_Ideal_map_algebraMap_localizationAtPrime_eq_span_of_le_span_sup_mul
end P2MW

-- merged from Theorems/Thm_Ideal_map_algebraMap_localizationAtPrime_eq_span_of_le_span_sup_mul.lean
section
set_option autoImplicit false

universe u v

theorem Ideal.map_algebraMap_localizationAtPrime_eq_span_of_le_span_sup_mul
    {P : Type u} [CommRing P] [IsNoetherianRing P] (J : Ideal P) (𝔫 : Ideal P) [𝔫.IsPrime]
    {ι : Type v} (h : ι → P) (hh : ∀ i, h i ∈ J)
    (hle : J ≤ Ideal.span (Set.range h) ⊔ 𝔫 * J) :
    Ideal.map (algebraMap P (Localization.AtPrime 𝔫)) J =
      Ideal.span (Set.range fun i => algebraMap P (Localization.AtPrime 𝔫) (h i)) := by p2m_exact_reverting @_root_.P2MW.S_Ideal_map_algebraMap_localizationAtPrime_eq_span_of_le_span_sup_mul.solution

end
