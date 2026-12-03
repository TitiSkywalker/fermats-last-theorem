import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_lintegral_enorm_sub_integral_mul_sq_le_lintegral_mul_lintegral_enorm_sub_sq

set_option autoImplicit false

open MeasureTheory
open scoped ENNReal

namespace JensenL2Proof

variable {A : Type*} [MeasurableSpace A]

private theorem enorm_integral_mul_sq_le (ρ : Measure A) (p : A → ℝ) (hp : Measurable p) (hp0 : ∀ a, 0 ≤ p a)
    (hp1 : ∫⁻ a, ENNReal.ofReal (p a) ∂ρ = 1) (G : A → ℂ) (hG : AEStronglyMeasurable G ρ) :
    ‖∫ a, G a * (p a : ℂ) ∂ρ‖ₑ ^ 2 ≤ ∫⁻ a, ENNReal.ofReal (p a) * ‖G a‖ₑ ^ 2 ∂ρ := by

  set w : A → ℝ≥0∞ := fun a => ENNReal.ofReal (p a) with hw
  have hwm : Measurable w := hp.ennreal_ofReal
  have hGm : AEMeasurable (fun a => ‖G a‖ₑ) ρ := hG.enorm

  have h1 : ‖∫ a, G a * (p a : ℂ) ∂ρ‖ₑ ≤ ∫⁻ a, ‖G a‖ₑ * w a ∂ρ := by
    refine (enorm_integral_le_lintegral_enorm _).trans (le_of_eq ?_)
    refine lintegral_congr fun a => ?_
    rw [enorm_mul, hw]
    congr 1
    rw [← ofReal_norm, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hp0 a)]

  have h2 : ∫⁻ a, ‖G a‖ₑ * w a ∂ρ ≤ (∫⁻ a, w a * ‖G a‖ₑ ^ 2 ∂ρ) ^ (1 / 2 : ℝ) := by
    have hH := ENNReal.lintegral_mul_le_Lp_mul_Lq ρ Real.HolderConjugate.two_two
      (f := fun a => ‖G a‖ₑ * w a ^ (1 / 2 : ℝ)) (g := fun a => w a ^ (1 / 2 : ℝ))
      (hGm.mul (hwm.pow_const _).aemeasurable) (hwm.pow_const _).aemeasurable
    have hfg : (fun a => ‖G a‖ₑ * w a ^ (1 / 2 : ℝ)) * (fun a => w a ^ (1 / 2 : ℝ)) = fun a => ‖G a‖ₑ * w a := by
      funext a
      simp only [Pi.mul_apply]
      rw [mul_assoc, ← ENNReal.rpow_add_of_nonneg _ _ (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (0 : ℝ) ≤ 1 / 2)]
      norm_num
    have hf2 : ∀ a, (‖G a‖ₑ * w a ^ (1 / 2 : ℝ)) ^ (2 : ℝ) = w a * ‖G a‖ₑ ^ 2 := by
      intro a
      rw [ENNReal.mul_rpow_of_nonneg _ _ (by norm_num : (0 : ℝ) ≤ 2), ← ENNReal.rpow_mul]
      norm_num
      rw [mul_comm]
    have hg2 : ∀ a, (w a ^ (1 / 2 : ℝ)) ^ (2 : ℝ) = w a := by
      intro a
      rw [← ENNReal.rpow_mul]
      norm_num
    rw [hfg] at hH
    simp_rw [hf2, hg2] at hH
    rw [hp1, ENNReal.one_rpow, mul_one] at hH
    exact hH

  calc ‖∫ a, G a * (p a : ℂ) ∂ρ‖ₑ ^ 2 ≤ ((∫⁻ a, w a * ‖G a‖ₑ ^ 2 ∂ρ) ^ (1 / 2 : ℝ)) ^ 2 :=
        pow_le_pow_left' (h1.trans h2) 2
    _ = ∫⁻ a, w a * ‖G a‖ₑ ^ 2 ∂ρ := by
        rw [← ENNReal.rpow_natCast, ← ENNReal.rpow_mul]
        norm_num

end JensenL2Proof

open JensenL2Proof in
theorem solution
    {X A : Type*} [MeasurableSpace X] [MeasurableSpace A] (ν : Measure X) (ρ : Measure A) [SFinite ν] [SFinite ρ]
    (p : A → ℝ) (hp : Measurable p) (hp0 : ∀ a, 0 ≤ p a) (hp1 : ∫ a, p a ∂ρ = 1)
    (u : X → ℂ) (hu : Measurable u) (U : X → A → ℂ) (hU : Measurable (Function.uncurry U))
    (hint : ∀ x, Integrable (fun a => U x a * (p a : ℂ)) ρ) :
    ∫⁻ x, ‖u x - ∫ a, U x a * (p a : ℂ) ∂ρ‖ₑ ^ 2 ∂ν
      ≤ ∫⁻ a, ENNReal.ofReal (p a) * ∫⁻ x, ‖u x - U x a‖ₑ ^ 2 ∂ν ∂ρ := by

  have hpi : Integrable p ρ := Integrable.of_integral_ne_zero (by rw [hp1]; exact one_ne_zero)
  have hp1' : ∫⁻ a, ENNReal.ofReal (p a) ∂ρ = 1 := by
    rw [← ofReal_integral_eq_lintegral_ofReal hpi (ae_of_all _ hp0), hp1, ENNReal.ofReal_one]

  have hpt : ∀ x, ‖u x - ∫ a, U x a * (p a : ℂ) ∂ρ‖ₑ ^ 2
      ≤ ∫⁻ a, ENNReal.ofReal (p a) * ‖u x - U x a‖ₑ ^ 2 ∂ρ := by
    intro x
    have hux : u x = ∫ a, u x * (p a : ℂ) ∂ρ := by
      rw [integral_const_mul, integral_complex_ofReal, hp1, Complex.ofReal_one, mul_one]
    have hsub : u x - ∫ a, U x a * (p a : ℂ) ∂ρ = ∫ a, (u x - U x a) * (p a : ℂ) ∂ρ := by
      have hpc : Integrable (fun a => (p a : ℂ)) ρ := hpi.ofReal (𝕜 := ℂ)
      conv_lhs => rw [hux]
      rw [← integral_sub (hpc.const_mul (u x)) (hint x)]
      refine integral_congr_ae (ae_of_all _ fun a => ?_)
      ring
    rw [hsub]
    have hGx : AEStronglyMeasurable (fun a => u x - U x a) ρ :=
      (aestronglyMeasurable_const.sub (hU.of_uncurry_left.aestronglyMeasurable))
    exact enorm_integral_mul_sq_le ρ p hp hp0 hp1' _ hGx

  calc ∫⁻ x, ‖u x - ∫ a, U x a * (p a : ℂ) ∂ρ‖ₑ ^ 2 ∂ν
      ≤ ∫⁻ x, ∫⁻ a, ENNReal.ofReal (p a) * ‖u x - U x a‖ₑ ^ 2 ∂ρ ∂ν := lintegral_mono hpt
    _ = ∫⁻ a, ∫⁻ x, ENNReal.ofReal (p a) * ‖u x - U x a‖ₑ ^ 2 ∂ν ∂ρ := by
        refine lintegral_lintegral_swap ?_
        refine ((hp.ennreal_ofReal.comp measurable_snd).mul ?_).aemeasurable
        exact ((hu.comp measurable_fst).sub hU).enorm.pow_const 2
    _ = ∫⁻ a, ENNReal.ofReal (p a) * ∫⁻ x, ‖u x - U x a‖ₑ ^ 2 ∂ν ∂ρ := by
        refine lintegral_congr fun a => ?_
        rw [lintegral_const_mul]
        exact ((hu.sub hU.of_uncurry_right).enorm.pow_const 2)

end S_MeasureTheory_lintegral_enorm_sub_integral_mul_sq_le_lintegral_mul_lintegral_enorm_sub_sq
end P2MW

-- merged from Theorems/Thm_MeasureTheory_lintegral_enorm_sub_integral_mul_sq_le_lintegral_mul_lintegral_enorm_sub_sq.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped ENNReal

theorem MeasureTheory.lintegral_enorm_sub_integral_mul_sq_le_lintegral_mul_lintegral_enorm_sub_sq
    {X A : Type*} [MeasurableSpace X] [MeasurableSpace A] (ν : Measure X) (ρ : Measure A) [SFinite ν] [SFinite ρ]
    (p : A → ℝ) (hp : Measurable p) (hp0 : ∀ a, 0 ≤ p a) (hp1 : ∫ a, p a ∂ρ = 1)
    (u : X → ℂ) (hu : Measurable u) (U : X → A → ℂ) (hU : Measurable (Function.uncurry U))
    (hint : ∀ x, Integrable (fun a => U x a * (p a : ℂ)) ρ) :
    ∫⁻ x, ‖u x - ∫ a, U x a * (p a : ℂ) ∂ρ‖ₑ ^ 2 ∂ν
      ≤ ∫⁻ a, ENNReal.ofReal (p a) * ∫⁻ x, ‖u x - U x a‖ₑ ^ 2 ∂ν ∂ρ := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_lintegral_enorm_sub_integral_mul_sq_le_lintegral_mul_lintegral_enorm_sub_sq.solution

end
