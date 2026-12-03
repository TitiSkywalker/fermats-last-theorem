import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Coalgebra.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LinearEquiv_exists_equiv_forall_dual_eq_comp_symm_and_comp_eq_of_dual_equiv_forall_comp_eq

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    (R : Type*) [CommRing R] (k : Type*) [CommRing k] [Algebra R k]
    (Ω : Type*) [AddCommGroup Ω] [Module R Ω] [Module.Finite R Ω] [Module.Free R Ω]
    (S : Type*) [AddCommGroup S] [Module R S] [Module.Finite R S] [Module.Free R S]
    {ι : Type*} (a : ι → (Ω →ₗ[R] Ω)) (s : ι → (S →ₗ[R] S))
    (τ : Module.Dual R Ω ≃ₗ[R] Module.Dual R S)
    (hτ : ∀ (t : ι) (D : Module.Dual R Ω), τ (D ∘ₗ a t) = (τ D) ∘ₗ s t) :
    ∃ θ : Ω ≃ₗ[R] S,
      (∀ D : Module.Dual R Ω, τ D = D ∘ₗ (θ.symm : S →ₗ[R] Ω)) ∧
      (∀ t : ι, (θ : Ω →ₗ[R] S) ∘ₗ a t = s t ∘ₗ (θ : Ω →ₗ[R] S)) ∧
      ∃ Ξ : k ⊗[R] Ω ≃ₗ[k] k ⊗[R] S,
        (∀ (c : k) (x : Ω), Ξ (c ⊗ₜ x) = c ⊗ₜ θ x) ∧
        ∀ t : ι, (Ξ : k ⊗[R] Ω →ₗ[k] k ⊗[R] S) ∘ₗ (a t).baseChange k =
          (s t).baseChange k ∘ₗ (Ξ : k ⊗[R] Ω →ₗ[k] k ⊗[R] S) := by
  classical

  let ψ : S ≃ₗ[R] Ω :=
    (Module.evalEquiv R S).trans (τ.dualMap.trans (Module.evalEquiv R Ω).symm)
  have hψ : ∀ (D : Module.Dual R Ω) (y : S), D (ψ y) = τ D y := by
    intro D y
    simp [ψ, Module.apply_evalEquiv_symm_apply, LinearEquiv.dualMap_apply, Module.Dual.eval_apply]

  have key : ∀ (t : ι) (y : S), a t (ψ y) = ψ (s t y) := by
    intro t y
    apply (Module.evalEquiv R Ω).injective
    ext D
    simp only [Module.evalEquiv_apply, Module.Dual.eval_apply]
    calc D (a t (ψ y)) = (D ∘ₗ a t) (ψ y) := rfl
      _ = τ (D ∘ₗ a t) y := hψ _ _
      _ = (τ D ∘ₗ s t) y := by rw [hτ]
      _ = τ D (s t y) := rfl
      _ = D (ψ (s t y)) := (hψ _ _).symm
  have hcomp : ∀ t : ι, (ψ.symm : Ω →ₗ[R] S) ∘ₗ a t = s t ∘ₗ (ψ.symm : Ω →ₗ[R] S) := by
    intro t
    ext x
    simp only [LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply]
    obtain ⟨y, rfl⟩ : ∃ y, ψ y = x := ⟨ψ.symm x, by simp⟩
    rw [key t y]
    simp
  refine ⟨ψ.symm, ?_, hcomp, ?_⟩
  · intro D
    ext y
    simp [hψ]
  · refine ⟨ψ.symm.baseChange R k Ω S, ?_, ?_⟩
    · intro c x
      simp [LinearEquiv.baseChange_tmul]
    · intro t
      rw [LinearEquiv.coe_baseChange, ← LinearMap.baseChange_comp, ← LinearMap.baseChange_comp, hcomp t]

end S_LinearEquiv_exists_equiv_forall_dual_eq_comp_symm_and_comp_eq_of_dual_equiv_forall_comp_eq
end P2MW

-- merged from Theorems/Thm_LinearEquiv_exists_equiv_forall_dual_eq_comp_symm_and_comp_eq_of_dual_equiv_forall_comp_eq.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem LinearEquiv.exists_equiv_forall_dual_eq_comp_symm_and_comp_eq_of_dual_equiv_forall_comp_eq
    (R : Type*) [CommRing R] (k : Type*) [CommRing k] [Algebra R k]
    (Ω : Type*) [AddCommGroup Ω] [Module R Ω] [Module.Finite R Ω] [Module.Free R Ω]
    (S : Type*) [AddCommGroup S] [Module R S] [Module.Finite R S] [Module.Free R S]
    {ι : Type*} (a : ι → (Ω →ₗ[R] Ω)) (s : ι → (S →ₗ[R] S))
    (τ : Module.Dual R Ω ≃ₗ[R] Module.Dual R S)
    (hτ : ∀ (t : ι) (D : Module.Dual R Ω), τ (D ∘ₗ a t) = (τ D) ∘ₗ s t) :
    ∃ θ : Ω ≃ₗ[R] S,
      (∀ D : Module.Dual R Ω, τ D = D ∘ₗ (θ.symm : S →ₗ[R] Ω)) ∧
      (∀ t : ι, (θ : Ω →ₗ[R] S) ∘ₗ a t = s t ∘ₗ (θ : Ω →ₗ[R] S)) ∧
      ∃ Ξ : k ⊗[R] Ω ≃ₗ[k] k ⊗[R] S,
        (∀ (c : k) (x : Ω), Ξ (c ⊗ₜ x) = c ⊗ₜ θ x) ∧
        ∀ t : ι, (Ξ : k ⊗[R] Ω →ₗ[k] k ⊗[R] S) ∘ₗ (a t).baseChange k =
          (s t).baseChange k ∘ₗ (Ξ : k ⊗[R] Ω →ₗ[k] k ⊗[R] S) := by p2m_exact_reverting @_root_.P2MW.S_LinearEquiv_exists_equiv_forall_dual_eq_comp_symm_and_comp_eq_of_dual_equiv_forall_comp_eq.solution

end
