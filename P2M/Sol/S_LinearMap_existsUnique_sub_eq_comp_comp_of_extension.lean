import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LinearMap_existsUnique_sub_eq_comp_comp_of_extension

set_option autoImplicit false

universe u v w w' x

theorem solution
    {R : Type u} [CommRing R]
    {K : Type v} {M : Type w} {M' : Type w'} {E : Type x}
    [AddCommGroup K] [Module R K] [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']
    [AddCommGroup E] [Module R E]
    (ϑ : K →ₗ[R] M) (θ : M →ₗ[R] E) (ϑ' : K →ₗ[R] M') (θ' : M' →ₗ[R] E)
    (hθ : Function.Surjective θ) (hex : LinearMap.range ϑ = LinearMap.ker θ)
    (hϑ' : Function.Injective ϑ') (hex' : LinearMap.range ϑ' = LinearMap.ker θ')
    (α β : M →ₗ[R] M') (hK : α ∘ₗ ϑ = β ∘ₗ ϑ) (hE : θ' ∘ₗ α = θ' ∘ₗ β) :
    ∃! γ : E →ₗ[R] K, α - β = ϑ' ∘ₗ γ ∘ₗ θ := by
  classical
  set δ : M →ₗ[R] M' := α - β with hδ

  have hδK : ∀ m : M, θ m = 0 → δ m = 0 := by
    intro m hm
    have : m ∈ LinearMap.range ϑ := by rw [hex]; exact hm
    obtain ⟨k, rfl⟩ := this
    have := congrArg (fun f : K →ₗ[R] M' => f k) hK
    simp only [LinearMap.coe_comp, Function.comp_apply] at this
    simp [hδ, this]

  have hδE : ∀ m : M, δ m ∈ LinearMap.range ϑ' := by
    intro m
    rw [hex', LinearMap.mem_ker]
    have := congrArg (fun f : M →ₗ[R] E => f m) hE
    simp only [LinearMap.coe_comp, Function.comp_apply] at this
    simp [hδ, this]

  obtain ⟨δ', hδ'⟩ : ∃ δ' : E →ₗ[R] M', δ' ∘ₗ θ = δ := by
    refine ⟨(LinearMap.ker θ).liftQ δ (fun m hm => hδK m hm) ∘ₗ
      (LinearMap.quotKerEquivOfSurjective θ hθ).symm.toLinearMap, ?_⟩
    ext m
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe]
    have : (LinearMap.quotKerEquivOfSurjective θ hθ).symm (θ m) = Submodule.Quotient.mk m := by
      rw [LinearEquiv.symm_apply_eq]
      rfl
    rw [this, Submodule.liftQ_apply]

  have hδ'E : ∀ e : E, δ' e ∈ LinearMap.range ϑ' := by
    intro e
    obtain ⟨m, rfl⟩ := hθ e
    have : δ' (θ m) = δ m := congrArg (fun f : M →ₗ[R] M' => f m) hδ'
    rw [this]
    exact hδE m
  let ι : E →ₗ[R] LinearMap.range ϑ' := LinearMap.codRestrict _ δ' hδ'E
  let e' : K ≃ₗ[R] LinearMap.range ϑ' := LinearEquiv.ofInjective ϑ' hϑ'
  refine ⟨e'.symm.toLinearMap ∘ₗ ι, ?_, ?_⟩
  · ext m
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe]
    have h1 : ϑ' (e'.symm (ι (θ m))) = (ι (θ m)).1 := by
      have := LinearEquiv.ofInjective_apply ϑ' (h := hϑ') (e'.symm (ι (θ m)))
      rw [LinearEquiv.apply_symm_apply] at this
      exact this.symm
    rw [h1]
    change δ m = δ' (θ m)
    exact (congrArg (fun f : M →ₗ[R] M' => f m) hδ').symm
  · intro γ hγ
    ext e
    obtain ⟨m, rfl⟩ := hθ e
    apply hϑ'
    have h1 : ϑ' (γ (θ m)) = δ m := by
      have := congrArg (fun f : M →ₗ[R] M' => f m) hγ
      simp only [LinearMap.coe_comp, Function.comp_apply] at this
      exact this.symm
    have h2 : ϑ' ((e'.symm.toLinearMap ∘ₗ ι) (θ m)) = δ m := by
      simp only [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe]
      have := LinearEquiv.ofInjective_apply ϑ' (h := hϑ') (e'.symm (ι (θ m)))
      rw [LinearEquiv.apply_symm_apply] at this
      rw [← this]
      change δ' (θ m) = δ m
      exact congrArg (fun f : M →ₗ[R] M' => f m) hδ'
    rw [h1, h2]

end S_LinearMap_existsUnique_sub_eq_comp_comp_of_extension
end P2MW

-- merged from Theorems/Thm_LinearMap_existsUnique_sub_eq_comp_comp_of_extension.lean
section
set_option autoImplicit false

universe u v w w' x

theorem LinearMap.existsUnique_sub_eq_comp_comp_of_extension
    {R : Type u} [CommRing R]
    {K : Type v} {M : Type w} {M' : Type w'} {E : Type x}
    [AddCommGroup K] [Module R K] [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']
    [AddCommGroup E] [Module R E]
    (ϑ : K →ₗ[R] M) (θ : M →ₗ[R] E) (ϑ' : K →ₗ[R] M') (θ' : M' →ₗ[R] E)
    (hθ : Function.Surjective θ) (hex : LinearMap.range ϑ = LinearMap.ker θ)
    (hϑ' : Function.Injective ϑ') (hex' : LinearMap.range ϑ' = LinearMap.ker θ')
    (α β : M →ₗ[R] M') (hK : α ∘ₗ ϑ = β ∘ₗ ϑ) (hE : θ' ∘ₗ α = θ' ∘ₗ β) :
    ∃! γ : E →ₗ[R] K, α - β = ϑ' ∘ₗ γ ∘ₗ θ := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_existsUnique_sub_eq_comp_comp_of_extension.solution

end
