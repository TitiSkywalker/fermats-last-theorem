import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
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
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Geometry.Manifold.StructureGroupoid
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.IsLocalHomeomorph
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_lintegral_mul_comp_eq_tsum_zpow_mul_setLIntegral_of_measure_image_eq_mul

set_option autoImplicit false

open MeasureTheory
open scoped ENNReal

theorem solution
    {Q : Type*} [MeasurableSpace Q] (ν : Measure Q) (T : Q ≃ᵐ Q)
    (κ : ℝ≥0∞) (hκ₀ : κ ≠ 0) (hκ : κ ≠ ∞)
    (hT : ∀ s : Set Q, MeasurableSet s → ν (T '' s) = κ * ν s)
    (m : Q → ℤ) (hm : Measurable m) (hmT : ∀ q, m (T q) = m q + 1)
    (h : Q → ℝ≥0∞) (hh : Measurable h) (hhT : ∀ q, h (T q) = h q)
    (Φ : ℤ → ℝ≥0∞) :
    ∫⁻ q, h q * Φ (m q) ∂ν = (∑' n : ℤ, κ ^ n * Φ n) * ∫⁻ q in {q | m q = 0}, h q ∂ν := by

  set A : ℤ → Set Q := fun n => {q | m q = n} with hA_def
  have hA : ∀ n, MeasurableSet (A n) := fun n => hm (measurableSet_singleton n)
  have hdisj : Pairwise (Function.onFun Disjoint A) := by
    intro i j hij
    refine Set.disjoint_left.mpr fun q hqi hqj => hij ?_
    rw [hA_def] at hqi hqj
    exact hqi.symm.trans hqj
  have hunion : (⋃ n, A n) = Set.univ := by
    ext q; simp [hA_def]

  have hmap : ν.map T.symm = κ • ν := by
    refine Measure.ext fun s hs => ?_
    rw [Measure.map_apply T.symm.measurable hs, Measure.smul_apply, smul_eq_mul, ← hT s hs,
      MeasurableEquiv.image_eq_preimage_symm]

  have hAsucc : ∀ n, A (n + 1) = T.symm ⁻¹' (A n) := by
    intro n; ext q
    simp only [hA_def, Set.mem_setOf_eq, Set.mem_preimage]
    have := hmT (T.symm q)
    rw [MeasurableEquiv.apply_symm_apply] at this
    rw [this]; exact add_left_inj 1

  have hhS : ∀ q, h (T.symm q) = h q := fun q => by
    conv_rhs => rw [← MeasurableEquiv.apply_symm_apply T q]
    exact (hhT _).symm

  set I : ℤ → ℝ≥0∞ := fun n => ∫⁻ q in A n, h q ∂ν with hI_def
  have hstep : ∀ n, I (n + 1) = κ * I n := by
    intro n
    simp only [hI_def]
    rw [hAsucc]
    calc ∫⁻ q in T.symm ⁻¹' A n, h q ∂ν
        = ∫⁻ q in T.symm ⁻¹' A n, h (T.symm q) ∂ν := by simp_rw [hhS]
      _ = ∫⁻ q in A n, h q ∂(ν.map T.symm) :=
          (setLIntegral_map (hA n) hh T.symm.measurable).symm
      _ = κ * ∫⁻ q in A n, h q ∂ν := by
          rw [hmap, Measure.restrict_smul, lintegral_smul_measure, smul_eq_mul]

  have hI : ∀ n : ℤ, I n = κ ^ n * I 0 := by
    intro n
    induction n using Int.induction_on with
    | zero => simp
    | succ k ih =>
        rw [hstep, ih, ← mul_assoc, ENNReal.zpow_add hκ₀ hκ, zpow_one, mul_comm κ]
    | pred k ih =>
        have h1 : I (-(k : ℤ)) = κ * I (-(k : ℤ) - 1) := by
          rw [← hstep]; congr 1; ring
        have h2 : I (-(k : ℤ) - 1) = κ⁻¹ * I (-(k : ℤ)) := by
          rw [h1, ← mul_assoc, ENNReal.inv_mul_cancel hκ₀ hκ, one_mul]
        rw [h2, ih, ← mul_assoc, sub_eq_add_neg, ENNReal.zpow_add hκ₀ hκ, zpow_neg_one,
          mul_comm κ⁻¹]

  have hlevel : ∀ n, ∫⁻ q in A n, h q * Φ (m q) ∂ν = I n * Φ n := by
    intro n
    simp only [hI_def]
    rw [← lintegral_mul_const _ hh]
    refine setLIntegral_congr_fun (hA n) fun q hq => ?_
    rw [show m q = n from hq]
  have hsplit : ∫⁻ q, h q * Φ (m q) ∂ν = ∑' n, I n * Φ n := by
    rw [← setLIntegral_univ, ← hunion, lintegral_iUnion hA hdisj]
    exact tsum_congr hlevel
  rw [hsplit, ← ENNReal.tsum_mul_right]
  refine tsum_congr fun n => ?_
  rw [hI n]
  simp only [hI_def, hA_def]
  ring

end S_MeasureTheory_lintegral_mul_comp_eq_tsum_zpow_mul_setLIntegral_of_measure_image_eq_mul
end P2MW

-- merged from Theorems/Thm_MeasureTheory_lintegral_mul_comp_eq_tsum_zpow_mul_setLIntegral_of_measure_image_eq_mul.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped ENNReal

theorem MeasureTheory.lintegral_mul_comp_eq_tsum_zpow_mul_setLIntegral_of_measure_image_eq_mul
    {Q : Type*} [MeasurableSpace Q] (ν : Measure Q) (T : Q ≃ᵐ Q)
    (κ : ℝ≥0∞) (hκ₀ : κ ≠ 0) (hκ : κ ≠ ∞)
    (hT : ∀ s : Set Q, MeasurableSet s → ν (T '' s) = κ * ν s)
    (m : Q → ℤ) (hm : Measurable m) (hmT : ∀ q, m (T q) = m q + 1)
    (h : Q → ℝ≥0∞) (hh : Measurable h) (hhT : ∀ q, h (T q) = h q)
    (Φ : ℤ → ℝ≥0∞) :
    ∫⁻ q, h q * Φ (m q) ∂ν = (∑' n : ℤ, κ ^ n * Φ n) * ∫⁻ q in {q | m q = 0}, h q ∂ν := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_lintegral_mul_comp_eq_tsum_zpow_mul_setLIntegral_of_measure_image_eq_mul.solution

end
