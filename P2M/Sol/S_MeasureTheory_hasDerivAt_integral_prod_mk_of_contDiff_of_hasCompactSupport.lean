import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sheaves.Presheaf
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.MetricSpace.Bilipschitz
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Sheaves.Init
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_hasDerivAt_integral_prod_mk_of_contDiff_of_hasCompactSupport

set_option autoImplicit false

open MeasureTheory

theorem solution
    {n : ℕ} (Φ : ℝ × (Fin n → ℝ) → ℂ) (hΦ : ContDiff ℝ (⊤ : ℕ∞) Φ) (hΦc : HasCompactSupport Φ) :
    ContDiff ℝ (⊤ : ℕ∞) (fun p : ℝ × (Fin n → ℝ) => deriv (fun t : ℝ => Φ (t, p.2)) p.1) ∧
    HasCompactSupport (fun p : ℝ × (Fin n → ℝ) => deriv (fun t : ℝ => Φ (t, p.2)) p.1) ∧
    ∀ x : ℝ, HasDerivAt (fun x : ℝ => ∫ y : Fin n → ℝ, Φ (x, y))
      (∫ y : Fin n → ℝ, deriv (fun t : ℝ => Φ (t, y)) x) x := by

  set v : ℝ × (Fin n → ℝ) := ((1 : ℝ), (0 : Fin n → ℝ)) with hv
  have hslice : ∀ (x : ℝ) (y : Fin n → ℝ),
      HasDerivAt (fun t : ℝ => Φ (t, y)) (fderiv ℝ Φ (x, y) v) x := by
    intro x y
    have h1 : HasFDerivAt Φ (fderiv ℝ Φ (x, y)) (x, y) :=
      ((hΦ.differentiable (by simp)) (x, y)).hasFDerivAt
    have h2 : HasDerivAt (fun t : ℝ => ((t, y) : ℝ × (Fin n → ℝ))) v x :=
      (hasDerivAt_id x).prodMk (hasDerivAt_const x y)
    exact h1.comp_hasDerivAt x h2
  have hkey : (fun p : ℝ × (Fin n → ℝ) => deriv (fun t : ℝ => Φ (t, p.2)) p.1) =
      fun p => fderiv ℝ Φ p v := by
    funext p
    exact (hslice p.1 p.2).deriv
  have hΦ'c : ContDiff ℝ (⊤ : ℕ∞) (fun p : ℝ × (Fin n → ℝ) => fderiv ℝ Φ p v) :=
    (hΦ.fderiv_right (m := (⊤ : ℕ∞)) (by simp)).clm_apply contDiff_const
  have hΦ's : HasCompactSupport (fun p : ℝ × (Fin n → ℝ) => fderiv ℝ Φ p v) := HasCompactSupport.fderiv_apply (𝕜 := ℝ) hΦc v
  refine ⟨by rw [hkey]; exact hΦ'c, by rw [hkey]; exact hΦ's, fun x₀ => ?_⟩

  have hint : (fun y : Fin n → ℝ => deriv (fun t : ℝ => Φ (t, y)) x₀) = fun y => fderiv ℝ Φ (x₀, y) v :=
    funext fun y => (hslice x₀ y).deriv
  rw [hint]
  obtain ⟨C, hC⟩ := hΦ'c.continuous.bounded_above_of_compact_support hΦ's
  set K : Set (Fin n → ℝ) := Prod.snd '' tsupport (fun p : ℝ × (Fin n → ℝ) => fderiv ℝ Φ p v) with hK
  have hKc : IsCompact K := hΦ's.image continuous_snd
  set K₀ : Set (Fin n → ℝ) := Prod.snd '' tsupport Φ with hK₀
  have hK₀c : IsCompact K₀ := hΦc.image continuous_snd
  have hout : ∀ (x : ℝ) (y : Fin n → ℝ), y ∉ K → fderiv ℝ Φ (x, y) v = 0 := by
    intro x y hy
    by_contra hne
    exact hy ⟨(x, y), subset_tsupport _ hne, rfl⟩
  have hout₀ : ∀ (x : ℝ) (y : Fin n → ℝ), y ∉ K₀ → Φ (x, y) = 0 := by
    intro x y hy
    by_contra hne
    exact hy ⟨(x, y), subset_tsupport _ hne, rfl⟩
  have hcont : ∀ x : ℝ, Continuous fun y : Fin n → ℝ => Φ (x, y) := fun x =>
    hΦ.continuous.comp (continuous_const.prodMk continuous_id)
  have hcont' : ∀ x : ℝ, Continuous fun y : Fin n → ℝ => fderiv ℝ Φ (x, y) v := fun x =>
    hΦ'c.continuous.comp (continuous_const.prodMk continuous_id)
  have hres := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := (volume : Measure (Fin n → ℝ)))
    (F := fun (x : ℝ) (y : Fin n → ℝ) => Φ (x, y)) (F' := fun (x : ℝ) (y : Fin n → ℝ) => fderiv ℝ Φ (x, y) v)
    (x₀ := x₀) (s := Set.univ) (bound := K.indicator fun _ => C) Filter.univ_mem
    (Filter.Eventually.of_forall fun x => (hcont x).aestronglyMeasurable)
    ((hcont x₀).integrable_of_hasCompactSupport (HasCompactSupport.intro hK₀c fun y hy => hout₀ x₀ y hy))
    (hcont' x₀).aestronglyMeasurable
    (ae_of_all _ fun y x _ => by
      show ‖fderiv ℝ Φ (x, y) v‖ ≤ K.indicator (fun _ => C) y
      by_cases hy : y ∈ K
      · rw [Set.indicator_of_mem hy]; exact hC (x, y)
      · rw [Set.indicator_of_notMem hy, hout x y hy, norm_zero])
    ((integrable_indicator_iff hKc.measurableSet).mpr (integrableOn_const (hKc.measure_lt_top).ne))
    (ae_of_all _ fun y x _ => hslice x y)
  exact hres.2

end S_MeasureTheory_hasDerivAt_integral_prod_mk_of_contDiff_of_hasCompactSupport
end P2MW

-- merged from Theorems/Thm_MeasureTheory_hasDerivAt_integral_prod_mk_of_contDiff_of_hasCompactSupport.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.hasDerivAt_integral_prod_mk_of_contDiff_of_hasCompactSupport
    {n : ℕ} (Φ : ℝ × (Fin n → ℝ) → ℂ) (hΦ : ContDiff ℝ (⊤ : ℕ∞) Φ) (hΦc : HasCompactSupport Φ) :
    ContDiff ℝ (⊤ : ℕ∞) (fun p : ℝ × (Fin n → ℝ) => deriv (fun t : ℝ => Φ (t, p.2)) p.1) ∧
    HasCompactSupport (fun p : ℝ × (Fin n → ℝ) => deriv (fun t : ℝ => Φ (t, p.2)) p.1) ∧
    ∀ x : ℝ, HasDerivAt (fun x : ℝ => ∫ y : Fin n → ℝ, Φ (x, y))
      (∫ y : Fin n → ℝ, deriv (fun t : ℝ => Φ (t, y)) x) x := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_hasDerivAt_integral_prod_mk_of_contDiff_of_hasCompactSupport.solution

end
