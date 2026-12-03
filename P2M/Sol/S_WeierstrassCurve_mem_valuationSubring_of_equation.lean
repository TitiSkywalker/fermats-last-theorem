import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import Mathlib.RingTheory.Valuation.ValuationSubring
import Mathlib.Algebra.Lie.Basic
import Mathlib.RingTheory.Artinian.Module
import Mathlib.Algebra.Algebra.Rat
import P2M.Util
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.FreeModule.Norm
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.ClassGroup.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent

namespace P2MW.S_WeierstrassCurve_mem_valuationSubring_of_equation

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine

namespace M4cP2
namespace G4

theorem baseChange_map_intCast_eq_map {K : Type*} [CommRing K] [Algebra ℚ K]
    (W : WeierstrassCurve ℤ) : (W.map (Int.castRingHom ℚ))⁄K = W.map (Int.castRingHom K) := by
  show (W.map (Int.castRingHom ℚ)).map (algebraMap ℚ K) = _
  rw [WeierstrassCurve.map_map]
  congr 1
  exact RingHom.ext_int _ _

theorem equation_baseChange_map_intCast_iff {K : Type*} [CommRing K] [Algebra ℚ K]
    (W : WeierstrassCurve ℤ) (x y : K) :
    ((W.map (Int.castRingHom ℚ))⁄K).toAffine.Equation x y ↔
      y ^ 2 + (W.a₁ : K) * x * y + (W.a₃ : K) * y
        = x ^ 3 + (W.a₂ : K) * x ^ 2 + (W.a₄ : K) * x + (W.a₆ : K) := by
  rw [baseChange_map_intCast_eq_map W, Affine.equation_iff]
  simp only [WeierstrassCurve.map_a₁, WeierstrassCurve.map_a₂, WeierstrassCurve.map_a₃,
    WeierstrassCurve.map_a₄, WeierstrassCurve.map_a₆, eq_intCast]

theorem mem_valuationSubring_of_equation {K : Type*} [Field K] [Algebra ℚ K]
    (W : WeierstrassCurve ℤ) (A : ValuationSubring K) {x y : K}
    (h : ((W.map (Int.castRingHom ℚ))⁄K).toAffine.Equation x y) (hx : x ∈ A) : y ∈ A := by
  have heqn := (equation_baseChange_map_intCast_iff W x y).mp h
  by_contra hy
  have hy1 : 1 < A.valuation y :=
    not_le.mp (fun hle => hy (A.mem_of_valuation_le_one y hle))
  have hy0 : y ≠ 0 := by
    rintro rfl
    exact hy A.zero_mem
  have hyi : A.valuation y⁻¹ < 1 := by
    rw [map_inv₀]
    exact inv_lt_one_of_one_lt₀ hy1
  set c : K := (W.a₁ : K) * x + (W.a₃ : K) with hc
  set d : K := x ^ 3 + (W.a₂ : K) * x ^ 2 + (W.a₄ : K) * x + (W.a₆ : K) with hd
  have hcA : c ∈ A := A.add_mem _ _ (A.mul_mem _ _ (intCast_mem A _) hx) (intCast_mem A _)
  have hdA : d ∈ A := by
    refine A.add_mem _ _ (A.add_mem _ _ (A.add_mem _ _ ?_ ?_) ?_) (intCast_mem A _)
    · exact A.pow_mem hx 3
    · exact A.mul_mem _ _ (intCast_mem A _) (A.pow_mem hx 2)
    · exact A.mul_mem _ _ (intCast_mem A _) hx
  have key : (1 : K) = d * y⁻¹ ^ 2 - c * y⁻¹ := by
    field_simp
    linear_combination heqn
  have hub : A.valuation (d * y⁻¹ ^ 2 - c * y⁻¹) < 1 := by
    refine lt_of_le_of_lt (A.valuation.map_sub _ _) (max_lt ?_ ?_)
    · rw [map_mul, map_pow]
      calc A.valuation d * A.valuation y⁻¹ ^ 2
          ≤ 1 * A.valuation y⁻¹ ^ 2 :=
            mul_le_mul' ((A.valuation_le_one_iff _).mpr hdA) le_rfl
        _ = A.valuation y⁻¹ * A.valuation y⁻¹ := by rw [one_mul, pow_two]
        _ ≤ 1 * A.valuation y⁻¹ := mul_le_mul' hyi.le le_rfl
        _ = A.valuation y⁻¹ := one_mul _
        _ < 1 := hyi
    · rw [map_mul]
      calc A.valuation c * A.valuation y⁻¹
          ≤ 1 * A.valuation y⁻¹ :=
            mul_le_mul' ((A.valuation_le_one_iff _).mpr hcA) le_rfl
        _ = A.valuation y⁻¹ := one_mul _
        _ < 1 := hyi
  rw [← key, _root_.map_one] at hub
  exact absurd hub (lt_irrefl 1)

end M4cP2.G4

theorem solution {K : Type*} [Field K] [Algebra ℚ K] (W : WeierstrassCurve ℤ) (A : ValuationSubring K) {x y : K} (h : ((W.map (Int.castRingHom ℚ))⁄K).toAffine.Equation x y) (hx : x ∈ A) : y ∈ A :=
  M4cP2.G4.mem_valuationSubring_of_equation W A h hx

end S_WeierstrassCurve_mem_valuationSubring_of_equation
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_mem_valuationSubring_of_equation.lean
section
open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem WeierstrassCurve.mem_valuationSubring_of_equation {K : Type*} [Field K] [Algebra ℚ K] (W : WeierstrassCurve ℤ) (A : ValuationSubring K) {x y : K} (h : ((W.map (Int.castRingHom ℚ))⁄K).toAffine.Equation x y) (hx : x ∈ A) : y ∈ A := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_mem_valuationSubring_of_equation.solution

end
