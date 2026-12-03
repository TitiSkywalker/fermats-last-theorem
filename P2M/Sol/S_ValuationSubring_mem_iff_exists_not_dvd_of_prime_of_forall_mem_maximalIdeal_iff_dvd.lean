import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Artinian.Instances
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Divisibility.Prod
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
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_mem_iff_exists_not_dvd_of_prime_of_forall_mem_maximalIdeal_iff_dvd

set_option autoImplicit false

open IsLocalRing

theorem solution
    {K : Type*} [Field K] (S : Subring K) [IsNoetherianRing ↥S] (ϖ : ↥S) (hϖ : Prime ϖ)
    (O : ValuationSubring K) (hSO : ∀ s : ↥S, (s : K) ∈ O)
    (hcen : ∀ s : ↥S, (⟨(s : K), hSO s⟩ : ↥O) ∈ maximalIdeal ↥O ↔ ϖ ∣ s) :
    ∀ f : K, (∃ g h : ↥S, (h : K) ≠ 0 ∧ f * (h : K) = (g : K)) →
      (f ∈ O ↔ ∃ g h : ↥S, ¬ (ϖ ∣ h) ∧ f * (h : K) = (g : K)) := by
  intro f hf
  obtain ⟨g, h, hh0, hfh⟩ := hf
  have hϖ0 : (ϖ : K) ≠ 0 := by
    intro h0; exact hϖ.ne_zero (Subtype.ext (by simpa using h0))
  have hϖm : (⟨((ϖ : ↥S) : K), hSO ϖ⟩ : ↥O) ∈ maximalIdeal ↥O := (hcen ϖ).mpr (dvd_refl ϖ)
  constructor
  ·
    intro hfO
    by_cases hg0 : g = 0
    · refine ⟨0, 1, fun hd => hϖ.not_unit (isUnit_of_dvd_one hd), ?_⟩
      have hf0 : f = 0 := by
        rcases mul_eq_zero.mp (hfh.trans (by rw [hg0]; rfl)) with h1 | h1
        · exact h1
        · exact absurd h1 hh0
      simp [hf0]
    · have hh0' : h ≠ 0 := fun h0 => hh0 (by rw [h0]; rfl)
      obtain ⟨a, g', hg'nd, hg'⟩ := WfDvdMonoid.max_power_factor hg0 hϖ.irreducible
      obtain ⟨b, h', hh'nd, hh'⟩ := WfDvdMonoid.max_power_factor hh0' hϖ.irreducible

      have key : f * (ϖ : K) ^ b * (h' : K) = (ϖ : K) ^ a * (g' : K) := by
        have := hfh
        rw [hg', hh'] at this
        push_cast at this
        linear_combination this
      by_cases hab : b ≤ a
      · refine ⟨ϖ ^ (a - b) * g', h', hh'nd, ?_⟩
        push_cast
        have hpow : (ϖ : K) ^ a = (ϖ : K) ^ b * (ϖ : K) ^ (a - b) := by
          rw [← pow_add, Nat.add_sub_cancel' hab]
        have hb0 : (ϖ : K) ^ b ≠ 0 := pow_ne_zero _ hϖ0
        apply mul_left_cancel₀ hb0
        linear_combination key + (g' : K) * hpow
      · exfalso
        apply hg'nd
        have hlt : a < b := Nat.lt_of_not_le hab

        have hpow : (ϖ : K) ^ b = (ϖ : K) ^ a * (ϖ : K) ^ (b - a) := by
          rw [← pow_add, Nat.add_sub_cancel' hlt.le]
        have ha0 : (ϖ : K) ^ a ≠ 0 := pow_ne_zero _ hϖ0
        have hg'eq : (g' : K) = f * (h' : K) * (ϖ : K) ^ (b - a) := by
          apply mul_left_cancel₀ ha0
          linear_combination -key + (f * (h' : K)) * hpow
        have hmem : (⟨(g' : K), hSO g'⟩ : ↥O) =
            ⟨f, hfO⟩ * ⟨(h' : K), hSO h'⟩ * (⟨((ϖ : ↥S) : K), hSO ϖ⟩ : ↥O) ^ (b - a) := by
          apply Subtype.ext
          simp only [MulMemClass.coe_mul, SubmonoidClass.coe_pow]
          exact hg'eq
        rw [← hcen, hmem]
        apply Ideal.mul_mem_left
        exact Ideal.pow_mem_of_mem _ hϖm _ (Nat.sub_pos_of_lt hlt)
  ·
    rintro ⟨g', h', hnd, hfh'⟩
    have hunit : IsUnit (⟨(h' : K), hSO h'⟩ : ↥O) := by
      by_contra hnu
      exact hnd ((hcen h').mp ((IsLocalRing.mem_maximalIdeal _).mpr hnu))
    have hh'0 : (h' : K) ≠ 0 := by
      intro h0
      apply hunit.ne_zero
      exact Subtype.ext h0
    have hinv : ((h' : K))⁻¹ ∈ O := Submonoid.inv_mem_of_isUnit hunit
    have hf : f = (g' : K) * ((h' : K))⁻¹ := by
      rw [← hfh', mul_assoc, mul_inv_cancel₀ hh'0, mul_one]
    rw [hf]
    exact O.mul_mem _ _ (hSO g') hinv

end S_ValuationSubring_mem_iff_exists_not_dvd_of_prime_of_forall_mem_maximalIdeal_iff_dvd
end P2MW

-- merged from Theorems/Thm_ValuationSubring_mem_iff_exists_not_dvd_of_prime_of_forall_mem_maximalIdeal_iff_dvd.lean
section
set_option autoImplicit false

open IsLocalRing

theorem ValuationSubring.mem_iff_exists_not_dvd_of_prime_of_forall_mem_maximalIdeal_iff_dvd
    {K : Type*} [Field K] (S : Subring K) [IsNoetherianRing ↥S] (ϖ : ↥S) (hϖ : Prime ϖ)
    (O : ValuationSubring K) (hSO : ∀ s : ↥S, (s : K) ∈ O)
    (hcen : ∀ s : ↥S, (⟨(s : K), hSO s⟩ : ↥O) ∈ maximalIdeal ↥O ↔ ϖ ∣ s) :
    ∀ f : K, (∃ g h : ↥S, (h : K) ≠ 0 ∧ f * (h : K) = (g : K)) →
      (f ∈ O ↔ ∃ g h : ↥S, ¬ (ϖ ∣ h) ∧ f * (h : K) = (g : K)) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_mem_iff_exists_not_dvd_of_prime_of_forall_mem_maximalIdeal_iff_dvd.solution

end
