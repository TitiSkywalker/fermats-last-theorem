import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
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
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_linearMap_apply_mul_eq_zero_imp_of_isReduced

namespace P2MFrobeniusOfReduced

open Module

variable {K A : Type*} [Field K] [CommRing A] [Algebra K A]

theorem exists_dual_apply_ne_zero {V : Type*} [AddCommGroup V] [Module K V] {v : V} (hv : v ≠ 0) :
    ∃ μ : V →ₗ[K] K, μ v ≠ 0 := by
  by_contra h
  exact hv ((Module.forall_dual_apply_eq_zero_iff K v).mp fun μ => not_not.mp (not_exists.mp h μ))

theorem eq_zero_of_forall_mem_maximal [IsArtinianRing A] [IsReduced A] {x : A}
    (hx : ∀ I : MaximalSpectrum A, x ∈ I.asIdeal) : x = 0 := by
  have hjac : x ∈ Ideal.jacobson (⊥ : Ideal A) := by
    refine Ideal.mem_sInf.mpr ?_
    rintro J ⟨-, hJ⟩
    exact hx ⟨J, hJ⟩
  rw [IsArtinianRing.jacobson_eq_radical] at hjac
  have hnil : IsNilpotent x := (mem_nilradical (R := A)).mp hjac
  exact hnil.eq_zero

variable (K A) in
theorem main [FiniteDimensional K A] [IsReduced A] :
    ∃ l : A →ₗ[K] K, ∀ x : A, (∀ y : A, l (x * y) = 0) → x = 0 := by
  classical
  haveI : IsArtinianRing A := IsArtinianRing.of_finite K A
  haveI : Fintype (MaximalSpectrum A) := Fintype.ofFinite _

  have hμ : ∀ I : MaximalSpectrum A,
      ∃ μ : (A ⧸ I.asIdeal) →ₗ[K] K, μ 1 ≠ 0 := by
    intro I
    haveI : Nontrivial (A ⧸ I.asIdeal) := Ideal.Quotient.nontrivial_iff.mpr I.isMaximal.ne_top
    exact exists_dual_apply_ne_zero one_ne_zero
  choose μ hμ using hμ

  let π : ∀ I : MaximalSpectrum A, A →ₗ[K] A ⧸ I.asIdeal :=
    fun I => (Ideal.Quotient.mkₐ K I.asIdeal).toLinearMap
  have hπ : ∀ (I : MaximalSpectrum A) (x : A), π I x = Ideal.Quotient.mk I.asIdeal x := fun I x => rfl
  refine ⟨∑ I, (μ I).comp (π I), fun x hx => ?_⟩

  refine eq_zero_of_forall_mem_maximal fun I => ?_
  haveI : I.asIdeal.IsMaximal := I.isMaximal
  by_contra hxI

  set u : A ⧸ I.asIdeal := Ideal.Quotient.mk I.asIdeal x with hu
  have hu0 : u ≠ 0 := fun h => hxI (Ideal.Quotient.eq_zero_iff_mem.mp h)
  letI : Field (A ⧸ I.asIdeal) := Ideal.Quotient.field I.asIdeal

  have hzero : ∀ z : A ⧸ I.asIdeal, μ I z = 0 := by
    intro z

    have hcop : Pairwise (Function.onFun IsCoprime fun J : MaximalSpectrum A => J.asIdeal) :=
      fun J J' hJJ' => MaximalSpectrum.isCoprime_of_ne hJJ'
    obtain ⟨y, hy⟩ := Ideal.pi_quotient_surjective hcop
      (Function.update (0 : ∀ J : MaximalSpectrum A, A ⧸ J.asIdeal) I (u⁻¹ * z))
    have hyI : Ideal.Quotient.mk I.asIdeal y = u⁻¹ * z := by
      rw [hy I, Function.update_self]
    have hyJ : ∀ J : MaximalSpectrum A, J ≠ I → Ideal.Quotient.mk J.asIdeal y = 0 := by
      intro J hJ
      rw [hy J, Function.update_of_ne hJ, Pi.zero_apply]

    have hl := hx y
    simp only [LinearMap.coe_sum, Finset.sum_apply, LinearMap.comp_apply, hπ, map_mul] at hl
    rw [Finset.sum_eq_single I] at hl
    · rw [hyI, ← hu, ← mul_assoc, mul_inv_cancel₀ hu0, one_mul] at hl
      exact hl
    · intro J _ hJ
      rw [hyJ J hJ, mul_zero, map_zero]
    · intro h
      exact absurd (Finset.mem_univ I) h
  exact hμ I (hzero 1)

end P2MFrobeniusOfReduced

theorem solution
    (K A : Type*) [Field K] [CommRing A] [Algebra K A] [FiniteDimensional K A] [IsReduced A] :
    ∃ l : A →ₗ[K] K, ∀ x : A, (∀ y : A, l (x * y) = 0) → x = 0 :=
  P2MFrobeniusOfReduced.main K A

end S_Algebra_exists_linearMap_apply_mul_eq_zero_imp_of_isReduced
end P2MW

-- merged from Theorems/Thm_Algebra_exists_linearMap_apply_mul_eq_zero_imp_of_isReduced.lean
section
theorem Algebra.exists_linearMap_apply_mul_eq_zero_imp_of_isReduced
    (K A : Type*) [Field K] [CommRing A] [Algebra K A] [FiniteDimensional K A] [IsReduced A] :
    ∃ l : A →ₗ[K] K, ∀ x : A, (∀ y : A, l (x * y) = 0) → x = 0 := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_linearMap_apply_mul_eq_zero_imp_of_isReduced.solution

end
