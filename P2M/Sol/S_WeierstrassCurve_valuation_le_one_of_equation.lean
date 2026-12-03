import Mathlib.AlgebraicGeometry.EllipticCurve.Reduction
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import P2M.Util
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.WithZero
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent

namespace P2MW.S_WeierstrassCurve_valuation_le_one_of_equation

set_option autoImplicit false

open WeierstrassCurve IsDiscreteValuationRing IsLocalRing IsDedekindDomain.HeightOneSpectrum

namespace YIntegral

theorem valuation_y_le_one (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K] (W : WeierstrassCurve K) [W.IsIntegral R] {x y : K} (hE : W.toAffine.Equation x y)
    (hx : valuation K (IsDiscreteValuationRing.maximalIdeal R) x ≤ 1) :
    valuation K (IsDiscreteValuationRing.maximalIdeal R) y ≤ 1 := by
  by_contra hy
  rw [not_le] at hy
  rw [Affine.equation_iff] at hE
  have ha₁ : valuation K (IsDiscreteValuationRing.maximalIdeal R) W.a₁ ≤ 1 := by
    rw [← integralModel_a₁_eq R W]; exact valuation_le_one (IsDiscreteValuationRing.maximalIdeal R) _
  have ha₂ : valuation K (IsDiscreteValuationRing.maximalIdeal R) W.a₂ ≤ 1 := by
    rw [← integralModel_a₂_eq R W]; exact valuation_le_one (IsDiscreteValuationRing.maximalIdeal R) _
  have ha₃ : valuation K (IsDiscreteValuationRing.maximalIdeal R) W.a₃ ≤ 1 := by
    rw [← integralModel_a₃_eq R W]; exact valuation_le_one (IsDiscreteValuationRing.maximalIdeal R) _
  have ha₄ : valuation K (IsDiscreteValuationRing.maximalIdeal R) W.a₄ ≤ 1 := by
    rw [← integralModel_a₄_eq R W]; exact valuation_le_one (IsDiscreteValuationRing.maximalIdeal R) _
  have ha₆ : valuation K (IsDiscreteValuationRing.maximalIdeal R) W.a₆ ≤ 1 := by
    rw [← integralModel_a₆_eq R W]; exact valuation_le_one (IsDiscreteValuationRing.maximalIdeal R) _
  have hy0 : valuation K (IsDiscreteValuationRing.maximalIdeal R) y ≠ 0 := (zero_lt_one.trans hy).ne'
  have h2 : valuation K (IsDiscreteValuationRing.maximalIdeal R) y < valuation K (IsDiscreteValuationRing.maximalIdeal R) (y ^ 2) := by
    rw [map_pow, pow_two]
    calc valuation K (IsDiscreteValuationRing.maximalIdeal R) y
        = valuation K (IsDiscreteValuationRing.maximalIdeal R) y * 1 := (mul_one _).symm
      _ < valuation K (IsDiscreteValuationRing.maximalIdeal R) y * valuation K (IsDiscreteValuationRing.maximalIdeal R) y :=
          mul_lt_mul_of_pos_left hy (zero_lt_iff.2 hy0)
  have hxy : valuation K (IsDiscreteValuationRing.maximalIdeal R) (W.a₁ * x * y) ≤ valuation K (IsDiscreteValuationRing.maximalIdeal R) y := by
    rw [map_mul, map_mul]
    calc valuation K (IsDiscreteValuationRing.maximalIdeal R) W.a₁ * valuation K (IsDiscreteValuationRing.maximalIdeal R) x
          * valuation K (IsDiscreteValuationRing.maximalIdeal R) y
        ≤ 1 * 1 * valuation K (IsDiscreteValuationRing.maximalIdeal R) y :=
          mul_le_mul' (mul_le_mul' ha₁ hx) le_rfl
      _ = valuation K (IsDiscreteValuationRing.maximalIdeal R) y := by rw [one_mul, one_mul]
  have ha₃y : valuation K (IsDiscreteValuationRing.maximalIdeal R) (W.a₃ * y) ≤ valuation K (IsDiscreteValuationRing.maximalIdeal R) y := by
    rw [map_mul]
    calc valuation K (IsDiscreteValuationRing.maximalIdeal R) W.a₃ * valuation K (IsDiscreteValuationRing.maximalIdeal R) y
        ≤ 1 * valuation K (IsDiscreteValuationRing.maximalIdeal R) y := mul_le_mul' ha₃ le_rfl
      _ = valuation K (IsDiscreteValuationRing.maximalIdeal R) y := one_mul _
  have e1 : valuation K (IsDiscreteValuationRing.maximalIdeal R) (y ^ 2 + W.a₁ * x * y)
      = valuation K (IsDiscreteValuationRing.maximalIdeal R) (y ^ 2) :=
    Valuation.map_add_eq_of_lt_left _ (lt_of_le_of_lt hxy h2)
  have e2 : valuation K (IsDiscreteValuationRing.maximalIdeal R) (y ^ 2 + W.a₁ * x * y + W.a₃ * y)
      = valuation K (IsDiscreteValuationRing.maximalIdeal R) (y ^ 2) := by
    rw [Valuation.map_add_eq_of_lt_left _ (by rw [e1]; exact lt_of_le_of_lt ha₃y h2), e1]
  have hR : valuation K (IsDiscreteValuationRing.maximalIdeal R) (x ^ 3 + W.a₂ * x ^ 2 + W.a₄ * x + W.a₆) ≤ 1 := by
    have hx3 : valuation K (IsDiscreteValuationRing.maximalIdeal R) (x ^ 3) ≤ 1 := by
      rw [map_pow]; exact pow_le_one' hx 3
    have hax2 : valuation K (IsDiscreteValuationRing.maximalIdeal R) (W.a₂ * x ^ 2) ≤ 1 := by
      rw [map_mul, map_pow]; exact mul_le_one' ha₂ (pow_le_one' hx 2)
    have hax : valuation K (IsDiscreteValuationRing.maximalIdeal R) (W.a₄ * x) ≤ 1 := by
      rw [map_mul]; exact mul_le_one' ha₄ hx
    exact Valuation.map_add_le _
      (Valuation.map_add_le _ (Valuation.map_add_le _ hx3 hax2) hax) ha₆
  rw [hE] at e2
  exact absurd (hy.trans (h2.trans_le (e2 ▸ hR))) (lt_irrefl 1)

end YIntegral

theorem solution
    (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    (W : WeierstrassCurve K) [W.IsIntegral R] {x y : K} (h : W.toAffine.Equation x y)
    (hx : IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) x ≤ 1) :
    IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) y ≤ 1 :=
  YIntegral.valuation_y_le_one R W h hx

end S_WeierstrassCurve_valuation_le_one_of_equation
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_valuation_le_one_of_equation.lean
section
theorem WeierstrassCurve.valuation_le_one_of_equation
    (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    (W : WeierstrassCurve K) [W.IsIntegral R] {x y : K} (h : W.toAffine.Equation x y)
    (hx : IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) x ≤ 1) :
    IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) y ≤ 1 := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_valuation_le_one_of_equation.solution

end
