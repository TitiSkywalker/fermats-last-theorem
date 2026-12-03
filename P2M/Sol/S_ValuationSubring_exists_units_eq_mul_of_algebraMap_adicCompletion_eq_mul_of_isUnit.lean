import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Algebra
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Geometry.RingedSpace.OpenImmersion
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_exists_units_eq_mul_of_algebraMap_adicCompletion_eq_mul_of_isUnit

set_option autoImplicit false

theorem solution
    {L : Type*} [Field L] (A : ValuationSubring L) (I : Ideal ↥A) (hI : I ≠ ⊤)
    (hsep : ∀ x : ↥A, (∀ n : ℕ, x ∈ I ^ n) → x = 0)
    (α β : ↥A) (u : (AdicCompletion I ↥A)ˣ)
    (h : algebraMap (↥A) (AdicCompletion I ↥A) α = algebraMap (↥A) (AdicCompletion I ↥A) β * u) :
    ∃ v : (↥A)ˣ, α = β * v := by
  classical
  have hIm : I ≤ IsLocalRing.maximalIdeal ↥A := IsLocalRing.le_maximalIdeal hI

  have hred : ∀ n : ℕ, 0 < n → ∃ w : ↥A, IsUnit w ∧ α - β * w ∈ I ^ n := by
    intro n hn
    obtain ⟨w, hw⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.evalₐ I n (u : AdicCompletion I ↥A))
    obtain ⟨y, hy⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.evalₐ I n (↑u⁻¹ : AdicCompletion I ↥A))
    have hwy : Ideal.Quotient.mk (I ^ n) (w * y) = 1 := by
      rw [map_mul, hw, hy, ← map_mul, Units.mul_inv, map_one]
    have hIn : I ^ n ≤ IsLocalRing.maximalIdeal ↥A := (Ideal.pow_le_self hn.ne').trans hIm
    have hwunit : IsUnit w := by
      have h1 : w * y - 1 ∈ I ^ n := by
        rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, hwy, map_one, sub_self]
      have h2 : w * y - 1 ∈ IsLocalRing.maximalIdeal ↥A := hIn h1
      have h3 : IsUnit (w * y) := by
        by_contra hnu
        have hmem : w * y ∈ IsLocalRing.maximalIdeal ↥A := (IsLocalRing.mem_maximalIdeal _).mpr hnu
        have : (1 : ↥A) ∈ IsLocalRing.maximalIdeal ↥A := by
          have := Ideal.sub_mem _ hmem h2
          rwa [sub_sub_cancel] at this
        exact (IsLocalRing.maximalIdeal.isMaximal ↥A).ne_top (Ideal.eq_top_of_isUnit_mem _ this isUnit_one)
      exact isUnit_of_mul_isUnit_left h3
    refine ⟨w, hwunit, ?_⟩
    rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, map_mul, hw, ← AdicCompletion.evalₐ_of, ← AdicCompletion.evalₐ_of,
      ← map_mul, ← map_sub]
    have hof : ∀ x : ↥A, AdicCompletion.of I (↥A) x = algebraMap (↥A) (AdicCompletion I ↥A) x := fun x => rfl
    rw [hof, hof, h, sub_self, map_zero]

  rcases ValuationRing.dvd_total β α with ⟨t, ht⟩ | ⟨t, ht⟩
  ·
    by_cases htu : IsUnit t
    · exact ⟨htu.unit, by rw [IsUnit.unit_spec]; exact ht⟩
    ·
      have htm : t ∈ IsLocalRing.maximalIdeal ↥A := (IsLocalRing.mem_maximalIdeal _).mpr htu
      have hβ : β = 0 := by
        apply hsep
        intro n
        rcases Nat.eq_zero_or_pos n with rfl | hn
        · rw [pow_zero, Ideal.one_eq_top]; exact Submodule.mem_top
        obtain ⟨w, hw, hmem⟩ := hred n hn

        have htw : IsUnit (t - w) := by
          by_contra hnu
          have h1 : t - w ∈ IsLocalRing.maximalIdeal ↥A := (IsLocalRing.mem_maximalIdeal _).mpr hnu
          have h2 : w ∈ IsLocalRing.maximalIdeal ↥A := by
            have := Ideal.sub_mem _ htm h1
            rwa [sub_sub_cancel] at this
          exact (IsLocalRing.mem_maximalIdeal _).mp h2 hw
        have hprod : β * (t - w) ∈ I ^ n := by
          have : α - β * w = β * (t - w) := by rw [ht]; ring
          rwa [this] at hmem

        have := Ideal.mul_mem_right (↑htw.unit⁻¹ : ↥A) _ hprod
        rwa [mul_assoc, IsUnit.mul_val_inv, mul_one] at this
      refine ⟨1, ?_⟩
      rw [Units.val_one, mul_one, ht, hβ, zero_mul]
  ·
    by_cases htu : IsUnit t
    · refine ⟨htu.unit⁻¹, ?_⟩
      rw [ht, mul_assoc, IsUnit.mul_val_inv, mul_one]
    · have htm : t ∈ IsLocalRing.maximalIdeal ↥A := (IsLocalRing.mem_maximalIdeal _).mpr htu
      have hα : α = 0 := by
        apply hsep
        intro n
        rcases Nat.eq_zero_or_pos n with rfl | hn
        · rw [pow_zero, Ideal.one_eq_top]; exact Submodule.mem_top
        obtain ⟨w, hw, hmem⟩ := hred n hn

        have htw : IsUnit (1 - t * w) := by
          by_contra hnu
          have h1 : 1 - t * w ∈ IsLocalRing.maximalIdeal ↥A := (IsLocalRing.mem_maximalIdeal _).mpr hnu
          have h2 : (1 : ↥A) ∈ IsLocalRing.maximalIdeal ↥A := by
            have := Ideal.add_mem _ h1 (Ideal.mul_mem_right w _ htm)
            rwa [sub_add_cancel] at this
          exact (IsLocalRing.maximalIdeal.isMaximal ↥A).ne_top (Ideal.eq_top_of_isUnit_mem _ h2 isUnit_one)
        have hprod : α * (1 - t * w) ∈ I ^ n := by
          have : α - β * w = α * (1 - t * w) := by rw [ht]; ring
          rwa [this] at hmem
        have := Ideal.mul_mem_right (↑htw.unit⁻¹ : ↥A) _ hprod
        rwa [mul_assoc, IsUnit.mul_val_inv, mul_one] at this
      refine ⟨1, ?_⟩
      rw [Units.val_one, mul_one, hα]
      rw [ht, hα, zero_mul]

end S_ValuationSubring_exists_units_eq_mul_of_algebraMap_adicCompletion_eq_mul_of_isUnit
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_units_eq_mul_of_algebraMap_adicCompletion_eq_mul_of_isUnit.lean
section
set_option autoImplicit false

theorem ValuationSubring.exists_units_eq_mul_of_algebraMap_adicCompletion_eq_mul_of_isUnit
    {L : Type*} [Field L] (A : ValuationSubring L) (I : Ideal ↥A) (hI : I ≠ ⊤)
    (hsep : ∀ x : ↥A, (∀ n : ℕ, x ∈ I ^ n) → x = 0)
    (α β : ↥A) (u : (AdicCompletion I ↥A)ˣ)
    (h : algebraMap (↥A) (AdicCompletion I ↥A) α = algebraMap (↥A) (AdicCompletion I ↥A) β * u) :
    ∃ v : (↥A)ˣ, α = β * v := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_units_eq_mul_of_algebraMap_adicCompletion_eq_mul_of_isUnit.solution

end
