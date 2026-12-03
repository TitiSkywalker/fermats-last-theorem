import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.RingTheory.Valuation.ValuationSubring
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.Algebra.Algebra.Rat
import P2M.Util
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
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

namespace P2MW.S_WeierstrassCurve_valuation_discriminant_eq_of_criticalCentre

open WeierstrassCurve

local notation "K" => AlgebraicClosure ℚ

theorem solution
    (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))
    {x₀ y₀ : AlgebraicClosure ℚ} (hx₀ : x₀ ∈ A) (hy₀ : y₀ ∈ A)
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hnode : A.valuation ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀) = 1)
    (hbad : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < 1) :
    A.valuation (W.Δ : AlgebraicClosure ℚ) =
      A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
        - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) := by

  have _hx := hx₀
  have _hy := hy₀

  have hb₂ : (W.b₂ : K) = (W.a₁ : K) ^ 2 + 4 * (W.a₂ : K) := by
    rw [WeierstrassCurve.b₂]; push_cast; ring
  have hΔ' : (W.Δ : K) =
      -((W.a₁ : K) ^ 2 + 4 * (W.a₂ : K)) ^ 2
          * ((W.a₁ : K) ^ 2 * (W.a₆ : K) + 4 * (W.a₂ : K) * (W.a₆ : K)
              - (W.a₁ : K) * (W.a₃ : K) * (W.a₄ : K) + (W.a₂ : K) * (W.a₃ : K) ^ 2 - (W.a₄ : K) ^ 2)
        - 8 * (2 * (W.a₄ : K) + (W.a₁ : K) * (W.a₃ : K)) ^ 3
        - 27 * ((W.a₃ : K) ^ 2 + 4 * (W.a₆ : K)) ^ 2
        + 9 * ((W.a₁ : K) ^ 2 + 4 * (W.a₂ : K)) * (2 * (W.a₄ : K) + (W.a₁ : K) * (W.a₃ : K))
            * ((W.a₃ : K) ^ 2 + 4 * (W.a₆ : K)) := by
    rw [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆,
      WeierstrassCurve.b₈]
    push_cast; ring

  have key : (W.Δ : K) =
      (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
        * (((W.b₂ : K) + 12 * x₀) ^ 3
            - 432 * (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
                - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))) := by
    rw [hΔ', hb₂]
    linear_combination ((-216) * (W.a₃ : K) * (W.a₆ : K) + (-27) * (W.a₃ : K)^3 + (-16) * (W.a₂ : K)^3 * (W.a₃ : K) + (-32) * (W.a₁ : K) * (W.a₄ : K)^2 + 144 * (W.a₁ : K) * (W.a₂ : K) * (W.a₆ : K) + 36 * (W.a₁ : K) * (W.a₂ : K) * (W.a₃ : K)^2 + 8 * (W.a₁ : K) * (W.a₂ : K)^2 * (W.a₄ : K) + (-32) * (W.a₁ : K)^2 * (W.a₃ : K) * (W.a₄ : K) + (-8) * (W.a₁ : K)^2 * (W.a₂ : K)^2 * (W.a₃ : K) + 36 * (W.a₁ : K)^3 * (W.a₆ : K) + (W.a₁ : K)^3 * (W.a₃ : K)^2 + 4 * (W.a₁ : K)^3 * (W.a₂ : K) * (W.a₄ : K) + (-1) * (W.a₁ : K)^4 * (W.a₂ : K) * (W.a₃ : K) + (1/2) * (W.a₁ : K)^5 * (W.a₄ : K) + (-216) * x₀ * (W.a₃ : K) * (W.a₄ : K) + (-144) * x₀ * (W.a₂ : K)^2 * (W.a₃ : K) + 216 * x₀ * (W.a₁ : K) * (W.a₆ : K) + 27 * x₀ * (W.a₁ : K) * (W.a₃ : K)^2 + 64 * x₀ * (W.a₁ : K) * (W.a₂ : K) * (W.a₄ : K) + (-40) * x₀ * (W.a₁ : K)^2 * (W.a₂ : K) * (W.a₃ : K) + 16 * x₀ * (W.a₁ : K)^3 * (W.a₄ : K) + (-1) * x₀ * (W.a₁ : K)^4 * (W.a₃ : K) + (-648) * x₀^2 * (W.a₂ : K) * (W.a₃ : K) + 96 * x₀^2 * (W.a₁ : K) * (W.a₄ : K) + (-8) * x₀^2 * (W.a₁ : K) * (W.a₂ : K)^2 + (-33) * x₀^2 * (W.a₁ : K)^2 * (W.a₃ : K) + (-4) * x₀^2 * (W.a₁ : K)^3 * (W.a₂ : K) + (-1/2) * x₀^2 * (W.a₁ : K)^5 + (-648) * x₀^3 * (W.a₃ : K) + (-168) * x₀^3 * (W.a₁ : K) * (W.a₂ : K) + (-15) * x₀^3 * (W.a₁ : K)^3 + (-288) * x₀^4 * (W.a₁ : K) + (-432) * y₀ * (W.a₆ : K) + 54 * y₀ * (W.a₃ : K)^2 + (-32) * y₀ * (W.a₂ : K)^3 + (-24) * y₀ * (W.a₁ : K)^2 * (W.a₂ : K)^2 + (-6) * y₀ * (W.a₁ : K)^4 * (W.a₂ : K) + (-1/2) * y₀ * (W.a₁ : K)^6 + (-432) * y₀ * x₀ * (W.a₄ : K) + (-288) * y₀ * x₀ * (W.a₂ : K)^2 + 108 * y₀ * x₀ * (W.a₁ : K) * (W.a₃ : K) + (-144) * y₀ * x₀ * (W.a₁ : K)^2 * (W.a₂ : K) + (-18) * y₀ * x₀ * (W.a₁ : K)^4 + (-1296) * y₀ * x₀^2 * (W.a₂ : K) + (-162) * y₀ * x₀^2 * (W.a₁ : K)^2 + (-1296) * y₀ * x₀^3 + 324 * y₀^2 * (W.a₃ : K) + 324 * y₀^2 * x₀ * (W.a₁ : K) + 216 * y₀^3) * hFy + (64 * (W.a₄ : K)^2 + (-288) * (W.a₂ : K) * (W.a₆ : K) + (-72) * (W.a₂ : K) * (W.a₃ : K)^2 + (-16) * (W.a₂ : K)^2 * (W.a₄ : K) + 64 * (W.a₁ : K) * (W.a₃ : K) * (W.a₄ : K) + (-8) * (W.a₁ : K) * (W.a₂ : K)^2 * (W.a₃ : K) + (-72) * (W.a₁ : K)^2 * (W.a₆ : K) + (-2) * (W.a₁ : K)^2 * (W.a₃ : K)^2 + (-8) * (W.a₁ : K)^2 * (W.a₂ : K) * (W.a₄ : K) + (-4) * (W.a₁ : K)^3 * (W.a₂ : K) * (W.a₃ : K) + (-1) * (W.a₁ : K)^4 * (W.a₄ : K) + (-1/2) * (W.a₁ : K)^5 * (W.a₃ : K) + (-864) * x₀ * (W.a₆ : K) + (-216) * x₀ * (W.a₃ : K)^2 + (-128) * x₀ * (W.a₂ : K) * (W.a₄ : K) + (-32) * x₀ * (W.a₂ : K)^3 + (-64) * x₀ * (W.a₁ : K) * (W.a₂ : K) * (W.a₃ : K) + (-32) * x₀ * (W.a₁ : K)^2 * (W.a₄ : K) + (-24) * x₀ * (W.a₁ : K)^2 * (W.a₂ : K)^2 + (-16) * x₀ * (W.a₁ : K)^3 * (W.a₃ : K) + (-6) * x₀ * (W.a₁ : K)^4 * (W.a₂ : K) + (-1/2) * x₀ * (W.a₁ : K)^6 + (-624) * x₀^2 * (W.a₄ : K) + (-272) * x₀^2 * (W.a₂ : K)^2 + (-312) * x₀^2 * (W.a₁ : K) * (W.a₃ : K) + (-136) * x₀^2 * (W.a₁ : K)^2 * (W.a₂ : K) + (-17) * x₀^2 * (W.a₁ : K)^4 + (-960) * x₀^3 * (W.a₂ : K) + (-240) * x₀^3 * (W.a₁ : K)^2 + (-720) * x₀^4) * hFx

  have h432 : A.valuation ((432 : K) * (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))) < 1 := by
    rw [map_mul]
    have h1 : A.valuation (432 : K) ≤ 1 := (A.valuation_le_one_iff _).mpr (natCast_mem A 432)
    calc A.valuation (432 : K) * A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
              - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
          ≤ 1 * A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
              - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) := by gcongr
      _ < 1 := by rw [one_mul]; exact hbad
  have hcube : A.valuation (((W.b₂ : K) + 12 * x₀) ^ 3) = 1 := by rw [map_pow, hnode, one_pow]
  have hunit : A.valuation (((W.b₂ : K) + 12 * x₀) ^ 3
      - 432 * (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
          - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))) = 1 := by
    have hlt : A.valuation (432 * (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
        - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))) < A.valuation (((W.b₂ : K) + 12 * x₀) ^ 3) := by
      rw [hcube]; exact h432
    rw [A.valuation.map_sub_eq_of_lt_left hlt, hcube]
  rw [key, map_mul, hunit, mul_one]

end S_WeierstrassCurve_valuation_discriminant_eq_of_criticalCentre
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_valuation_discriminant_eq_of_criticalCentre.lean
section
open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem WeierstrassCurve.valuation_discriminant_eq_of_criticalCentre
    (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))
    {x₀ y₀ : AlgebraicClosure ℚ} (hx₀ : x₀ ∈ A) (hy₀ : y₀ ∈ A)
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hnode : A.valuation ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀) = 1)
    (hbad : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < 1) :
    A.valuation (W.Δ : AlgebraicClosure ℚ) =
      A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
        - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_valuation_discriminant_eq_of_criticalCentre.solution

end
