import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Star.Real
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.GramMatrix
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.NNReal.Star
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Function.LpSpace.ContinuousFunctions
import Mathlib.MeasureTheory.Function.StronglyMeasurable.Inner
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.Bilipschitz
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_integrable_norm_sq_sum_conj_smul_and_integral_eq_sum_mul_norm_sq_of_forall_integral_mul_conj_eq

set_option autoImplicit false

noncomputable section

namespace R4TC

section

open scoped InnerProductSpace ComplexConjugate

namespace Abstract

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

theorem norm_sq_sum_smul_eq_re {J : Type*} [Fintype J] (c : J → ℂ) (v : J → E) :
    ‖∑ j, c j • v j‖ ^ 2 = RCLike.re (∑ j, ∑ j', conj (c j) * c j' * ⟪v j, v j'⟫_ℂ) := by
  rw [@norm_sq_eq_re_inner ℂ, sum_inner]
  congr 1
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [inner_sum]
  refine Finset.sum_congr rfl fun j' _ => ?_
  rw [inner_smul_left, inner_smul_right, mul_assoc]

end Abstract

end

section

open MeasureTheory
open scoped InnerProductSpace ComplexConjugate

namespace Mixed

variable {X : Type*} [MeasurableSpace X] {ρ : Measure X}
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

theorem integrable_mul_conj (a b : X → ℂ) (ha : MemLp a 2 ρ) (hb : MemLp b 2 ρ) :
    Integrable (fun x => a x * conj (b x)) ρ := by
  have ha' := (memLp_two_iff_integrable_sq_norm ha.1).1 ha
  have hb' := (memLp_two_iff_integrable_sq_norm hb.1).1 hb
  have hpt : ∀ x, ‖a x * conj (b x)‖ ≤ (‖a x‖ ^ 2 + ‖b x‖ ^ 2) / 2 := fun x => by
    rw [norm_mul, RCLike.norm_conj]
    nlinarith [sq_nonneg (‖a x‖ - ‖b x‖)]
  have hm : AEStronglyMeasurable (fun x => a x * conj (b x)) ρ :=
    ha.1.mul (Complex.continuous_conj.comp_aestronglyMeasurable hb.1)
  exact Integrable.mono' ((ha'.add hb').div_const 2) hm (Filter.Eventually.of_forall hpt)

theorem integrable_and_integral_norm_sq_sum_smul {J : Type*} [Fintype J] [DecidableEq J]
    (φ : J → X → ℂ) (hφ : ∀ j, MemLp (φ j) 2 ρ) (v : J → E) (s : J → ℝ)
    (horth : ∀ j j', ∫ x, φ j x * conj (φ j' x) ∂ρ = if j = j' then ((s j : ℝ) : ℂ) else 0) :
    Integrable (fun x => ‖∑ j, conj (φ j x) • v j‖ ^ 2) ρ ∧
      ∫ x, ‖∑ j, conj (φ j x) • v j‖ ^ 2 ∂ρ = ∑ j, s j * ‖v j‖ ^ 2 := by
  have hint : ∀ j j', Integrable (fun x => φ j x * conj (φ j' x)) ρ := fun j j' => integrable_mul_conj _ _ (hφ j) (hφ j')

  set F : X → ℂ := fun x => ∑ j, ∑ j', φ j x * conj (φ j' x) * ⟪v j, v j'⟫_ℂ with hF
  have hFint : Integrable F ρ :=
    integrable_finsetSum _ fun j _ => integrable_finsetSum _ fun j' _ => (hint j j').mul_const _
  have hpt : ∀ x, ‖∑ j, conj (φ j x) • v j‖ ^ 2 = RCLike.re (F x) := by
    intro x
    have h := Abstract.norm_sq_sum_smul_eq_re (fun j => conj (φ j x)) v
    simp only [Complex.conj_conj] at h
    exact h
  have hre : (fun x => ‖∑ j, conj (φ j x) • v j‖ ^ 2) = fun x => RCLike.re (F x) := funext hpt
  refine ⟨?_, ?_⟩
  · rw [hre]
    exact hFint.re
  · rw [hre, integral_re hFint, hF]
    rw [integral_finsetSum _ fun j _ => integrable_finsetSum _ fun j' _ => (hint j j').mul_const _]
    have hj : ∀ j, ∫ x, ∑ j', φ j x * conj (φ j' x) * ⟪v j, v j'⟫_ℂ ∂ρ = ((s j * ‖v j‖ ^ 2 : ℝ) : ℂ) := by
      intro j
      rw [integral_finsetSum _ fun j' _ => (hint j j').mul_const _, Finset.sum_eq_single j]
      · have h3 : ⟪v j, v j⟫_ℂ = ((‖v j‖ ^ 2 : ℝ) : ℂ) := by
          rw [Complex.ofReal_pow]
          exact inner_self_eq_norm_sq_to_K (v j)
        rw [integral_mul_const, horth j j, if_pos rfl, h3]
        push_cast
        ring
      · intro j' _ hj'
        rw [integral_mul_const, horth j j', if_neg (Ne.symm hj'), zero_mul]
      · intro h
        exact absurd (Finset.mem_univ j) h
    simp only [hj]
    rw [← Complex.ofReal_sum, RCLike.re_to_complex, Complex.ofReal_re]

end Mixed

end

end R4TC

end

open MeasureTheory
open scoped ComplexConjugate

theorem solution
    {X : Type*} [MeasurableSpace X] (ρ : Measure X)
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    {J : Type*} [Fintype J] [DecidableEq J]
    (φ : J → X → ℂ) (hφ : ∀ j, MemLp (φ j) 2 ρ) (v : J → E) (s : J → ℝ)
    (horth : ∀ j j', ∫ x, φ j x * conj (φ j' x) ∂ρ = if j = j' then ((s j : ℝ) : ℂ) else 0) :
    Integrable (fun x => ‖∑ j, conj (φ j x) • v j‖ ^ 2) ρ ∧
      ∫ x, ‖∑ j, conj (φ j x) • v j‖ ^ 2 ∂ρ = ∑ j, s j * ‖v j‖ ^ 2 :=
  R4TC.Mixed.integrable_and_integral_norm_sq_sum_smul φ hφ v s horth

end S_MeasureTheory_integrable_norm_sq_sum_conj_smul_and_integral_eq_sum_mul_norm_sq_of_forall_integral_mul_conj_eq
end P2MW

-- merged from Theorems/Thm_MeasureTheory_integrable_norm_sq_sum_conj_smul_and_integral_eq_sum_mul_norm_sq_of_forall_integral_mul_conj_eq.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped ComplexConjugate

theorem MeasureTheory.integrable_norm_sq_sum_conj_smul_and_integral_eq_sum_mul_norm_sq_of_forall_integral_mul_conj_eq
    {X : Type*} [MeasurableSpace X] (ρ : Measure X)
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    {J : Type*} [Fintype J] [DecidableEq J]
    (φ : J → X → ℂ) (hφ : ∀ j, MemLp (φ j) 2 ρ) (v : J → E) (s : J → ℝ)
    (horth : ∀ j j', ∫ x, φ j x * conj (φ j' x) ∂ρ = if j = j' then ((s j : ℝ) : ℂ) else 0) :
    Integrable (fun x => ‖∑ j, conj (φ j x) • v j‖ ^ 2) ρ ∧
      ∫ x, ‖∑ j, conj (φ j x) • v j‖ ^ 2 ∂ρ = ∑ j, s j * ‖v j‖ ^ 2 := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_integrable_norm_sq_sum_conj_smul_and_integral_eq_sum_mul_norm_sq_of_forall_integral_mul_conj_eq.solution

end
