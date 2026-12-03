import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.Smooth.Field
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_Hom_preimage_smoothLocus_le_of_isPullback

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Hom_preimage_smoothLocus_le_of_isPullback.AlgebraicGeometry"

universe u

set_option maxHeartbeats 800000

namespace AlgebraicGeometry p2m_export "AlgebraicGeometry" "Scheme.Hom.preimage_smoothLocus_eq Scheme.Hom Scheme.Hom.smoothLocus_eq_top_iff isPullback_morphismRestrict Scheme Smooth Scheme.Opens LocallyOfFinitePresentation Scheme.Opens.ι_preimage_self" namespace Scheme p2m_export "AlgebraicGeometry.Scheme" "Hom.preimage_smoothLocus_eq Hom Hom.smoothLocus_eq_top_iff Opens Opens.ι_preimage_self" namespace Hom p2m_export "AlgebraicGeometry.Scheme.Hom" "preimage_smoothLocus_eq smoothLocus_eq_top_iff smoothLocus" end AlgebraicGeometry.Scheme.Hom
p2m_open_scoped "AlgebraicGeometry AlgebraicGeometry.Scheme AlgebraicGeometry.Scheme.Hom" in

theorem AlgebraicGeometry.Scheme.Hom.preimage_smoothLocus_le_of_isPullback
    {X Y X' Y' : Scheme.{u}} {f : X ⟶ Y} {f' : X' ⟶ Y'} {g : Y' ⟶ Y} {g' : X' ⟶ X}
    (h : IsPullback g' f' f g) [LocallyOfFinitePresentation f] [LocallyOfFinitePresentation f'] :
    g' ⁻¹ᵁ f.smoothLocus ≤ f'.smoothLocus := by
  intro x' hx'

  set U : X.Opens := f.smoothLocus with hUdef
  haveI : LocallyOfFinitePresentation (U.ι ≫ f) := inferInstance
  have hU : Smooth (U.ι ≫ f) := by
    rw [← Scheme.Hom.smoothLocus_eq_top_iff, ← Scheme.Hom.preimage_smoothLocus_eq U.ι f]
    exact Scheme.Opens.ι_preimage_self U

  have sq : IsPullback (g' ∣_ U) ((g' ⁻¹ᵁ U).ι ≫ f') (U.ι ≫ f) g :=
    (isPullback_morphismRestrict g' U).paste_vert h
  haveI : LocallyOfFinitePresentation ((g' ⁻¹ᵁ U).ι ≫ f') := inferInstance
  have hU' : Smooth ((g' ⁻¹ᵁ U).ι ≫ f') := MorphismProperty.of_isPullback (P := @Smooth) sq hU

  have htop : (g' ⁻¹ᵁ U).ι ⁻¹ᵁ f'.smoothLocus = ⊤ := by
    rw [Scheme.Hom.preimage_smoothLocus_eq (g' ⁻¹ᵁ U).ι f', Scheme.Hom.smoothLocus_eq_top_iff]
    exact hU'
  have hmem : (⟨x', hx'⟩ : ↥(g' ⁻¹ᵁ U)) ∈ (g' ⁻¹ᵁ U).ι ⁻¹ᵁ f'.smoothLocus := by
    rw [htop]; trivial
  exact hmem

theorem solution
    {X Y X' Y' : Scheme.{u}} {f : X ⟶ Y} {f' : X' ⟶ Y'} {g : Y' ⟶ Y} {g' : X' ⟶ X}
    (h : IsPullback g' f' f g) [LocallyOfFinitePresentation f] [LocallyOfFinitePresentation f'] :
    g' ⁻¹ᵁ f.smoothLocus ≤ f'.smoothLocus :=
  AlgebraicGeometry.Scheme.Hom.preimage_smoothLocus_le_of_isPullback h

end S_AlgebraicGeometry_Scheme_Hom_preimage_smoothLocus_le_of_isPullback
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Hom_preimage_smoothLocus_le_of_isPullback.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.Scheme.Hom.preimage_smoothLocus_le_of_isPullback
    {X Y X' Y' : Scheme.{u}} {f : X ⟶ Y} {f' : X' ⟶ Y'} {g : Y' ⟶ Y} {g' : X' ⟶ X}
    (h : IsPullback g' f' f g) [LocallyOfFinitePresentation f] [LocallyOfFinitePresentation f'] :
    g' ⁻¹ᵁ f.smoothLocus ≤ f'.smoothLocus := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Hom_preimage_smoothLocus_le_of_isPullback.solution

end
