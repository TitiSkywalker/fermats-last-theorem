import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.InnerProductSpace.Affine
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
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
import P2M.Util
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_smooth_toBase_iff_smooth_chartAlgFin_and_chartAlgInf

set_option autoImplicit false

noncomputable section

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve P2MW.S_AlgebraicCurve_TwoChartIntegralModel_smooth_toBase_iff_smooth_chartAlgFin_and_chartAlgInf.AlgebraicCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "TwoChartIntegralModel.chartAlgFin TwoChartIntegralModel.chartAlgInf TwoChartIntegralModel TwoChartIntegralModel.isOpenImmersion_ιFin TwoChartIntegralModel.isOpenImmersion_ιInf TwoChartIntegralModel.toBase"
namespace TwoChartIntegralModel
p2m_export "AlgebraicCurve.TwoChartIntegralModel" "chartAlgFin chartAlgInf XFin XInf ιFin ιInf isOpenImmersion_ιFin isOpenImmersion_ιInf toBase ιFin_toBase ιInf_toBase mem_range_ιFin_or_mem_range_ιInf"
namespace SmoothChartsAux
p2m_open "AlgebraicCurve.TwoChartIntegralModel AlgebraicCurve"

variable (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]

def openCover₂ : (AlgebraicCurve.TwoChartIntegralModel R F j).OpenCover :=
  Scheme.Cover.mkOfCovers Bool (fun b => bif b then XFin R F j else XInf R F j)
    (fun b => match b with
      | true => ιFin R F j
      | false => ιInf R F j)
    (by
      intro x
      rcases mem_range_ιFin_or_mem_range_ιInf R F j x with ⟨y, hy⟩ | ⟨y, hy⟩
      · exact ⟨true, y, hy⟩
      · exact ⟨false, y, hy⟩)
    (by
      rintro (_ | _)
      · exact TwoChartIntegralModel.isOpenImmersion_ιInf R F j
      · exact TwoChartIntegralModel.isOpenImmersion_ιFin R F j)

theorem smooth_spec_algebraMap_iff (A : Type u) [CommRing A] [Algebra R A] :
    Smooth (Spec.map (CommRingCat.ofHom (algebraMap R A))) ↔ Algebra.Smooth R A := by
  rw [HasRingHomProperty.Spec_iff (P := @Smooth), CommRingCat.hom_ofHom, RingHom.smooth_algebraMap]

end AlgebraicCurve.TwoChartIntegralModel.SmoothChartsAux

open _root_.AlgebraicCurve.TwoChartIntegralModel _root_.P2MW.S_AlgebraicCurve_TwoChartIntegralModel_smooth_toBase_iff_smooth_chartAlgFin_and_chartAlgInf.AlgebraicCurve.TwoChartIntegralModel AlgebraicCurve.TwoChartIntegralModel.SmoothChartsAux in
theorem solution
    (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)] :
    Smooth (TwoChartIntegralModel.toBase R F j) ↔
      Algebra.Smooth R ↥(TwoChartIntegralModel.chartAlgFin R F j) ∧
        Algebra.Smooth R ↥(TwoChartIntegralModel.chartAlgInf R F j) := by
  constructor
  · intro h
    have h1 : Smooth (ιFin R F j ≫ toBase R F j) := inferInstance
    have h2 : Smooth (ιInf R F j ≫ toBase R F j) := inferInstance
    rw [ιFin_toBase, smooth_spec_algebraMap_iff] at h1
    rw [ιInf_toBase, smooth_spec_algebraMap_iff] at h2
    exact ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩
    refine IsZariskiLocalAtSource.of_openCover (P := @Smooth) (openCover₂ R F j) ?_
    rintro (_ | _)
    · change Smooth (ιInf R F j ≫ toBase R F j)
      rw [ιInf_toBase, smooth_spec_algebraMap_iff]
      exact h2
    · change Smooth (ιFin R F j ≫ toBase R F j)
      rw [ιFin_toBase, smooth_spec_algebraMap_iff]
      exact h1

end
