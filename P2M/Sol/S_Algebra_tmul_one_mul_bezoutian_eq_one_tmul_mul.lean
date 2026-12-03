import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_tmul_one_mul_bezoutian_eq_one_tmul_mul

set_option autoImplicit false
set_option maxHeartbeats 1600000

open scoped TensorProduct

namespace Ws47
namespace DLB

theorem adjugate_mulVec_mulVec {n : Type*} [Fintype n] [DecidableEq n] {S : Type*} [CommRing S]
    (A : Matrix n n S) (v : n → S) : A.adjugate.mulVec (A.mulVec v) = A.det • v := by
  rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul]
  ext i
  simp [Matrix.mulVec, dotProduct, Matrix.smul_apply, Matrix.one_apply, Finset.sum_ite_eq, ite_mul]

theorem map_det_mul_map_eq_zero {R P B : Type*} [CommRing R] [CommRing P] [Algebra R P] [Semiring B] [Algebra R B]
    (π : P ⊗[R] P →ₐ[R] B) {m : ℕ} (x f : Fin m → P) (a : Fin m → Fin m → P ⊗[R] P)
    (ha : ∀ i, f i ⊗ₜ[R] (1 : P) - (1 : P) ⊗ₜ[R] f i = ∑ j, a i j * (x j ⊗ₜ[R] 1 - 1 ⊗ₜ[R] x j))
    (hf : ∀ i, π (f i ⊗ₜ[R] (1 : P) - (1 : P) ⊗ₜ[R] f i) = 0) (j : Fin m) :
    π (Matrix.det (Matrix.of a)) * π (x j ⊗ₜ[R] 1 - 1 ⊗ₜ[R] x j) = 0 := by
  classical
  have hmat : (Matrix.of a).mulVec (fun j => x j ⊗ₜ[R] (1 : P) - 1 ⊗ₜ[R] x j) = fun i => f i ⊗ₜ[R] 1 - 1 ⊗ₜ[R] f i := by
    funext i
    simp only [Matrix.mulVec, dotProduct, Matrix.of_apply]
    exact (ha i).symm
  have hcramer : Matrix.det (Matrix.of a) * (x j ⊗ₜ[R] (1 : P) - 1 ⊗ₜ[R] x j) =
      ∑ i, (Matrix.of a).adjugate j i * (f i ⊗ₜ[R] 1 - 1 ⊗ₜ[R] f i) := by
    have h := congrArg (fun v => v j) (adjugate_mulVec_mulVec (Matrix.of a) (fun j => x j ⊗ₜ[R] (1 : P) - 1 ⊗ₜ[R] x j))
    simp only [Pi.smul_apply, smul_eq_mul] at h
    rw [← h, hmat]
    rfl
  rw [← map_mul, hcramer, map_sum]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [map_mul, hf, mul_zero]

theorem balanced_of_adjoin {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] (Δ : A ⊗[R] A) (S : Set A)
    (hS : Algebra.adjoin R S = ⊤) (hgen : ∀ x ∈ S, (x ⊗ₜ[R] (1 : A)) * Δ = ((1 : A) ⊗ₜ[R] x) * Δ) (s : A) :
    (s ⊗ₜ[R] (1 : A)) * Δ = ((1 : A) ⊗ₜ[R] s) * Δ := by
  have hs : s ∈ Algebra.adjoin R S := by rw [hS]; exact Algebra.mem_top
  induction hs using Algebra.adjoin_induction with
  | mem x hx => exact hgen x hx
  | algebraMap r =>
    rw [Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul]
  | add x y _ _ hx hy =>
    rw [TensorProduct.add_tmul, TensorProduct.tmul_add, add_mul, add_mul, hx, hy]
  | mul x y _ _ hx hy =>
    have e1 : ((x * y) ⊗ₜ[R] (1 : A)) = (x ⊗ₜ[R] (1 : A)) * (y ⊗ₜ[R] (1 : A)) := by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one]
    have e2 : ((1 : A) ⊗ₜ[R] (x * y)) = ((1 : A) ⊗ₜ[R] x) * ((1 : A) ⊗ₜ[R] y) := by
      rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one]
    rw [e1, e2, mul_assoc, hy, ← mul_assoc, mul_comm (x ⊗ₜ[R] (1 : A)), mul_assoc, hx, ← mul_assoc,
      mul_comm ((1 : A) ⊗ₜ[R] y) ((1 : A) ⊗ₜ[R] x)]

end Ws47.DLB

theorem solution
    (R : Type*) [CommRing R] {m : ℕ} (f : Fin m → MvPolynomial (Fin m) R)
    (a : Fin m → Fin m → MvPolynomial (Fin m) R ⊗[R] MvPolynomial (Fin m) R)
    (ha : ∀ i, f i ⊗ₜ[R] (1 : MvPolynomial (Fin m) R) - (1 : MvPolynomial (Fin m) R) ⊗ₜ[R] f i =
      ∑ j, a i j * (MvPolynomial.X j ⊗ₜ[R] 1 - 1 ⊗ₜ[R] MvPolynomial.X j))
    (s : MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f)) :
    (s ⊗ₜ[R] (1 : MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f))) *
        Algebra.TensorProduct.map (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f)))
          (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f))) (Matrix.det (Matrix.of a)) =
      ((1 : MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f)) ⊗ₜ[R] s) *
        Algebra.TensorProduct.map (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f)))
          (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f))) (Matrix.det (Matrix.of a)) := by
  classical
  refine Ws47.DLB.balanced_of_adjoin _
    (Set.range fun j : Fin m => (Ideal.Quotient.mk (Ideal.span (Set.range f)) (MvPolynomial.X j)))
    ?_ ?_ s
  ·
    rw [eq_top_iff]
    rintro y -
    obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective y
    have hp : p ∈ Algebra.adjoin R (Set.range (MvPolynomial.X : Fin m → MvPolynomial (Fin m) R)) := by
      rw [MvPolynomial.adjoin_range_X]; exact Algebra.mem_top
    have hrange : (Set.range fun j : Fin m => (Ideal.Quotient.mk (Ideal.span (Set.range f)) (MvPolynomial.X j))) =
        (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f))) '' Set.range (MvPolynomial.X : Fin m → MvPolynomial (Fin m) R) := by
      ext y; simp [Ideal.Quotient.mkₐ_eq_mk]
    rw [hrange, ← AlgHom.map_adjoin]
    exact ⟨p, hp, rfl⟩
  · rintro _ ⟨j, rfl⟩
    have h := Ws47.DLB.map_det_mul_map_eq_zero
      (Algebra.TensorProduct.map (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f))) (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f))))
      MvPolynomial.X f a ha (fun i => ?_) j
    · rw [map_sub, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul] at h
      simp only [map_one, Ideal.Quotient.mkₐ_eq_mk] at h ⊢
      linear_combination h
    · rw [map_sub, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul]
      simp only [map_one, Ideal.Quotient.mkₐ_eq_mk]
      have hfi : Ideal.Quotient.mk (Ideal.span (Set.range f)) (f i) = 0 :=
        Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span ⟨i, rfl⟩)
      rw [hfi, TensorProduct.zero_tmul, TensorProduct.tmul_zero, sub_self]

end S_Algebra_tmul_one_mul_bezoutian_eq_one_tmul_mul
end P2MW

-- merged from Theorems/Thm_Algebra_tmul_one_mul_bezoutian_eq_one_tmul_mul.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Algebra.tmul_one_mul_bezoutian_eq_one_tmul_mul
    (R : Type*) [CommRing R] {m : ℕ} (f : Fin m → MvPolynomial (Fin m) R)
    (a : Fin m → Fin m → MvPolynomial (Fin m) R ⊗[R] MvPolynomial (Fin m) R)
    (ha : ∀ i, f i ⊗ₜ[R] (1 : MvPolynomial (Fin m) R) - (1 : MvPolynomial (Fin m) R) ⊗ₜ[R] f i =
      ∑ j, a i j * (MvPolynomial.X j ⊗ₜ[R] 1 - 1 ⊗ₜ[R] MvPolynomial.X j))
    (s : MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f)) :
    (s ⊗ₜ[R] (1 : MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f))) *
        Algebra.TensorProduct.map (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f)))
          (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f))) (Matrix.det (Matrix.of a)) =
      ((1 : MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range f)) ⊗ₜ[R] s) *
        Algebra.TensorProduct.map (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f)))
          (Ideal.Quotient.mkₐ R (Ideal.span (Set.range f))) (Matrix.det (Matrix.of a)) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_tmul_one_mul_bezoutian_eq_one_tmul_mul.solution

end
