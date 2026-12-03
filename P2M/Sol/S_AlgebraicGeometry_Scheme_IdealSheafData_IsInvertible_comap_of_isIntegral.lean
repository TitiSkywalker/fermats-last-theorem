import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.IdealSheaf.Functorial
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_RelCartier
import P2M.Sol.S_AlgebraicGeometry_Scheme_IdealSheafData_ideal_comap_of_le
namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_IsInvertible_comap_of_isIntegral

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

theorem solution
    {X Y : Scheme.{u}} [IsIntegral X] {I : Y.IdealSheafData} (hI : I.IsInvertible) (g : X ⟶ Y)
    (h : ((I.comap g).support : Set X) ≠ Set.univ) : (I.comap g).IsInvertible := by
  intro x
  obtain ⟨U, f, hxf, a, ha, hIa⟩ := hI (g.base x)
  obtain ⟨_, ⟨V, hV, rfl⟩, hxV, hVle⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open
    (show x ∈ (g ⁻¹ᵁ Y.basicOpen f : X.Opens) from hxf) (g ⁻¹ᵁ Y.basicOpen f).isOpen
  let V' : X.affineOpens := ⟨V, hV⟩
  have hx1 : x ∈ X.basicOpen (1 : Γ(X, V')) := by simpa using hxV
  refine ⟨V', 1, hx1, ?_⟩
  have hVle' : (V' : X.Opens) ≤ g ⁻¹ᵁ (Y.affineBasicOpen f : Y.Opens) := hVle
  have hle : (X.affineBasicOpen (1 : Γ(X, V')) : X.Opens) ≤ g ⁻¹ᵁ (Y.affineBasicOpen f : Y.Opens) :=
    (X.basicOpen_le (1 : Γ(X, V'))).trans hVle'
  have key := Scheme.IdealSheafData.ideal_comap_of_le I g (Y.affineBasicOpen f)
    (X.affineBasicOpen (1 : Γ(X, V'))) hle
  rw [hIa, Ideal.map_span, Set.image_singleton] at key
  set b : Γ(X, (X.affineBasicOpen (1 : Γ(X, V')) : X.Opens)) := (g.appLE _ _ hle).hom a with hb
  refine ⟨b, ?_, key⟩

  haveI : Nonempty (X.affineBasicOpen (1 : Γ(X, V')) : X.Opens) := ⟨⟨x, hx1⟩⟩
  refine mem_nonZeroDivisors_of_ne_zero fun hb0 => h ?_

  have hsub : ((X.affineBasicOpen (1 : Γ(X, V')) : X.Opens) : Set X) ⊆ (I.comap g).support := by
    intro y hy
    rw [SetLike.mem_coe, Scheme.IdealSheafData.mem_support_iff_of_mem (U := X.affineBasicOpen (1 : Γ(X, V'))) hy, key,
      hb0, Scheme.mem_zeroLocus_iff]
    intro c hc
    rw [SetLike.mem_coe, Ideal.span_singleton_eq_bot.mpr rfl, Ideal.mem_bot] at hc
    subst hc
    rw [Scheme.basicOpen_zero]
    exact fun h => h
  have hdense : Dense (((X.affineBasicOpen (1 : Γ(X, V')) : X.Opens) : Set X)) :=
    (X.affineBasicOpen (1 : Γ(X, V'))).1.isOpen.dense ⟨x, hx1⟩
  refine Set.eq_univ_of_univ_subset ?_
  rw [← dense_iff_closure_eq.mp hdense]
  exact closure_minimal hsub (I.comap g).support.isClosed
