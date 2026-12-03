import Mathlib.Analysis.MellinTransform
import Definitions.Def_LanglandsTunnell_ArchBessel
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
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
import Mathlib.Order.Grade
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.RingTheory.Fintype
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
import Mathlib.Topology.Order.UpperLowerSetTopology
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LanglandsTunnell_ArchBessel_integrableOn_exp_neg_mul_add_inv_mul_cpow

set_option autoImplicit false

open LanglandsTunnell.ArchBessel

theorem solution (ν : ℂ) (x : ℝ) (hx : 0 < x) :
    MeasureTheory.IntegrableOn
      (fun t : ℝ => (Real.exp (-(x * (t + t⁻¹) / 2)) : ℂ) * ((t : ℂ) ^ (ν - 1))) (Set.Ioi 0) := by
  set a : ℝ := ν.re with ha

  set m : ℕ := ⌈-a⌉₊ + 1 with hm
  have hma : -1 < (m : ℝ) + a - 1 := by
    rw [hm]; have := Nat.le_ceil (-a); push_cast; linarith
  have hx2 : 0 < x / 2 := by linarith

  set C : ℝ := (m.factorial : ℝ) * (2 / x) ^ m with hC
  have hC0 : 0 ≤ C := by positivity
  have hg : MeasureTheory.IntegrableOn (fun t : ℝ => C * (t ^ ((m : ℝ) + a - 1) * Real.exp (-(x / 2) * t ^ (1 : ℝ)))) (Set.Ioi 0) :=
    (integrableOn_rpow_mul_exp_neg_mul_rpow hma one_pos hx2).const_mul C

  have hcont : ContinuousOn (fun t : ℝ => (Real.exp (-(x * (t + t⁻¹) / 2)) : ℂ) * ((t : ℂ) ^ (ν - 1))) (Set.Ioi 0) := by
    intro t ht
    have ht0 : t ≠ 0 := (ne_of_gt ht)
    refine ContinuousAt.continuousWithinAt ?_
    refine ContinuousAt.mul ?_ (Complex.continuousAt_ofReal_cpow_const t (ν - 1) (Or.inr ht0))
    refine Complex.continuous_ofReal.continuousAt.comp ?_
    refine Real.continuous_exp.continuousAt.comp ?_
    exact ((continuousAt_const.mul (continuousAt_id.add (continuousAt_inv₀ ht0))).div_const _).neg
  rw [MeasureTheory.IntegrableOn]
  refine MeasureTheory.Integrable.mono' hg.integrable (hcont.aestronglyMeasurable measurableSet_Ioi) ?_
  rw [MeasureTheory.ae_restrict_iff' measurableSet_Ioi]
  refine Filter.Eventually.of_forall fun t (ht : t ∈ Set.Ioi (0 : ℝ)) => ?_
  have ht' : 0 < t := ht

  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, Real.abs_exp, Complex.norm_cpow_eq_rpow_re_of_pos ht',
    Complex.sub_re, Complex.one_re, ← ha, Real.rpow_one]

  have hsplit : Real.exp (-(x * (t + t⁻¹) / 2)) = Real.exp (-(x / 2) * t) * Real.exp (-((x / 2) / t)) := by
    rw [← Real.exp_add]; congr 1; field_simp; ring
  have hu : 0 < (x / 2) / t := by positivity
  have hsing : Real.exp (-((x / 2) / t)) ≤ (m.factorial : ℝ) * (2 / x) ^ m * t ^ m := by
    have h1 := Real.pow_div_factorial_le_exp ((x / 2) / t) hu.le m
    have hfac : (0 : ℝ) < m.factorial := by positivity
    rw [div_le_iff₀ hfac] at h1
    rw [Real.exp_neg, inv_le_iff_one_le_mul₀ (Real.exp_pos _)]

    have h2 : ((x / 2) / t) ^ m * ((2 / x) ^ m * t ^ m) = 1 := by
      rw [← mul_pow, ← mul_pow]; rw [show (x / 2) / t * (2 / x * t) = 1 by field_simp]; simp
    calc (1 : ℝ) = ((x / 2) / t) ^ m * ((2 / x) ^ m * t ^ m) := h2.symm
      _ ≤ (Real.exp ((x / 2) / t) * m.factorial) * ((2 / x) ^ m * t ^ m) :=
          mul_le_mul_of_nonneg_right h1 (by positivity)
      _ = (m.factorial : ℝ) * (2 / x) ^ m * t ^ m * Real.exp ((x / 2) / t) := by ring
  have hpow : t ^ m * t ^ (a - 1) = t ^ ((m : ℝ) + a - 1) := by
    rw [← Real.rpow_natCast, ← Real.rpow_add ht']; congr 1; ring
  rw [hsplit]
  calc Real.exp (-(x / 2) * t) * Real.exp (-((x / 2) / t)) * t ^ (a - 1)
      ≤ Real.exp (-(x / 2) * t) * ((m.factorial : ℝ) * (2 / x) ^ m * t ^ m) * t ^ (a - 1) := by
        refine mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hsing (Real.exp_pos _).le) ?_
        exact Real.rpow_nonneg ht'.le _
    _ = C * ((t ^ m * t ^ (a - 1)) * Real.exp (-(x / 2) * t)) := by rw [hC]; ring
    _ = C * (t ^ ((m : ℝ) + a - 1) * Real.exp (-(x / 2) * t)) := by rw [hpow]

end S_LanglandsTunnell_ArchBessel_integrableOn_exp_neg_mul_add_inv_mul_cpow
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_ArchBessel_integrableOn_exp_neg_mul_add_inv_mul_cpow.lean
section
set_option autoImplicit false

open LanglandsTunnell.ArchBessel

theorem LanglandsTunnell.ArchBessel.integrableOn_exp_neg_mul_add_inv_mul_cpow (ν : ℂ) (x : ℝ) (hx : 0 < x) :
    MeasureTheory.IntegrableOn
      (fun t : ℝ => (Real.exp (-(x * (t + t⁻¹) / 2)) : ℂ) * ((t : ℂ) ^ (ν - 1))) (Set.Ioi 0) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_ArchBessel_integrableOn_exp_neg_mul_add_inv_mul_cpow.solution

end
