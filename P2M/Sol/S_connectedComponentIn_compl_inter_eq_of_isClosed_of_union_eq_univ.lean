import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_connectedComponentIn_compl_inter_eq_of_isClosed_of_union_eq_univ

set_option autoImplicit false

theorem solution
    {X : Type*} [TopologicalSpace X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∪ B = Set.univ) (hA' : IsPreconnected (A \ B)) {e : X} (he : e ∈ A \ B) :
    connectedComponentIn (A ∩ B)ᶜ e = A ∩ (A ∩ B)ᶜ := by
  have hcov : ∀ x, x ∈ A ∨ x ∈ B := fun x => by
    have hx : x ∈ A ∪ B := hAB ▸ Set.mem_univ x
    exact hx
  have hdiff : A \ B = A ∩ (A ∩ B)ᶜ := by
    ext x
    simp only [Set.mem_diff, Set.mem_inter_iff, Set.mem_compl_iff, not_and]
    tauto
  have heU : e ∈ (A ∩ B)ᶜ := fun h => he.2 h.2
  apply Set.Subset.antisymm
  ·
    have hsub : connectedComponentIn (A ∩ B)ᶜ e ⊆ Bᶜ ∪ Aᶜ := by
      intro x hx
      have hxU := connectedComponentIn_subset _ _ hx
      simp only [Set.mem_compl_iff, Set.mem_inter_iff, not_and_or] at hxU
      rcases hxU with h | h
      · exact Or.inr h
      · exact Or.inl h
    have hdisj : Disjoint Bᶜ Aᶜ := by
      rw [Set.disjoint_iff]
      rintro x ⟨hxB, hxA⟩
      rcases hcov x with h | h
      · exact hxA h
      · exact hxB h
    rcases isPreconnected_connectedComponentIn.subset_or_subset hB.isOpen_compl hA.isOpen_compl hdisj hsub with h | h
    · intro x hx
      have hxB : x ∉ B := h hx
      have hxA : x ∈ A := (hcov x).resolve_right hxB
      exact ⟨hxA, fun hAB' => hxB hAB'.2⟩
    · exact absurd (h (mem_connectedComponentIn heU)) (fun h' => h' he.1)
  · rw [← hdiff]
    exact hA'.subset_connectedComponentIn he (fun x hx => fun h => hx.2 h.2)

end S_connectedComponentIn_compl_inter_eq_of_isClosed_of_union_eq_univ
end P2MW

-- merged from Theorems/Thm_connectedComponentIn_compl_inter_eq_of_isClosed_of_union_eq_univ.lean
section
set_option autoImplicit false

theorem connectedComponentIn_compl_inter_eq_of_isClosed_of_union_eq_univ
    {X : Type*} [TopologicalSpace X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∪ B = Set.univ) (hA' : IsPreconnected (A \ B)) {e : X} (he : e ∈ A \ B) :
    connectedComponentIn (A ∩ B)ᶜ e = A ∩ (A ∩ B)ᶜ := by p2m_exact_reverting @_root_.P2MW.S_connectedComponentIn_compl_inter_eq_of_isClosed_of_union_eq_univ.solution

end
