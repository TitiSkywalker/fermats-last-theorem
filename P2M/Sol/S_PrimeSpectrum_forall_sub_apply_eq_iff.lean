import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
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
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PrimeSpectrum_forall_sub_apply_eq_iff

set_option autoImplicit false

p2m_open "PrimeSpectrum P2MW.S_PrimeSpectrum_forall_sub_apply_eq_iff.PrimeSpectrum"

namespace PrimeSpectrum
p2m_export "PrimeSpectrum" "asIdeal isPrime"
p2m_open "PrimeSpectrum"

variable {R : Type*} [CommRing R] {ι : Type*}

private theorem forall_add_apply_eq_iff [Fintype ι] [AddCommGroup ι]
    (f g : PrimeSpectrum R → ι) (e e' : ι → R)
    (hfe : ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal)
    (hge : ∀ (i : ι) (x : PrimeSpectrum R), g x = i ↔ e' i ∉ x.asIdeal) :
    ∀ (k : ι) (x : PrimeSpectrum R), f x + g x = k ↔ (∑ i, e i * e' (k - i)) ∉ x.asIdeal := by
  classical
  intro k x
  have hf : e (f x) ∉ x.asIdeal := (hfe _ x).mp rfl
  have hg : e' (g x) ∉ x.asIdeal := (hge _ x).mp rfl

  have hterm : ∀ i, i ≠ f x → e i * e' (k - i) ∈ x.asIdeal := by
    intro i hi
    have : e i ∈ x.asIdeal := by
      by_contra h
      exact hi ((hfe i x).mpr h).symm
    exact x.asIdeal.mul_mem_right _ this
  have hsplit : (∑ i, e i * e' (k - i)) ∉ x.asIdeal ↔ e (f x) * e' (k - f x) ∉ x.asIdeal := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (f x))]
    have hrest : (∑ i ∈ Finset.univ.erase (f x), e i * e' (k - i)) ∈ x.asIdeal :=
      x.asIdeal.sum_mem fun i hi => hterm i (Finset.ne_of_mem_erase hi)
    constructor
    · intro h hmain
      exact h (x.asIdeal.add_mem hmain hrest)
    · intro h hsum
      exact h (by simpa using x.asIdeal.sub_mem hsum hrest)
  rw [hsplit]
  constructor
  · intro hk
    rw [← hk, add_sub_cancel_left]
    intro hmem
    rcases x.isPrime.mem_or_mem hmem with h | h
    · exact hf h
    · exact hg h
  · intro h
    have h2 : e' (k - f x) ∉ x.asIdeal := fun hm => h (x.asIdeal.mul_mem_left _ hm)
    have : g x = k - f x := (hge _ x).mpr h2
    rw [this, add_sub_cancel]

end PrimeSpectrum

theorem solution {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [AddCommGroup ι]
    (f g : PrimeSpectrum R → ι) (e e' : ι → R)
    (hfe : ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal)
    (hge : ∀ (i : ι) (x : PrimeSpectrum R), g x = i ↔ e' i ∉ x.asIdeal) :
    ∀ (k : ι) (x : PrimeSpectrum R), f x - g x = k ↔ (∑ i, e i * e' (i - k)) ∉ x.asIdeal := by
  have hneg : ∀ (i : ι) (x : PrimeSpectrum R), (-g x) = i ↔ e' (-i) ∉ x.asIdeal :=
    fun i x => by rw [← hge, neg_eq_iff_eq_neg]
  intro k x
  have := forall_add_apply_eq_iff f (fun x => -g x) e (fun i => e' (-i)) hfe hneg k x
  simp only [← sub_eq_add_neg, neg_sub] at this
  exact this

end S_PrimeSpectrum_forall_sub_apply_eq_iff
end P2MW

-- merged from Theorems/Thm_PrimeSpectrum_forall_sub_apply_eq_iff.lean
section
set_option autoImplicit false

open PrimeSpectrum

theorem PrimeSpectrum.forall_sub_apply_eq_iff {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [AddCommGroup ι]
    (f g : PrimeSpectrum R → ι) (e e' : ι → R)
    (hfe : ∀ (i : ι) (x : PrimeSpectrum R), f x = i ↔ e i ∉ x.asIdeal)
    (hge : ∀ (i : ι) (x : PrimeSpectrum R), g x = i ↔ e' i ∉ x.asIdeal) :
    ∀ (k : ι) (x : PrimeSpectrum R), f x - g x = k ↔ (∑ i, e i * e' (i - k)) ∉ x.asIdeal := by p2m_exact_reverting @_root_.P2MW.S_PrimeSpectrum_forall_sub_apply_eq_iff.solution

end
