import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PrimeSpectrum_exists_completeOrthogonalIdempotents_forall_apply_eq_iff

set_option autoImplicit false

open PrimeSpectrum

theorem solution
    {R : Type*} [CommRing R] {ι : Type*} [Fintype ι]
    (f : LocallyConstant (PrimeSpectrum R) ι) :
    ∃ e : ι → R, CompleteOrthogonalIdempotents e ∧
      ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal := by
  classical

  have hfib : ∀ i : ι, ∃ e : R, IsIdempotentElem e ∧ {x | f x = i} = (basicOpen e : Set (PrimeSpectrum R)) :=
    fun i => exists_idempotent_basicOpen_eq_of_isClopen (f.isLocallyConstant.isClopen_fiber i)
  choose e he hfe using hfib
  have hmem : ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal := fun i x => by
    have := congrArg (x ∈ ·) (hfe i)
    simpa using this

  have hortho : Pairwise (fun i j => e i * e j = 0) := by
    intro i j hij
    have hnil : IsNilpotent (e i * e j) := by
      rw [← basicOpen_eq_bot_iff]
      ext x
      simp only [basicOpen_mul, TopologicalSpace.Opens.coe_inf, Set.mem_inter_iff, SetLike.mem_coe,
        mem_basicOpen, TopologicalSpace.Opens.coe_bot, Set.mem_empty_iff_false, iff_false, not_and]
      intro hi hj
      exact hij (((hmem i x).mpr hi).symm.trans ((hmem j x).mpr hj))
    exact ((he i).mul (he j)).eq_zero_of_isNilpotent hnil
  have hoi : OrthogonalIdempotents e := ⟨he, hortho⟩

  have hsum : IsIdempotentElem (∑ i, e i) := hoi.isIdempotentElem_sum
  have hcov : ∀ x : PrimeSpectrum R, (∑ i, e i) ∉ x.asIdeal := by
    intro x hx
    have hi : e (f x) ∉ x.asIdeal := (hmem (f x) x).mp rfl
    apply hi

    have : e (f x) * ∑ i, e i = e (f x) := by
      rw [Finset.mul_sum, Finset.sum_eq_single (f x) (fun j _ hj => hoi.ortho (Ne.symm hj)) (by simp),
        (he _).eq]
    rw [← this]
    exact x.asIdeal.mul_mem_left _ hx
  have hcompl : IsNilpotent (1 - ∑ i, e i) := by
    rw [← basicOpen_eq_bot_iff]
    ext x
    simp only [SetLike.mem_coe, mem_basicOpen, TopologicalSpace.Opens.coe_bot, Set.mem_empty_iff_false,
      iff_false, not_not]

    have h0 : (∑ i, e i) * (1 - ∑ i, e i) = 0 := by rw [mul_sub, mul_one, hsum.eq, sub_self]
    rcases x.isPrime.mem_or_mem (h0 ▸ x.asIdeal.zero_mem : (∑ i, e i) * (1 - ∑ i, e i) ∈ x.asIdeal) with h | h
    · exact absurd h (hcov x)
    · exact h
  have hone : ∑ i, e i = 1 := by
    have := hsum.one_sub.eq_zero_of_isNilpotent hcompl
    exact (sub_eq_zero.mp this).symm
  exact ⟨e, ⟨hoi, hone⟩, hmem⟩

end S_PrimeSpectrum_exists_completeOrthogonalIdempotents_forall_apply_eq_iff
end P2MW

-- merged from Theorems/Thm_PrimeSpectrum_exists_completeOrthogonalIdempotents_forall_apply_eq_iff.lean
section
set_option autoImplicit false

open PrimeSpectrum

theorem PrimeSpectrum.exists_completeOrthogonalIdempotents_forall_apply_eq_iff
    {R : Type*} [CommRing R] {ι : Type*} [Fintype ι]
    (f : LocallyConstant (PrimeSpectrum R) ι) :
    ∃ e : ι → R, CompleteOrthogonalIdempotents e ∧
      ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal := by p2m_exact_reverting @_root_.P2MW.S_PrimeSpectrum_exists_completeOrthogonalIdempotents_forall_apply_eq_iff.solution

end
