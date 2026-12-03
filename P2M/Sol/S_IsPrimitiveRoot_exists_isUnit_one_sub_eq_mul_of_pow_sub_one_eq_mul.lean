import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_IsPrimitiveRoot_exists_isUnit_one_sub_eq_mul_of_pow_sub_one_eq_mul

set_option autoImplicit false

open IsLocalRing

theorem solution
    (A : Type*) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    (q : ℕ) [Fact q.Prime] (ζ : A) (hζ : IsPrimitiveRoot ζ q)
    (ϖ : A) (hϖ : maximalIdeal A = Ideal.span {ϖ}) (ε : A) (hε : IsUnit ε)
    (hϖq : ϖ ^ (q - 1) = ε * (q : A)) :
    ∃ u : A, IsUnit u ∧ 1 - ζ = u * ϖ := by
  classical
  have hqp : q.Prime := Fact.out
  have hq1 : 1 < q := hqp.one_lt
  haveI : NeZero q := ⟨hqp.ne_zero⟩
  have hirr : Irreducible ϖ := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mpr hϖ

  have hassoc : ∀ μ ∈ primitiveRoots q A, Associated (1 - ζ) (1 - μ) := by
    intro μ hμ
    have hμ' : IsPrimitiveRoot μ q := isPrimitiveRoot_of_mem_primitiveRoots hμ
    obtain ⟨i, -, rfl⟩ := hζ.eq_pow_of_pow_eq_one hμ'.pow_eq_one
    obtain ⟨j, -, hj⟩ := hμ'.eq_pow_of_pow_eq_one hζ.pow_eq_one
    apply associated_of_dvd_dvd
    · exact ⟨∑ k ∈ Finset.range i, ζ ^ k, (mul_neg_geom_sum ζ i).symm⟩
    · refine ⟨∑ k ∈ Finset.range j, (ζ ^ i) ^ k, ?_⟩
      rw [mul_neg_geom_sum, hj]

  have hprod : ∏ μ ∈ primitiveRoots q A, (1 - μ) = (q : A) := by
    have h := congrArg (Polynomial.eval (1 : A)) (Polynomial.cyclotomic_eq_prod_X_sub_primitiveRoots hζ)
    rw [Polynomial.eval_one_cyclotomic_prime, Polynomial.eval_prod] at h
    simpa using h.symm
  have hcard : (primitiveRoots q A).card = q - 1 := by
    rw [hζ.card_primitiveRoots, Nat.totient_prime hqp]

  have hassoc2 : Associated ((1 - ζ) ^ (q - 1)) (q : A) := by
    rw [← hprod, ← hcard, ← Finset.prod_const]
    apply associated_of_dvd_dvd
    · exact Finset.prod_dvd_prod_of_dvd _ _ (fun μ hμ => (hassoc μ hμ).dvd)
    · exact Finset.prod_dvd_prod_of_dvd _ _ (fun μ hμ => (hassoc μ hμ).symm.dvd)

  have hne : (1 : A) - ζ ≠ 0 := sub_ne_zero.mpr (hζ.ne_one hq1).symm
  obtain ⟨k, u, hk⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hne hirr
  obtain ⟨w, hw⟩ := hassoc2

  have key : ((u ^ (q - 1) * w : Aˣ) : A) * ϖ ^ (k * (q - 1)) = ((hε.unit⁻¹ : Aˣ) : A) * ϖ ^ (q - 1) := by
    have h1 : ((u ^ (q - 1) * w : Aˣ) : A) * ϖ ^ (k * (q - 1)) = (1 - ζ) ^ (q - 1) * ↑w := by
      rw [hk, mul_pow, ← pow_mul, Units.val_mul, Units.val_pow_eq_pow_val]
      ring
    have h2 : ((hε.unit⁻¹ : Aˣ) : A) * ϖ ^ (q - 1) = (q : A) := by
      rw [hϖq, ← mul_assoc, IsUnit.val_inv_mul, one_mul]
    rw [h1, h2, hw]
  have hkq : k * (q - 1) = q - 1 :=
    IsDiscreteValuationRing.unit_mul_pow_congr_pow hirr hirr _ _ _ _ key
  have hk1 : k = 1 := by
    have hpos : 0 < q - 1 := by omega
    have : k * (q - 1) = 1 * (q - 1) := by rw [hkq, one_mul]
    exact Nat.eq_of_mul_eq_mul_right hpos this
  refine ⟨u, u.isUnit, ?_⟩
  rw [hk, hk1, pow_one]

end S_IsPrimitiveRoot_exists_isUnit_one_sub_eq_mul_of_pow_sub_one_eq_mul
end P2MW

-- merged from Theorems/Thm_IsPrimitiveRoot_exists_isUnit_one_sub_eq_mul_of_pow_sub_one_eq_mul.lean
section
set_option autoImplicit false

open IsLocalRing

theorem IsPrimitiveRoot.exists_isUnit_one_sub_eq_mul_of_pow_sub_one_eq_mul
    (A : Type*) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A]
    (q : ℕ) [Fact q.Prime] (ζ : A) (hζ : IsPrimitiveRoot ζ q)
    (ϖ : A) (hϖ : maximalIdeal A = Ideal.span {ϖ}) (ε : A) (hε : IsUnit ε)
    (hϖq : ϖ ^ (q - 1) = ε * (q : A)) :
    ∃ u : A, IsUnit u ∧ 1 - ζ = u * ϖ := by p2m_exact_reverting @_root_.P2MW.S_IsPrimitiveRoot_exists_isUnit_one_sub_eq_mul_of_pow_sub_one_eq_mul.solution

end
