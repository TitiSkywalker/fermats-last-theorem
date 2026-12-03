import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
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
import Mathlib.Order.Category.BddDistLat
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

namespace P2MW.S_Ideal_isCompl_span_singleton_sub_algebraMap_of_aeval_cyclotomic_eq_zero

set_option autoImplicit false

namespace CrtSplitAux

open Polynomial

variable {A : Type} [CommRing A] [IsDomain A]

theorem isUnit_one_sub {ℓ : ℕ} [hℓ : Fact ℓ.Prime] (hℓA : IsUnit ((ℓ : ℕ) : A))
    {ν : A} (hν : IsPrimitiveRoot ν ℓ) : IsUnit (1 - ν) := by
  have hpos : 0 < ℓ := hℓ.out.pos
  have h1 : Polynomial.eval 1 (Polynomial.cyclotomic ℓ A) = (ℓ : A) := Polynomial.eval_one_cyclotomic_prime
  rw [Polynomial.cyclotomic_eq_prod_X_sub_primitiveRoots hν, Polynomial.eval_prod] at h1
  simp only [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at h1
  have hmem : ν ∈ primitiveRoots ℓ A := (mem_primitiveRoots hpos).mpr hν
  have hprod : IsUnit (∏ μ ∈ primitiveRoots ℓ A, ((1 : A) - μ)) := by rw [h1]; exact hℓA
  exact isUnit_of_dvd_unit (Finset.dvd_prod_of_mem (fun μ => (1 : A) - μ) hmem) hprod

theorem isUnit_sub {ℓ : ℕ} [hℓ : Fact ℓ.Prime] (hℓA : IsUnit ((ℓ : ℕ) : A))
    {a μ : A} (ha : IsPrimitiveRoot a ℓ) (hμ : IsPrimitiveRoot μ ℓ) (h : μ ≠ a) : IsUnit (μ - a) := by
  have hpos : 0 < ℓ := hℓ.out.pos
  have haℓ : a ^ ℓ = 1 := ha.pow_eq_one
  have hμℓ : μ ^ ℓ = 1 := hμ.pow_eq_one
  have hsucc : a ^ (ℓ - 1) * a = 1 := by rw [← pow_succ, Nat.sub_add_cancel hpos, haℓ]
  set ν : A := μ * a ^ (ℓ - 1) with hν
  have hνℓ : ν ^ ℓ = 1 := by
    rw [hν, mul_pow, ← pow_mul, hμℓ, one_mul, mul_comm, pow_mul, haℓ, one_pow]
  have hν1 : ν ≠ 1 := by
    intro h1
    apply h
    calc μ = μ * (a ^ (ℓ - 1) * a) := by rw [hsucc, mul_one]
      _ = ν * a := by rw [hν, mul_assoc]
      _ = a := by rw [h1, one_mul]
  have hνP : IsPrimitiveRoot ν ℓ := IsPrimitiveRoot.iff_orderOf.mpr (orderOf_eq_prime hνℓ hν1)
  have hu : IsUnit (1 - ν) := isUnit_one_sub hℓA hνP
  have hau : IsUnit a := ha.isUnit hpos.ne'
  have hrew : μ - a = -(a * (1 - ν)) := by
    rw [mul_sub, mul_one, hν, mul_comm μ, ← mul_assoc, mul_comm a, hsucc, one_mul, neg_sub]
  rw [hrew]
  exact (hau.mul hu).neg

end CrtSplitAux

open CrtSplitAux

open Polynomial Classical in

theorem solution
    (A : Type) [CommRing A] [IsDomain A] (B : Type) [CommRing B] [Algebra A B]
    (ℓ : ℕ) [Fact ℓ.Prime] (hℓA : IsUnit ((ℓ : ℕ) : A)) (hω : ∃ ω : A, IsPrimitiveRoot ω ℓ)
    (ξ : B) (hξ : Polynomial.aeval ξ (Polynomial.cyclotomic ℓ A) = 0)
    (a : A) (ha : a ^ ℓ = 1) (ha1 : a ≠ 1) :
    IsCompl (Ideal.span {ξ - algebraMap A B a})
      (Ideal.span {∏ μ ∈ (primitiveRoots ℓ A).erase a, (ξ - algebraMap A B μ)}) := by
  have hprime : ℓ.Prime := Fact.out
  have hpos : 0 < ℓ := hprime.pos
  obtain ⟨ω, hω⟩ := hω
  have haP : IsPrimitiveRoot a ℓ := IsPrimitiveRoot.iff_orderOf.mpr (orderOf_eq_prime ha ha1)
  have haMem : a ∈ primitiveRoots ℓ A := (mem_primitiveRoots hpos).mpr haP

  have hall : ∏ μ ∈ primitiveRoots ℓ A, (ξ - algebraMap A B μ) = 0 := by
    have h := hξ
    rw [cyclotomic_eq_prod_X_sub_primitiveRoots hω, map_prod] at h
    simpa only [map_sub, aeval_X, aeval_C] using h
  have hxy : (ξ - algebraMap A B a) * ∏ μ ∈ (primitiveRoots ℓ A).erase a, (ξ - algebraMap A B μ) = 0 := by
    rw [Finset.mul_prod_erase (primitiveRoots ℓ A) (fun μ => ξ - algebraMap A B μ) haMem]
    exact hall

  have hcop : IsCoprime (ξ - algebraMap A B a) (∏ μ ∈ (primitiveRoots ℓ A).erase a, (ξ - algebraMap A B μ)) := by
    apply IsCoprime.prod_right
    intro μ hμ
    obtain ⟨hμa, hμmem⟩ := Finset.mem_erase.mp hμ
    have hu : IsUnit (μ - a) := isUnit_sub hℓA haP ((mem_primitiveRoots hpos).mp hμmem) hμa
    obtain ⟨d, hd⟩ := (hu.map (algebraMap A B))
    refine ⟨↑d⁻¹, -↑d⁻¹, ?_⟩
    have hdiff : (ξ - algebraMap A B a) - (ξ - algebraMap A B μ) = (d : B) := by
      rw [hd, map_sub]; ring
    calc ↑d⁻¹ * (ξ - algebraMap A B a) + -↑d⁻¹ * (ξ - algebraMap A B μ)
        = ↑d⁻¹ * ((ξ - algebraMap A B a) - (ξ - algebraMap A B μ)) := by ring
      _ = 1 := by rw [hdiff, Units.inv_mul]
  have hI : IsCoprime (Ideal.span {ξ - algebraMap A B a})
      (Ideal.span {∏ μ ∈ (primitiveRoots ℓ A).erase a, (ξ - algebraMap A B μ)}) :=
    (Ideal.isCoprime_span_singleton_iff _ _).mpr hcop
  refine IsCompl.of_eq ?_ (Ideal.isCoprime_iff_sup_eq.mp hI)
  rw [← Ideal.mul_eq_inf_of_isCoprime hI, Ideal.span_singleton_mul_span_singleton, hxy]
  simp

end S_Ideal_isCompl_span_singleton_sub_algebraMap_of_aeval_cyclotomic_eq_zero
end P2MW

-- merged from Theorems/Thm_Ideal_isCompl_span_singleton_sub_algebraMap_of_aeval_cyclotomic_eq_zero.lean
section
set_option autoImplicit false

open Polynomial Classical in

theorem Ideal.isCompl_span_singleton_sub_algebraMap_of_aeval_cyclotomic_eq_zero
    (A : Type) [CommRing A] [IsDomain A] (B : Type) [CommRing B] [Algebra A B]
    (ℓ : ℕ) [Fact ℓ.Prime] (hℓA : IsUnit ((ℓ : ℕ) : A)) (hω : ∃ ω : A, IsPrimitiveRoot ω ℓ)
    (ξ : B) (hξ : Polynomial.aeval ξ (Polynomial.cyclotomic ℓ A) = 0)
    (a : A) (ha : a ^ ℓ = 1) (ha1 : a ≠ 1) :
    IsCompl (Ideal.span {ξ - algebraMap A B a})
      (Ideal.span {∏ μ ∈ (primitiveRoots ℓ A).erase a, (ξ - algebraMap A B μ)}) := by p2m_exact_reverting @_root_.P2MW.S_Ideal_isCompl_span_singleton_sub_algebraMap_of_aeval_cyclotomic_eq_zero.solution

end
