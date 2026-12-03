import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.DirectSum
import Mathlib.Algebra.Lie.Graded
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Noetherian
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_finrank_torsionBy_X_pow_sub_one_eq_sum_finrank_torsionBy_cyclotomic

set_option autoImplicit false
universe u v
open Polynomial Module
open scoped DirectSum
set_option maxHeartbeats 4000000

theorem solution
    {M : Type u} [AddCommGroup M] [Module ℚ[X] M] [Module ℚ M] [IsScalarTower ℚ ℚ[X] M] [FiniteDimensional ℚ M]
    {e : ℕ} (he : 0 < e) :
    Module.finrank ℚ (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)) =
      ∑ d ∈ e.divisors, Module.finrank ℚ (Submodule.torsionBy ℚ[X] M (cyclotomic d ℚ)) := by
  classical
  have hprod : ∏ d ∈ e.divisors, cyclotomic d ℚ = (X : ℚ[X]) ^ e - 1 := prod_cyclotomic_eq_X_pow_sub_one he ℚ
  have hcop : (e.divisors : Set ℕ).Pairwise (Function.onFun IsCoprime fun d => cyclotomic d ℚ) :=
    fun i _ j _ hij => cyclotomic.isCoprime_rat hij

  have hTtors : Module.IsTorsionBy ℚ[X] (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)) (∏ d ∈ e.divisors, cyclotomic d ℚ) := by
    intro x
    rw [hprod]
    exact Subtype.ext x.2
  have hint := Submodule.torsionBy_isInternal hcop hTtors

  haveI hTfin : Module.Finite ℚ (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)) :=
    Module.Finite.of_injective ((Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)).subtype.restrictScalars ℚ) Subtype.val_injective
  haveI : ∀ d : e.divisors, Module.Finite ℚ
      (Submodule.torsionBy ℚ[X] (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)) (cyclotomic d ℚ)) := fun d =>
    Module.Finite.of_injective ((Submodule.torsionBy ℚ[X] (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1))
      (cyclotomic d ℚ)).subtype.restrictScalars ℚ) Subtype.val_injective
  haveI : ∀ d : e.divisors, Module.Free ℚ
      (Submodule.torsionBy ℚ[X] (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)) (cyclotomic d ℚ)) := fun d =>
    Module.Free.of_divisionRing ℚ (Submodule.torsionBy ℚ[X] (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)) (cyclotomic d ℚ))

  let eqv := (LinearEquiv.ofBijective (DirectSum.coeLinearMap fun d : e.divisors =>
      Submodule.torsionBy ℚ[X] (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)) (cyclotomic d ℚ)) hint).symm
  have hfr := (eqv.restrictScalars ℚ).finrank_eq
  rw [Module.finrank_directSum] at hfr
  rw [hfr, ← Finset.sum_coe_sort e.divisors]
  refine Finset.sum_congr rfl fun d _ => ?_

  have hle : Submodule.torsionBy ℚ[X] M (cyclotomic d ℚ) ≤ Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1) := by
    intro x hx
    rw [Submodule.mem_torsionBy_iff] at hx ⊢
    obtain ⟨c, hc⟩ : cyclotomic (d : ℕ) ℚ ∣ (X : ℚ[X]) ^ e - 1 := by
      rw [← hprod]; exact Finset.dvd_prod_of_mem _ d.2
    rw [hc, mul_comm, mul_smul, hx, smul_zero]
  have heq : Submodule.torsionBy ℚ[X] (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)) (cyclotomic d ℚ) =
      (Submodule.torsionBy ℚ[X] M (cyclotomic d ℚ)).comap (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)).subtype := by
    ext x
    simp only [Submodule.mem_torsionBy_iff, Submodule.mem_comap, Submodule.subtype_apply]
    constructor
    · intro h; have := congrArg Subtype.val h; simpa using this
    · intro h; exact Subtype.ext (by simpa using h)
  rw [heq]
  exact ((Submodule.comapSubtypeEquivOfLe hle).restrictScalars ℚ).finrank_eq

end S_Polynomial_finrank_torsionBy_X_pow_sub_one_eq_sum_finrank_torsionBy_cyclotomic
end P2MW

-- merged from Theorems/Thm_Polynomial_finrank_torsionBy_X_pow_sub_one_eq_sum_finrank_torsionBy_cyclotomic.lean
section
set_option autoImplicit false
universe u v
open Polynomial Module
open scoped DirectSum
theorem Polynomial.finrank_torsionBy_X_pow_sub_one_eq_sum_finrank_torsionBy_cyclotomic
    {M : Type u} [AddCommGroup M] [Module ℚ[X] M] [Module ℚ M] [IsScalarTower ℚ ℚ[X] M] [FiniteDimensional ℚ M]
    {e : ℕ} (he : 0 < e) :
    Module.finrank ℚ (Submodule.torsionBy ℚ[X] M ((X : ℚ[X]) ^ e - 1)) =
      ∑ d ∈ e.divisors, Module.finrank ℚ (Submodule.torsionBy ℚ[X] M (cyclotomic d ℚ)) := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_finrank_torsionBy_X_pow_sub_one_eq_sum_finrank_torsionBy_cyclotomic.solution

end
