import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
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
import Mathlib.SetTheory.Ordinal.Rank
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_exists_pow_smul_ker_eq_zero_and_pow_smul_le_range_of_forall_exists_pow_smul

set_option autoImplicit false

universe u v w

namespace K72WS

open PrimeSpectrum

variable {R : Type u} [CommRing R]

theorem exists_pow_le_annihilator_of_support_subset
    {K : Type v} [AddCommGroup K] [Module R K] [Module.Finite R K]
    {J : Ideal R} (hJ : J.FG) (h : Module.support R K ⊆ zeroLocus (J : Set R)) :
    ∃ n : ℕ, J ^ n ≤ Module.annihilator R K := by
  rw [Module.support_eq_zeroLocus, zeroLocus_subset_zeroLocus_iff] at h
  exact Ideal.exists_pow_le_of_le_radical_of_fg h hJ

theorem support_subset_zeroLocus_of_forall_exists_pow_smul_eq_zero
    {K : Type v} [AddCommGroup K] [Module R K]
    {s : Set R} (h : ∀ a ∈ s, ∀ x : K, ∃ k : ℕ, a ^ k • x = 0) :
    Module.support R K ⊆ zeroLocus s := by
  intro p hp a ha
  have key : Module.support R K ⊆ zeroLocus {a} := by
    rw [← LocalizedModule.subsingleton_iff_support_subset, LocalizedModule.subsingleton_iff]
    intro m
    obtain ⟨k, hk⟩ := h a ha m
    exact ⟨a ^ k, ⟨k, rfl⟩, hk⟩
  exact key hp (Set.mem_singleton a)

theorem exists_pow_le_annihilator_of_forall_exists_pow_smul_eq_zero
    {K : Type v} [AddCommGroup K] [Module R K] [Module.Finite R K]
    {J : Ideal R} (hJ : J.FG) {s : Set R} (hs : Ideal.span s = J)
    (h : ∀ a ∈ s, ∀ x : K, ∃ k : ℕ, a ^ k • x = 0) :
    ∃ n : ℕ, J ^ n ≤ Module.annihilator R K := by
  apply exists_pow_le_annihilator_of_support_subset hJ
  rw [← hs, zeroLocus_span]
  exact support_subset_zeroLocus_of_forall_exists_pow_smul_eq_zero h

end K72WS

theorem solution
    {R : Type u} [CommRing R] (S : Finset R) (J : Ideal R) (hJ : Ideal.span (S : Set R) = J)
    {M : Type v} [AddCommGroup M] [Module R M] {N : Type w} [AddCommGroup N] [Module R N]
    (u : M →ₗ[R] N)
    (hker : (LinearMap.ker u).FG) (hcoker : Module.Finite R (N ⧸ LinearMap.range u))
    (hk : ∀ a ∈ S, ∀ x : M, u x = 0 → ∃ k : ℕ, a ^ k • x = 0)
    (hc : ∀ a ∈ S, ∀ y : N, ∃ (k : ℕ) (x : M), u x = a ^ k • y) :
    ∃ N₀ : ℕ,
      (∀ x : M, u x = 0 → ∀ a ∈ J ^ N₀, a • x = 0) ∧
      (∀ (y : N), ∀ a ∈ J ^ N₀, ∃ x : M, u x = a • y) := by
  have hJfg : J.FG := ⟨S, hJ⟩
  haveI : Module.Finite R (LinearMap.ker u) := Module.Finite.iff_fg.mpr hker
  haveI : Module.Finite R (N ⧸ LinearMap.range u) := hcoker
  obtain ⟨n₁, hn₁⟩ := K72WS.exists_pow_le_annihilator_of_forall_exists_pow_smul_eq_zero
    (K := LinearMap.ker u) hJfg hJ (fun a ha x => by
      obtain ⟨k, hk'⟩ := hk a (Finset.mem_coe.mp ha) x.1 x.2
      exact ⟨k, Subtype.ext (by simpa using hk')⟩)
  obtain ⟨n₂, hn₂⟩ := K72WS.exists_pow_le_annihilator_of_forall_exists_pow_smul_eq_zero
    (K := N ⧸ LinearMap.range u) hJfg hJ (fun a ha y => by
      induction y using Submodule.Quotient.induction_on with
      | H y =>
        obtain ⟨k, x, hx⟩ := hc a (Finset.mem_coe.mp ha) y
        refine ⟨k, ?_⟩
        rw [← Submodule.Quotient.mk_smul, ← hx, Submodule.Quotient.mk_eq_zero]
        exact LinearMap.mem_range_self u x)
  refine ⟨n₁ + n₂, ?_, ?_⟩
  · intro x hx a ha
    have ha' : a ∈ Module.annihilator R (LinearMap.ker u) :=
      hn₁ (Ideal.pow_le_pow_right (Nat.le_add_right n₁ n₂) ha)
    have := Module.mem_annihilator.mp ha' ⟨x, hx⟩
    simpa using congrArg Subtype.val this
  · intro y a ha
    have ha' : a ∈ Module.annihilator R (N ⧸ LinearMap.range u) :=
      hn₂ (Ideal.pow_le_pow_right (Nat.le_add_left n₂ n₁) ha)
    have := Module.mem_annihilator.mp ha' (Submodule.Quotient.mk y)
    rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero, LinearMap.mem_range] at this
    exact this

end S_Module_exists_pow_smul_ker_eq_zero_and_pow_smul_le_range_of_forall_exists_pow_smul
end P2MW

-- merged from Theorems/Thm_Module_exists_pow_smul_ker_eq_zero_and_pow_smul_le_range_of_forall_exists_pow_smul.lean
section
set_option autoImplicit false

universe u v w

theorem Module.exists_pow_smul_ker_eq_zero_and_pow_smul_le_range_of_forall_exists_pow_smul
    {R : Type u} [CommRing R] (S : Finset R) (J : Ideal R) (hJ : Ideal.span (S : Set R) = J)
    {M : Type v} [AddCommGroup M] [Module R M] {N : Type w} [AddCommGroup N] [Module R N]
    (u : M →ₗ[R] N)
    (hker : (LinearMap.ker u).FG) (hcoker : Module.Finite R (N ⧸ LinearMap.range u))
    (hk : ∀ a ∈ S, ∀ x : M, u x = 0 → ∃ k : ℕ, a ^ k • x = 0)
    (hc : ∀ a ∈ S, ∀ y : N, ∃ (k : ℕ) (x : M), u x = a ^ k • y) :
    ∃ N₀ : ℕ,
      (∀ x : M, u x = 0 → ∀ a ∈ J ^ N₀, a • x = 0) ∧
      (∀ (y : N), ∀ a ∈ J ^ N₀, ∃ x : M, u x = a • y) := by p2m_exact_reverting @_root_.P2MW.S_Module_exists_pow_smul_ker_eq_zero_and_pow_smul_le_range_of_forall_exists_pow_smul.solution

end
