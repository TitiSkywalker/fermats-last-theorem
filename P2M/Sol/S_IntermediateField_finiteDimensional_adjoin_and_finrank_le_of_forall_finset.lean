import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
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
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Algebra.DirectSum.Algebra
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IntermediateField_finiteDimensional_adjoin_and_finrank_le_of_forall_finset

set_option autoImplicit false

open IntermediateField in
theorem solution
    {F : Type*} [Field F] {E : Type*} [Field E] [Algebra F E] (S : Set E) (n : ℕ)
    (hS : ∀ s : Finset E, (↑s : Set E) ⊆ S →
      FiniteDimensional F ↥(IntermediateField.adjoin F (↑s : Set E)) ∧
        Module.finrank F ↥(IntermediateField.adjoin F (↑s : Set E)) ≤ n) :
    FiniteDimensional F ↥(IntermediateField.adjoin F S) ∧ Module.finrank F ↥(IntermediateField.adjoin F S) ≤ n := by
  classical

  let D : Set ℕ := {d | ∃ s : Finset E, (↑s : Set E) ⊆ S ∧ Module.finrank F ↥(adjoin F (↑s : Set E)) = d}
  have hDne : D.Nonempty := ⟨_, ∅, by simp, rfl⟩
  have hDbdd : BddAbove D := ⟨n, by rintro d ⟨s, hs, rfl⟩; exact (hS s hs).2⟩
  obtain ⟨s₀, hs₀, hmax⟩ : ∃ s₀ : Finset E, (↑s₀ : Set E) ⊆ S ∧
      ∀ s : Finset E, (↑s : Set E) ⊆ S → Module.finrank F ↥(adjoin F (↑s : Set E)) ≤ Module.finrank F ↥(adjoin F (↑s₀ : Set E)) := by
    obtain ⟨s₀, hs₀, hd⟩ := Nat.sSup_mem hDne hDbdd
    exact ⟨s₀, hs₀, fun s hs => hd ▸ le_csSup hDbdd ⟨s, hs, rfl⟩⟩
  haveI hfin₀ : FiniteDimensional F ↥(adjoin F (↑s₀ : Set E)) := (hS s₀ hs₀).1

  have hsub : S ⊆ (adjoin F (↑s₀ : Set E) : Set E) := by
    intro x hx
    let s₁ : Finset E := insert x s₀
    have hs₁ : (↑s₁ : Set E) ⊆ S := by
      intro y hy
      rw [Finset.coe_insert, Set.mem_insert_iff] at hy
      rcases hy with rfl | hy
      · exact hx
      · exact hs₀ hy
    haveI hfin₁ : FiniteDimensional F ↥(adjoin F (↑s₁ : Set E)) := (hS s₁ hs₁).1
    have hle : adjoin F (↑s₀ : Set E) ≤ adjoin F (↑s₁ : Set E) :=
      adjoin.mono F _ _ (by rw [Finset.coe_insert]; exact Set.subset_insert _ _)
    have hdim : Module.finrank F ↥(adjoin F (↑s₁ : Set E)) ≤ Module.finrank F ↥(adjoin F (↑s₀ : Set E)) := hmax s₁ hs₁
    have heq : adjoin F (↑s₀ : Set E) = adjoin F (↑s₁ : Set E) :=
      IntermediateField.eq_of_le_of_finrank_le hle hdim
    have hx₁ : x ∈ adjoin F (↑s₁ : Set E) := subset_adjoin F _ (by rw [Finset.coe_insert]; exact Set.mem_insert _ _)
    rw [← heq] at hx₁
    exact hx₁
  have hSeq : adjoin F S = adjoin F (↑s₀ : Set E) :=
    le_antisymm (adjoin_le_iff.mpr hsub) (adjoin.mono F _ _ hs₀)
  rw [hSeq]
  exact ⟨hfin₀, (hS s₀ hs₀).2⟩

end S_IntermediateField_finiteDimensional_adjoin_and_finrank_le_of_forall_finset
end P2MW

-- merged from Theorems/Thm_IntermediateField_finiteDimensional_adjoin_and_finrank_le_of_forall_finset.lean
section
set_option autoImplicit false

theorem IntermediateField.finiteDimensional_adjoin_and_finrank_le_of_forall_finset
    {F : Type*} [Field F] {E : Type*} [Field E] [Algebra F E] (S : Set E) (n : ℕ)
    (hS : ∀ s : Finset E, (↑s : Set E) ⊆ S →
      FiniteDimensional F ↥(IntermediateField.adjoin F (↑s : Set E)) ∧
        Module.finrank F ↥(IntermediateField.adjoin F (↑s : Set E)) ≤ n) :
    FiniteDimensional F ↥(IntermediateField.adjoin F S) ∧ Module.finrank F ↥(IntermediateField.adjoin F S) ≤ n := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_finiteDimensional_adjoin_and_finrank_le_of_forall_finset.solution

end
