import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_RingHom_exists_eq_sum_mul_of_forall_sum_mul_eq_zero_of_forall_mem_range

set_option autoImplicit false

theorem solution
    {k K : Type*} [Field k] [Field K] (φ : k →+* K) {X : Type*} {n : ℕ}
    (f : Fin n → X → K) (hf : ∀ i x, f i x ∈ Set.range φ)
    (c : Fin n → K) (hc : ∀ x, ∑ i, c i * f i x = 0) :
    ∃ (m : ℕ) (d : Fin m → K) (v : Fin m → Fin n → k),
      (∀ j x, ∑ i, φ (v j i) * f i x = 0) ∧ ∀ i, c i = ∑ j, d j * φ (v j i) := by
  classical
  letI : Algebra k K := φ.toAlgebra
  have hφ : ∀ a : k, φ a = algebraMap k K a := fun a => rfl

  choose g hg using hf

  let B := Module.Free.chooseBasis k K

  let S : Finset (Module.Free.ChooseBasisIndex k K) := Finset.univ.biUnion fun i => (B.repr (c i)).support
  let e : Fin S.card ≃ ↥S := S.equivFin.symm
  refine ⟨S.card, fun j => B (e j), fun j i => B.repr (c i) (e j), ?_, ?_⟩
  ·
    intro j x
    have h0 : ∑ i, (g i x) • c i = 0 := by
      rw [← hc x]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Algebra.smul_def, ← hφ, hg, mul_comm]
    have h1 := congrArg (fun y : K => B.repr y (e j)) h0
    simp only [map_sum, map_smul, map_zero, Finsupp.coe_zero, Pi.zero_apply, Finsupp.coe_finset_sum,
      Finset.sum_apply, Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul] at h1

    have h2 := congrArg φ h1
    rw [map_sum, map_zero] at h2
    rw [← h2]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_mul, hg, mul_comm]
  ·
    intro i
    have hsupp : (B.repr (c i)).support ⊆ S := by
      intro α hα
      exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, hα⟩
    calc c i = (B.repr (c i)).sum (fun α a => a • B α) := (B.linearCombination_repr (c i)).symm
      _ = ∑ α ∈ S, (B.repr (c i)) α • B α := by
          rw [Finsupp.sum]
          refine Finset.sum_subset hsupp fun α _ hα => ?_
          rw [Finsupp.notMem_support_iff.mp hα, zero_smul]
      _ = ∑ j : Fin S.card, (B.repr (c i)) (e j) • B (e j) := by
          rw [← Finset.sum_coe_sort S]
          exact (Equiv.sum_comp e (fun s : ↥S => (B.repr (c i)) s • B s)).symm
      _ = ∑ j, B (e j) * φ (B.repr (c i) (e j)) := by
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [Algebra.smul_def, ← hφ, mul_comm]

end S_RingHom_exists_eq_sum_mul_of_forall_sum_mul_eq_zero_of_forall_mem_range
end P2MW

-- merged from Theorems/Thm_RingHom_exists_eq_sum_mul_of_forall_sum_mul_eq_zero_of_forall_mem_range.lean
section
set_option autoImplicit false

theorem RingHom.exists_eq_sum_mul_of_forall_sum_mul_eq_zero_of_forall_mem_range
    {k K : Type*} [Field k] [Field K] (φ : k →+* K) {X : Type*} {n : ℕ}
    (f : Fin n → X → K) (hf : ∀ i x, f i x ∈ Set.range φ)
    (c : Fin n → K) (hc : ∀ x, ∑ i, c i * f i x = 0) :
    ∃ (m : ℕ) (d : Fin m → K) (v : Fin m → Fin n → k),
      (∀ j x, ∑ i, φ (v j i) * f i x = 0) ∧ ∀ i, c i = ∑ j, d j * φ (v j i) := by p2m_exact_reverting @_root_.P2MW.S_RingHom_exists_eq_sum_mul_of_forall_sum_mul_eq_zero_of_forall_mem_range.solution

end
