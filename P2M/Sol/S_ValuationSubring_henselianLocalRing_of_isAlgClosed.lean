import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_henselianLocalRing_of_isAlgClosed

set_option autoImplicit false

open IsLocalRing Polynomial

namespace ValuationSubring
p2m_export "ValuationSubring" "subtype ext zero_mem mem_or_inv_mem valuation"
namespace HenselianOfAlgClosed
p2m_open "ValuationSubring"

variable {L : Type*} [Field L] (A : ValuationSubring L)

theorem mem_of_isRoot_map {f : A[X]} (hf : f.Monic) {r : L} (hr : (f.map A.subtype).IsRoot r) :
    r ∈ A := by
  by_contra hrA
  have hr0 : r ≠ 0 := by rintro rfl; exact hrA A.zero_mem

  have hinv : r⁻¹ ∈ A := (A.mem_or_inv_mem r).resolve_left hrA
  have hinv𝔪 : (⟨r⁻¹, hinv⟩ : A) ∈ maximalIdeal A := by
    rw [mem_maximalIdeal]
    change ¬ IsUnit (⟨r⁻¹, hinv⟩ : A)
    intro hu
    obtain ⟨w, hw⟩ := hu.exists_left_inv
    have hw' : (w : L) * r⁻¹ = 1 := by
      have := congrArg (fun x : A => (x : L)) hw
      simpa using this
    rw [mul_inv_eq_one₀ hr0] at hw'
    exact hrA (hw' ▸ w.2)

  set n := f.natDegree with hn
  have hroot : (f.map A.subtype).eval r = 0 := hr
  rw [eval_map, eval₂_eq_sum_range, Finset.sum_range_succ, Monic.coeff_natDegree hf] at hroot
  simp only [map_one, one_mul] at hroot
  have key : (1 : L) = - ∑ i ∈ Finset.range n, A.subtype (f.coeff i) * (r⁻¹) ^ (n - i) := by
    have h1 : r ^ n * (r⁻¹) ^ n = 1 := by rw [← mul_pow, mul_inv_cancel₀ hr0, one_pow]
    have h2 : ∀ i ∈ Finset.range n, A.subtype (f.coeff i) * r ^ i * (r⁻¹) ^ n =
        A.subtype (f.coeff i) * (r⁻¹) ^ (n - i) := by
      intro i hi
      have hi' : i ≤ n := (Finset.mem_range.mp hi).le
      rw [mul_assoc]
      congr 1
      have e : (r⁻¹) ^ n = (r⁻¹) ^ i * (r⁻¹) ^ (n - i) := by
        rw [← pow_add, Nat.add_sub_cancel' hi']
      rw [e, ← mul_assoc, ← mul_pow, mul_inv_cancel₀ hr0, one_pow, one_mul]
    have h3 := congrArg (fun x => x * (r⁻¹) ^ n) hroot
    simp only [add_mul, zero_mul, Finset.sum_mul] at h3
    rw [h1, Finset.sum_congr rfl h2] at h3
    linear_combination h3
  set y : A := - ∑ i ∈ Finset.range n, f.coeff i * (⟨r⁻¹, hinv⟩ : A) ^ (n - i) with hy
  have hy𝔪 : y ∈ maximalIdeal A := by
    refine (Ideal.neg_mem_iff _).mpr (Ideal.sum_mem _ fun i hi => ?_)
    have hni : 0 < n - i := Nat.sub_pos_of_lt (Finset.mem_range.mp hi)
    exact Ideal.mul_mem_left _ _ (Ideal.pow_mem_of_mem _ hinv𝔪 _ hni)
  have hy1 : y = 1 := by
    apply Subtype.ext
    rw [hy]
    simp only [OneMemClass.coe_one]
    rw [key]
    simp
  rw [hy1] at hy𝔪
  exact (maximalIdeal.isMaximal A).ne_top ((Ideal.eq_top_iff_one _).mpr hy𝔪)

variable [IsAlgClosed L]

theorem exists_isRoot_and_sub_mem :
    ∀ (n : ℕ) (f : A[X]), f.Monic → f.natDegree = n →
      ∀ a₀ : A, f.eval a₀ ∈ maximalIdeal A → ∃ a : A, f.IsRoot a ∧ a - a₀ ∈ maximalIdeal A := by
  intro n
  induction n with
  | zero =>

    intro f hf hdeg a₀ ha₀
    have hf1 : f = 1 := (Monic.natDegree_eq_zero hf).mp hdeg
    rw [hf1, eval_one] at ha₀
    exact absurd ((Ideal.eq_top_iff_one _).mpr ha₀) (maximalIdeal.isMaximal A).ne_top
  | succ n ih =>
    intro f hf hdeg a₀ ha₀

    have hdeg' : (f.map A.subtype).degree ≠ 0 := by
      rw [degree_map_eq_of_injective Subtype.val_injective,
        degree_eq_natDegree (Monic.ne_zero hf), hdeg]
      exact_mod_cast Nat.succ_ne_zero n
    obtain ⟨r, hr⟩ := IsAlgClosed.exists_root (f.map A.subtype) hdeg'
    have hrA : r ∈ A := mem_of_isRoot_map A hf hr
    have hroot : f.IsRoot ⟨r, hrA⟩ := by
      have h1 : A.subtype (f.eval ⟨r, hrA⟩) = 0 := by
        rw [← eval₂_hom, ← eval_map]; exact hr
      exact (map_eq_zero_iff _ Subtype.val_injective).mp h1

    set f₁ := f /ₘ (X - C (⟨r, hrA⟩ : A)) with hf₁
    have hfac : (X - C (⟨r, hrA⟩ : A)) * f₁ = f := mul_divByMonic_eq_iff_isRoot.mpr hroot
    by_cases hcase : (⟨r, hrA⟩ : A) - a₀ ∈ maximalIdeal A
    · exact ⟨_, hroot, hcase⟩
    ·
      have hf₁mon : f₁.Monic := Monic.of_mul_monic_left (monic_X_sub_C _) (by rw [hfac]; exact hf)
      have hf₁deg : f₁.natDegree = n := by
        have h := congrArg natDegree hfac
        rw [Monic.natDegree_mul (monic_X_sub_C _) hf₁mon, natDegree_X_sub_C, hdeg] at h
        omega
      have hf₁a₀ : f₁.eval a₀ ∈ maximalIdeal A := by
        have h := congrArg (eval a₀) hfac
        rw [eval_mul, eval_sub, eval_X, eval_C] at h
        rw [← h] at ha₀
        rcases (maximalIdeal.isMaximal A).isPrime.mem_or_mem ha₀ with h1 | h1
        · refine absurd ?_ hcase
          have h2 := (Ideal.neg_mem_iff _).mpr h1
          rwa [neg_sub] at h2
        · exact h1
      obtain ⟨a, ha, haa₀⟩ := ih f₁ hf₁mon hf₁deg a₀ hf₁a₀
      refine ⟨a, ?_, haa₀⟩
      show f.eval a = 0
      rw [← hfac, eval_mul, ha.eq_zero, mul_zero]

theorem henselianLocalRing : HenselianLocalRing A where
  toIsLocalRing := inferInstance
  is_henselian f hf a₀ h₀ _ := exists_isRoot_and_sub_mem A f.natDegree f hf rfl a₀ h₀

end ValuationSubring.HenselianOfAlgClosed

theorem solution {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L) : HenselianLocalRing A :=
  ValuationSubring.HenselianOfAlgClosed.henselianLocalRing A

end S_ValuationSubring_henselianLocalRing_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_ValuationSubring_henselianLocalRing_of_isAlgClosed.lean
section
theorem ValuationSubring.henselianLocalRing_of_isAlgClosed {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L) : HenselianLocalRing A := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_henselianLocalRing_of_isAlgClosed.solution

end
