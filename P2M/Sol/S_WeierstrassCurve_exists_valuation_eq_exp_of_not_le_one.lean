import Mathlib.AlgebraicGeometry.EllipticCurve.Reduction
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import P2M.Util
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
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
import Mathlib.Data.FinEnum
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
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
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent

namespace P2MW.S_WeierstrassCurve_exists_valuation_eq_exp_of_not_le_one

set_option autoImplicit false

open WeierstrassCurve IsDiscreteValuationRing IsLocalRing IsDedekindDomain.HeightOneSpectrum

namespace PoleDichotomy

theorem valuation_dichotomy (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K] (W : WeierstrassCurve K) [W.IsIntegral R] {x y : K} (h : W.toAffine.Equation x y)
    (hx : ¬ valuation K (IsDiscreteValuationRing.maximalIdeal R) x ≤ 1) :
    ∃ s : ℕ, 0 < s ∧
      valuation K (IsDiscreteValuationRing.maximalIdeal R) x
        = WithZero.exp (2 * (s : ℤ)) ∧
      valuation K (IsDiscreteValuationRing.maximalIdeal R) y
        = WithZero.exp (3 * (s : ℤ)) := by
  set v := valuation K (IsDiscreteValuationRing.maximalIdeal R) with hv

  have key : ∀ z : K, (∃ r : R, algebraMap R K r = z) → v z ≤ 1 := by
    rintro z ⟨r, rfl⟩; exact valuation_le_one (IsDiscreteValuationRing.maximalIdeal R) r
  have ha1 : v W.toAffine.a₁ ≤ 1 := key _ ⟨_, integralModel_a₁_eq R W⟩
  have ha2 : v W.toAffine.a₂ ≤ 1 := key _ ⟨_, integralModel_a₂_eq R W⟩
  have ha3 : v W.toAffine.a₃ ≤ 1 := key _ ⟨_, integralModel_a₃_eq R W⟩
  have ha4 : v W.toAffine.a₄ ≤ 1 := key _ ⟨_, integralModel_a₄_eq R W⟩
  have ha6 : v W.toAffine.a₆ ≤ 1 := key _ ⟨_, integralModel_a₆_eq R W⟩

  have hpow : ∀ (n : ℕ) (c : ℤ), WithZero.exp c ^ n = WithZero.exp ((n : ℤ) * c) := by
    intro n c
    rw [← WithZero.exp_nsmul, nsmul_eq_mul]

  have hvx1 : 1 < v x := not_le.mp hx
  have hvx0 : v x ≠ 0 := (zero_lt_one.trans hvx1).ne'
  obtain ⟨a, hax⟩ : ∃ a : ℤ, v x = WithZero.exp a := ⟨_, (WithZero.exp_log hvx0).symm⟩
  have ha0 : 0 < a := by
    have h1 : WithZero.exp (0 : ℤ) < WithZero.exp a := by
      rw [WithZero.exp_zero, ← hax]; exact hvx1
    exact WithZero.exp_lt_exp.mp h1

  have hx3 : v (x ^ 3) = WithZero.exp (3 * a) := by
    rw [map_pow, hax, hpow]; norm_num
  have hA2 : v (W.toAffine.a₂ * x ^ 2) ≤ WithZero.exp (2 * a) := by
    calc v (W.toAffine.a₂ * x ^ 2) = v W.toAffine.a₂ * WithZero.exp (2 * a) := by
          rw [map_mul, map_pow, hax, hpow]; norm_num
      _ ≤ 1 * WithZero.exp (2 * a) := mul_le_mul' ha2 le_rfl
      _ = WithZero.exp (2 * a) := one_mul _
  have hA4 : v (W.toAffine.a₄ * x) ≤ WithZero.exp a := by
    calc v (W.toAffine.a₄ * x) = v W.toAffine.a₄ * WithZero.exp a := by rw [map_mul, hax]
      _ ≤ 1 * WithZero.exp a := mul_le_mul' ha4 le_rfl
      _ = WithZero.exp a := one_mul _
  have h1 : v (x ^ 3 + W.toAffine.a₂ * x ^ 2) = WithZero.exp (3 * a) := by
    rw [← hx3]
    exact v.map_add_eq_of_lt_left
      (hx3 ▸ lt_of_le_of_lt hA2 (WithZero.exp_lt_exp.mpr (by omega)))
  have h2 : v (x ^ 3 + W.toAffine.a₂ * x ^ 2 + W.toAffine.a₄ * x) = WithZero.exp (3 * a) := by
    rw [← h1]
    exact v.map_add_eq_of_lt_left
      (h1 ▸ lt_of_le_of_lt hA4 (WithZero.exp_lt_exp.mpr (by omega)))
  have hRHS : v (x ^ 3 + W.toAffine.a₂ * x ^ 2 + W.toAffine.a₄ * x + W.toAffine.a₆)
      = WithZero.exp (3 * a) := by
    rw [← h2]
    refine v.map_add_eq_of_lt_left (h2 ▸ lt_of_le_of_lt ha6 ?_)
    rw [← WithZero.exp_zero]
    exact WithZero.exp_lt_exp.mpr (by omega)

  rw [Affine.equation_iff] at h
  have hLHS : v (y ^ 2 + W.toAffine.a₁ * x * y + W.toAffine.a₃ * y) = WithZero.exp (3 * a) := by
    rw [h]; exact hRHS

  have hy0 : y ≠ 0 := by
    rintro rfl
    rw [zero_pow two_ne_zero, mul_zero, mul_zero, add_zero, add_zero, map_zero] at hLHS
    exact WithZero.exp_ne_zero hLHS.symm
  have hvy0 : v y ≠ 0 := fun h0 => hy0 (v.zero_iff.mp h0)
  obtain ⟨b, hby⟩ : ∃ b : ℤ, v y = WithZero.exp b := ⟨_, (WithZero.exp_log hvy0).symm⟩
  have hy2 : v (y ^ 2) = WithZero.exp (2 * b) := by
    rw [map_pow, hby, hpow]; norm_num
  have hA1 : v (W.toAffine.a₁ * x * y) ≤ WithZero.exp (a + b) := by
    calc v (W.toAffine.a₁ * x * y)
        = v W.toAffine.a₁ * (WithZero.exp a * WithZero.exp b) := by
          rw [map_mul, map_mul, mul_assoc, hax, hby]
      _ ≤ 1 * (WithZero.exp a * WithZero.exp b) := mul_le_mul' ha1 le_rfl
      _ = WithZero.exp (a + b) := by rw [one_mul, ← WithZero.exp_add]
  have hA3 : v (W.toAffine.a₃ * y) ≤ WithZero.exp b := by
    calc v (W.toAffine.a₃ * y) = v W.toAffine.a₃ * WithZero.exp b := by rw [map_mul, hby]
      _ ≤ 1 * WithZero.exp b := mul_le_mul' ha3 le_rfl
      _ = WithZero.exp b := one_mul _

  rcases lt_trichotomy (2 * b) (3 * a) with hlt | heq2 | hgt
  ·
    exfalso
    have ht1 : v (y ^ 2) < WithZero.exp (3 * a) := by
      rw [hy2]; exact WithZero.exp_lt_exp.mpr hlt
    have ht2 : v (W.toAffine.a₁ * x * y) < WithZero.exp (3 * a) :=
      lt_of_le_of_lt hA1 (WithZero.exp_lt_exp.mpr (by omega))
    have ht3 : v (W.toAffine.a₃ * y) < WithZero.exp (3 * a) :=
      lt_of_le_of_lt hA3 (WithZero.exp_lt_exp.mpr (by omega))
    exact (v.map_add_lt (v.map_add_lt ht1 ht2) ht3).ne hLHS
  ·
    refine ⟨(b - a).toNat, by omega, ?_, ?_⟩
    · rw [hax]; congr 1; omega
    · rw [hby]; congr 1; omega
  ·
    exfalso
    have ht2 : v (W.toAffine.a₁ * x * y) < v (y ^ 2) := by
      rw [hy2]; exact lt_of_le_of_lt hA1 (WithZero.exp_lt_exp.mpr (by omega))
    have ht3 : v (W.toAffine.a₃ * y) < v (y ^ 2) := by
      rw [hy2]; exact lt_of_le_of_lt hA3 (WithZero.exp_lt_exp.mpr (by omega))
    rw [add_assoc] at hLHS
    have hdom : v (y ^ 2 + (W.toAffine.a₁ * x * y + W.toAffine.a₃ * y)) = v (y ^ 2) :=
      v.map_add_eq_of_lt_left (v.map_add_lt ht2 ht3)
    rw [hdom, hy2] at hLHS
    exact absurd (WithZero.exp_inj.mp hLHS) (by omega)

end PoleDichotomy

theorem solution
    (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    (W : WeierstrassCurve K) [W.IsIntegral R] {x y : K} (h : W.toAffine.Equation x y)
    (hx : ¬ IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) x ≤ 1) :
    ∃ s : ℕ, 0 < s ∧
      IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) x = WithZero.exp (2 * (s : ℤ)) ∧
      IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) y = WithZero.exp (3 * (s : ℤ)) :=
  PoleDichotomy.valuation_dichotomy R W h hx

end S_WeierstrassCurve_exists_valuation_eq_exp_of_not_le_one
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_exists_valuation_eq_exp_of_not_le_one.lean
section
theorem WeierstrassCurve.exists_valuation_eq_exp_of_not_le_one
    (R : Type*) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {K : Type*} [Field K] [Algebra R K] [IsFractionRing R K]
    (W : WeierstrassCurve K) [W.IsIntegral R] {x y : K} (h : W.toAffine.Equation x y)
    (hx : ¬ IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) x ≤ 1) :
    ∃ s : ℕ, 0 < s ∧
      IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) x = WithZero.exp (2 * (s : ℤ)) ∧
      IsDedekindDomain.HeightOneSpectrum.valuation K (IsDiscreteValuationRing.maximalIdeal R) y = WithZero.exp (3 * (s : ℤ)) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_valuation_eq_exp_of_not_le_one.solution

end
