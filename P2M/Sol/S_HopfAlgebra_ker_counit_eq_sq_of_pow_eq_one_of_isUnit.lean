import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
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

namespace P2MW.S_HopfAlgebra_ker_counit_eq_sq_of_pow_eq_one_of_isUnit

universe u v

set_option autoImplicit false

open TensorProduct

namespace HopfAlgebra
p2m_open "HopfAlgebra"

variable {R : Type u} [CommRing R] {H : Type v} [CommRing H] [HopfAlgebra R H]

theorem comul_eq_tmul_one_add_one_tmul_add_sum (x : H) {ιr : Type*} (r : Coalgebra.Repr R x ιr)
    (hx : Coalgebra.counit (R := R) x = 0) :
    Coalgebra.comul (R := R) x = x ⊗ₜ[R] 1 + 1 ⊗ₜ[R] x +
      ∑ i ∈ r.index, (r.left i - algebraMap R H (Coalgebra.counit (r.left i))) ⊗ₜ[R]
        (r.right i - algebraMap R H (Coalgebra.counit (r.right i))) := by
  have h1 : ∑ i ∈ r.index, r.left i ⊗ₜ[R] r.right i = Coalgebra.comul x := r.eq
  have h2 : ∑ i ∈ r.index, algebraMap R H (Coalgebra.counit (r.left i)) ⊗ₜ[R] r.right i
      = (1 : H) ⊗ₜ[R] x := by
    have h := congrArg (LinearMap.rTensor H (Algebra.linearMap R H)) (Coalgebra.sum_counit_tmul_eq r)
    simpa only [map_sum, LinearMap.rTensor_tmul, Algebra.linearMap_apply, map_one] using h
  have h3 : ∑ i ∈ r.index, r.left i ⊗ₜ[R] algebraMap R H (Coalgebra.counit (r.right i))
      = x ⊗ₜ[R] (1 : H) := by
    have h := congrArg (LinearMap.lTensor H (Algebra.linearMap R H)) (Coalgebra.sum_tmul_counit_eq r)
    simpa only [map_sum, LinearMap.lTensor_tmul, Algebra.linearMap_apply, map_one] using h
  have h4 : ∑ i ∈ r.index, algebraMap R H (Coalgebra.counit (r.left i)) ⊗ₜ[R]
      algebraMap R H (Coalgebra.counit (r.right i)) = 0 := by
    have hε : ∑ i ∈ r.index, Coalgebra.counit (R := R) (r.left i) * Coalgebra.counit (r.right i)
        = Coalgebra.counit (R := R) x := by
      conv_rhs => rw [← Coalgebra.sum_counit_smul r]
      simp only [map_sum, map_smul, smul_eq_mul]
    calc ∑ i ∈ r.index, algebraMap R H (Coalgebra.counit (r.left i)) ⊗ₜ[R]
            algebraMap R H (Coalgebra.counit (r.right i))
          = ∑ i ∈ r.index, (Coalgebra.counit (R := R) (r.left i) * Coalgebra.counit (r.right i)) •
              ((1 : H) ⊗ₜ[R] (1 : H)) := by
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, smul_tmul_smul,
              mul_comm]
      _ = 0 := by rw [← Finset.sum_smul, hε, hx, zero_smul]
  simp only [sub_tmul, tmul_sub, Finset.sum_sub_distrib, h1, h2, h3, h4]
  abel

theorem ofConv_toConv_pow_apply_of_counit_eq_zero
    {T : Type v} [CommRing T] [Algebra R T] (π : H →ₐ[R] T)
    (hprod : ∀ a b : H, Coalgebra.counit (R := R) a = 0 → Coalgebra.counit (R := R) b = 0 →
      π a * π b = 0)
    (k : ℕ) (x : H) (hx : Coalgebra.counit (R := R) x = 0) :
    (WithConv.ofConv ((WithConv.toConv π : WithConv (H →ₐ[R] T)) ^ k)) x = (k : T) * π x := by
  induction k generalizing x with
  | zero =>
    rw [pow_zero, AlgHom.convOne_apply, hx, map_zero, Nat.cast_zero, zero_mul]
  | succ k ih =>
    rw [pow_succ, AlgHom.convMul_apply,
      comul_eq_tmul_one_add_one_tmul_add_sum x (Coalgebra.Repr.arbitrary R x) hx]
    simp only [map_add, map_sum, Algebra.TensorProduct.lift_tmul, map_one, mul_one, one_mul]
    have hvan : ∀ i ∈ (Coalgebra.Repr.arbitrary R x).index,
        (WithConv.ofConv ((WithConv.toConv π : WithConv (H →ₐ[R] T)) ^ k))
            ((Coalgebra.Repr.arbitrary R x).left i -
              algebraMap R H (Coalgebra.counit ((Coalgebra.Repr.arbitrary R x).left i))) *
          π ((Coalgebra.Repr.arbitrary R x).right i -
              algebraMap R H (Coalgebra.counit ((Coalgebra.Repr.arbitrary R x).right i))) = 0 := by
      intro i _
      have ha : Coalgebra.counit (R := R) ((Coalgebra.Repr.arbitrary R x).left i -
          algebraMap R H (Coalgebra.counit ((Coalgebra.Repr.arbitrary R x).left i))) = 0 := by
        rw [map_sub, Bialgebra.counit_algebraMap, sub_self]
      have hb : Coalgebra.counit (R := R) ((Coalgebra.Repr.arbitrary R x).right i -
          algebraMap R H (Coalgebra.counit ((Coalgebra.Repr.arbitrary R x).right i))) = 0 := by
        rw [map_sub, Bialgebra.counit_algebraMap, sub_self]
      rw [ih _ ha, mul_assoc, hprod _ _ ha hb, mul_zero]
    rw [Finset.sum_eq_zero hvan, add_zero, ih x hx, Nat.cast_succ]
    ring

end HopfAlgebra

open TensorProduct in

theorem solution
    {R : Type u} [CommRing R] {H : Type v} [CommRing H] [HopfAlgebra R H]
    (n : ℕ) (hn : IsUnit (n : R))
    (hH : ∀ (T : Type v) [CommRing T] [Algebra R T] (f : WithConv (H →ₐ[R] T)), f ^ n = 1) :
    RingHom.ker (Bialgebra.counitAlgHom R H) = RingHom.ker (Bialgebra.counitAlgHom R H) ^ 2 := by
  set I : Ideal H := RingHom.ker (Bialgebra.counitAlgHom R H) with hI
  refine le_antisymm ?_ (Ideal.pow_le_self two_ne_zero)
  intro x hx
  have hx0 : Coalgebra.counit (R := R) x = 0 := by
    rwa [hI, RingHom.mem_ker, Bialgebra.counitAlgHom_apply] at hx

  have hprod : ∀ a b : H, Coalgebra.counit (R := R) a = 0 → Coalgebra.counit (R := R) b = 0 →
      Ideal.Quotient.mkₐ R (I ^ 2) a * Ideal.Quotient.mkₐ R (I ^ 2) b = 0 := fun a b ha hb => by
    rw [← map_mul, Ideal.Quotient.mkₐ_eq_mk, Ideal.Quotient.eq_zero_iff_mem, pow_two]
    refine Ideal.mul_mem_mul ?_ ?_
    · rw [hI, RingHom.mem_ker, Bialgebra.counitAlgHom_apply]; exact ha
    · rw [hI, RingHom.mem_ker, Bialgebra.counitAlgHom_apply]; exact hb
  have key := HopfAlgebra.ofConv_toConv_pow_apply_of_counit_eq_zero (R := R) (Ideal.Quotient.mkₐ R (I ^ 2))
    hprod n x hx0
  rw [hH (H ⧸ I ^ 2) _, AlgHom.convOne_apply, hx0, map_zero] at key

  have hu : IsUnit ((n : H ⧸ I ^ 2)) := by
    rw [← map_natCast (algebraMap R (H ⧸ I ^ 2))]
    exact hn.map _
  have hπ : Ideal.Quotient.mkₐ R (I ^ 2) x = 0 := (hu.mul_right_eq_zero).mp key.symm
  rwa [Ideal.Quotient.mkₐ_eq_mk, Ideal.Quotient.eq_zero_iff_mem] at hπ

end S_HopfAlgebra_ker_counit_eq_sq_of_pow_eq_one_of_isUnit
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_ker_counit_eq_sq_of_pow_eq_one_of_isUnit.lean
section
set_option autoImplicit false

universe u v

theorem HopfAlgebra.ker_counit_eq_sq_of_pow_eq_one_of_isUnit
    {R : Type u} [CommRing R] {H : Type v} [CommRing H] [HopfAlgebra R H]
    (n : ℕ) (hn : IsUnit (n : R))
    (hH : ∀ (T : Type v) [CommRing T] [Algebra R T] (f : WithConv (H →ₐ[R] T)), f ^ n = 1) :
    RingHom.ker (Bialgebra.counitAlgHom R H) = RingHom.ker (Bialgebra.counitAlgHom R H) ^ 2 := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_ker_counit_eq_sq_of_pow_eq_one_of_isUnit.solution

end
