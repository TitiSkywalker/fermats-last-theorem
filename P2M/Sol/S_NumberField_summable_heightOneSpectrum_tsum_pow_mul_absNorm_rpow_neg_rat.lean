import P2M.Sol.S_NumberField_summable_heightOneSpectrum_absNorm_rpow_neg_of_one_lt
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected

namespace P2MW.S_NumberField_summable_heightOneSpectrum_tsum_pow_mul_absNorm_rpow_neg_rat

set_option autoImplicit false

open IsDedekindDomain NumberField

theorem solution
    (θ C : ℝ) (hθ : 1 < θ) (hC : 0 ≤ C) (k : ℕ) :
    (∀ v : HeightOneSpectrum (𝓞 ℚ),
        Summable (fun m : ℕ => ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ))) ∧
      Summable (fun v : HeightOneSpectrum (𝓞 ℚ) =>
        C * ∑' m : ℕ, ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ)) := by

  have hθ0 : 0 < θ := by linarith
  have hN : ∀ v : HeightOneSpectrum (𝓞 ℚ), (2 : ℝ) ≤ ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) := by
    intro v
    have h1 : 1 < Ideal.absNorm v.asIdeal := by
      rw [Nat.one_lt_iff_ne_zero_and_ne_one]
      refine ⟨?_, ?_⟩
      · rw [Ne, Ideal.absNorm_eq_zero_iff]; exact v.ne_bot
      · rw [Ne, Ideal.absNorm_eq_one_iff]; exact v.isPrime.ne_top
    exact_mod_cast h1

  set ρ : ℝ := (2 : ℝ) ^ (-θ) with hρ
  have hρ0 : 0 ≤ ρ := by rw [hρ]; positivity
  have hρ1 : ρ < 1 := by rw [hρ]; exact Real.rpow_lt_one_of_one_lt_of_neg one_lt_two (by linarith)
  have hgeo : Summable (fun m : ℕ => ((m : ℝ) + 2) ^ k * ρ ^ m) := by
    have h0 := summable_pow_mul_geometric_of_norm_lt_one k (show ‖ρ‖ < 1 by rw [Real.norm_eq_abs, abs_of_nonneg hρ0]; exact hρ1)
    have h2 := (summable_nat_add_iff 2).mpr h0

    by_cases hρz : ρ = 0
    · refine summable_of_ne_finset_zero (s := {0}) (fun m hm => ?_)
      have hm : m ≠ 0 := by simpa using hm
      rw [hρz, zero_pow hm, mul_zero]
    · have h3 := h2.mul_left (ρ ^ 2)⁻¹
      refine h3.congr (fun m => ?_)
      have hρ2 : ρ ^ 2 ≠ 0 := pow_ne_zero 2 hρz
      push_cast
      field_simp
      ring

  have hterm : ∀ (v : HeightOneSpectrum (𝓞 ℚ)) (m : ℕ),
      ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ) =
        ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-θ) *
          (((m : ℝ) + 2) ^ k * (((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-θ)) ^ m) := by
    intro v m
    have hN0 : 0 ≤ ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) := by positivity
    have hN1 : 0 < ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) := by linarith [hN v]
    rw [← Real.rpow_natCast (((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-θ)) m, ← Real.rpow_mul hN0]
    have e : ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ) =
        ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-θ) * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-θ * (m : ℝ)) := by
      rw [← Real.rpow_add hN1]; congr 1; ring
    rw [e]; ring
  have hle : ∀ (v : HeightOneSpectrum (𝓞 ℚ)) (m : ℕ),
      ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ) ≤
        ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-θ) * (((m : ℝ) + 2) ^ k * ρ ^ m) := by
    intro v m
    rw [hterm]
    have hN0 : 0 < ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) := by linarith [hN v]
    refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) ?_ m) (by positivity))
      (by positivity)
    rw [hρ]
    exact Real.rpow_le_rpow_of_nonpos (by norm_num) (hN v) (by linarith)
  have hnn : ∀ (v : HeightOneSpectrum (𝓞 ℚ)) (m : ℕ),
      0 ≤ ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ) := fun v m => by positivity
  have hsum1 : ∀ v : HeightOneSpectrum (𝓞 ℚ),
      Summable (fun m : ℕ => ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ)) :=
    fun v => Summable.of_nonneg_of_le (hnn v) (hle v) ((hgeo.mul_left _))
  refine ⟨hsum1, ?_⟩

  have hV := NumberField.summable_heightOneSpectrum_absNorm_rpow_neg_of_one_lt ℚ hθ
  have hbig := (hV.mul_left (C * ∑' m : ℕ, ((m : ℝ) + 2) ^ k * ρ ^ m))
  refine Summable.of_nonneg_of_le (fun v => mul_nonneg hC (tsum_nonneg (hnn v))) (fun v => ?_) hbig
  rw [mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ hC
  rw [← tsum_mul_right]
  refine (hsum1 v).tsum_le_tsum (fun m => ?_) (hgeo.mul_right _)
  calc ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ)
      ≤ ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-θ) * (((m : ℝ) + 2) ^ k * ρ ^ m) := hle v m
    _ = ((m : ℝ) + 2) ^ k * ρ ^ m * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-θ) := by ring

end S_NumberField_summable_heightOneSpectrum_tsum_pow_mul_absNorm_rpow_neg_rat
end P2MW

-- merged from Theorems/Thm_NumberField_summable_heightOneSpectrum_tsum_pow_mul_absNorm_rpow_neg_rat.lean
section
set_option autoImplicit false

open IsDedekindDomain NumberField

theorem NumberField.summable_heightOneSpectrum_tsum_pow_mul_absNorm_rpow_neg_rat
    (θ C : ℝ) (hθ : 1 < θ) (hC : 0 ≤ C) (k : ℕ) :
    (∀ v : HeightOneSpectrum (𝓞 ℚ),
        Summable (fun m : ℕ => ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ))) ∧
      Summable (fun v : HeightOneSpectrum (𝓞 ℚ) =>
        C * ∑' m : ℕ, ((m : ℝ) + 2) ^ k * ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-((m : ℝ) + 1) * θ)) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_summable_heightOneSpectrum_tsum_pow_mul_absNorm_rpow_neg_rat.solution

end
