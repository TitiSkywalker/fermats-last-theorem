import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_image_connectedComponentIn_subset_diff_of_forall_mem_irreducibleComponents_image_ne

set_option autoImplicit false

universe u

theorem solution
    {X : Type u} [TopologicalSpace X] (Z₁ Z₂ : Set X)
    (hZ₁c : IsClosed Z₁) (hZ₂c : IsClosed Z₂) (hZ₁ : IsIrreducible Z₁) (hZ₂ : IsIrreducible Z₂)
    (hcov : Z₁ ∪ Z₂ = Set.univ) (h₁₂ : ¬ Z₁ ⊆ Z₂) (h₂₁ : ¬ Z₂ ⊆ Z₁)
    (τ : X ≃ₜ X) (hτ : ∀ Z ∈ irreducibleComponents X, τ '' Z ≠ Z)
    (U : Set X) (hτU : τ '' U = U) (p : X)
    (hU₁ : Z₁ ∩ U = connectedComponentIn U p) (hU₂ : Z₂ ∩ U = U \ connectedComponentIn U p) :
    ∀ y ∈ connectedComponentIn U p, τ y ∈ U \ connectedComponentIn U p := by
  classical

  have dich : ∀ T : Set X, IsIrreducible T → T ⊆ Z₁ ∨ T ⊆ Z₂ := fun T hT =>
    isPreirreducible_iff_isClosed_union_isClosed.mp hT.isPreirreducible Z₁ Z₂ hZ₁c hZ₂c (by rw [hcov]; exact Set.subset_univ _)

  have hZ₁m : Z₁ ∈ irreducibleComponents X := by
    refine ⟨hZ₁, fun T hT hle => ?_⟩
    rcases dich T hT with h | h
    · exact h
    · exact absurd (Set.Subset.trans hle h) h₁₂

  have himg : ∀ Z ∈ irreducibleComponents X, τ '' Z ∈ irreducibleComponents X := by
    intro Z hZ
    refine ⟨hZ.1.image τ τ.continuous.continuousOn, fun T hT hle => ?_⟩
    have h1 : Z ⊆ τ.symm '' T := by
      intro z hz
      exact ⟨τ z, hle ⟨z, hz, rfl⟩, τ.symm_apply_apply z⟩
    have h2 : τ.symm '' T ⊆ Z := hZ.2 (hT.image τ.symm τ.symm.continuous.continuousOn) h1
    intro t ht
    exact ⟨τ.symm t, h2 ⟨t, ht, rfl⟩, τ.apply_symm_apply t⟩

  have hτZ₁ : τ '' Z₁ ⊆ Z₂ := by
    rcases dich (τ '' Z₁) (hZ₁.image τ τ.continuous.continuousOn) with h | h
    · exfalso
      apply hτ Z₁ hZ₁m
      exact Set.Subset.antisymm h ((himg Z₁ hZ₁m).2 hZ₁ h)
    · exact h

  intro y hy
  have hy₁ : y ∈ Z₁ ∩ U := by rw [hU₁]; exact hy
  have hτy : τ y ∈ Z₂ ∩ U :=
    ⟨hτZ₁ ⟨y, hy₁.1, rfl⟩, by rw [← hτU]; exact ⟨y, hy₁.2, rfl⟩⟩
  rw [hU₂] at hτy
  exact hτy

end S_image_connectedComponentIn_subset_diff_of_forall_mem_irreducibleComponents_image_ne
end P2MW

-- merged from Theorems/Thm_image_connectedComponentIn_subset_diff_of_forall_mem_irreducibleComponents_image_ne.lean
section
set_option autoImplicit false

universe u

theorem image_connectedComponentIn_subset_diff_of_forall_mem_irreducibleComponents_image_ne
    {X : Type u} [TopologicalSpace X] (Z₁ Z₂ : Set X)
    (hZ₁c : IsClosed Z₁) (hZ₂c : IsClosed Z₂) (hZ₁ : IsIrreducible Z₁) (hZ₂ : IsIrreducible Z₂)
    (hcov : Z₁ ∪ Z₂ = Set.univ) (h₁₂ : ¬ Z₁ ⊆ Z₂) (h₂₁ : ¬ Z₂ ⊆ Z₁)
    (τ : X ≃ₜ X) (hτ : ∀ Z ∈ irreducibleComponents X, τ '' Z ≠ Z)
    (U : Set X) (hτU : τ '' U = U) (p : X)
    (hU₁ : Z₁ ∩ U = connectedComponentIn U p) (hU₂ : Z₂ ∩ U = U \ connectedComponentIn U p) :
    ∀ y ∈ connectedComponentIn U p, τ y ∈ U \ connectedComponentIn U p := by p2m_exact_reverting @_root_.P2MW.S_image_connectedComponentIn_subset_diff_of_forall_mem_irreducibleComponents_image_ne.solution

end
