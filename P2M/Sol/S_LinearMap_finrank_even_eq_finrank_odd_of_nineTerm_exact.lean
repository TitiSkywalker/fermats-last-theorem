import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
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
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LinearMap_finrank_even_eq_finrank_odd_of_nineTerm_exact

set_option autoImplicit false

universe u

open Module

theorem solution {k : Type u} [Field k]
    {V₀ V₁ V₂ V₃ V₄ V₅ V₆ V₇ V₈ : Type u}
    [AddCommGroup V₀] [Module k V₀] [AddCommGroup V₁] [Module k V₁]
    [AddCommGroup V₂] [Module k V₂] [AddCommGroup V₃] [Module k V₃]
    [AddCommGroup V₄] [Module k V₄] [AddCommGroup V₅] [Module k V₅]
    [AddCommGroup V₆] [Module k V₆] [AddCommGroup V₇] [Module k V₇]
    [AddCommGroup V₈] [Module k V₈]
    [FiniteDimensional k V₀] [FiniteDimensional k V₁] [FiniteDimensional k V₂]
    [FiniteDimensional k V₃] [FiniteDimensional k V₄] [FiniteDimensional k V₅]
    [FiniteDimensional k V₆] [FiniteDimensional k V₇]
    (d₀ : V₀ →ₗ[k] V₁) (d₁ : V₁ →ₗ[k] V₂) (d₂ : V₂ →ₗ[k] V₃) (d₃ : V₃ →ₗ[k] V₄)
    (d₄ : V₄ →ₗ[k] V₅) (d₅ : V₅ →ₗ[k] V₆) (d₆ : V₆ →ₗ[k] V₇) (d₇ : V₇ →ₗ[k] V₈)
    (e₀ : LinearMap.ker d₀ = ⊥)
    (e₁ : LinearMap.range d₀ = LinearMap.ker d₁) (e₂ : LinearMap.range d₁ = LinearMap.ker d₂)
    (e₃ : LinearMap.range d₂ = LinearMap.ker d₃) (e₄ : LinearMap.range d₃ = LinearMap.ker d₄)
    (e₅ : LinearMap.range d₄ = LinearMap.ker d₅) (e₆ : LinearMap.range d₅ = LinearMap.ker d₆)
    (e₇ : LinearMap.range d₆ = LinearMap.ker d₇) (e₈ : LinearMap.range d₇ = ⊤) :
    Module.finrank k V₀ + Module.finrank k V₂ + Module.finrank k V₄ + Module.finrank k V₆ + Module.finrank k V₈
      = Module.finrank k V₁ + Module.finrank k V₃ + Module.finrank k V₅ + Module.finrank k V₇ := by

  have h₀ : Module.finrank k (LinearMap.range d₀) + Module.finrank k (LinearMap.ker d₀) = Module.finrank k V₀ :=
    LinearMap.finrank_range_add_finrank_ker d₀
  rw [e₀, finrank_bot] at h₀
  have h₁ := LinearMap.finrank_range_add_finrank_ker d₁
  have h₂ := LinearMap.finrank_range_add_finrank_ker d₂
  have h₃ := LinearMap.finrank_range_add_finrank_ker d₃
  have h₄ := LinearMap.finrank_range_add_finrank_ker d₄
  have h₅ := LinearMap.finrank_range_add_finrank_ker d₅
  have h₆ := LinearMap.finrank_range_add_finrank_ker d₆
  have h₇ := LinearMap.finrank_range_add_finrank_ker d₇
  rw [← e₁] at h₁; rw [← e₂] at h₂; rw [← e₃] at h₃; rw [← e₄] at h₄
  rw [← e₅] at h₅; rw [← e₆] at h₆; rw [← e₇] at h₇
  have h₈ : Module.finrank k (LinearMap.range d₇) = Module.finrank k V₈ := by
    rw [e₈]; simp only [finrank_top]
  omega

end S_LinearMap_finrank_even_eq_finrank_odd_of_nineTerm_exact
end P2MW

-- merged from Theorems/Thm_LinearMap_finrank_even_eq_finrank_odd_of_nineTerm_exact.lean
section
set_option autoImplicit false

universe u
theorem LinearMap.finrank_even_eq_finrank_odd_of_nineTerm_exact {k : Type u} [Field k]
    {V₀ V₁ V₂ V₃ V₄ V₅ V₆ V₇ V₈ : Type u}
    [AddCommGroup V₀] [Module k V₀] [AddCommGroup V₁] [Module k V₁]
    [AddCommGroup V₂] [Module k V₂] [AddCommGroup V₃] [Module k V₃]
    [AddCommGroup V₄] [Module k V₄] [AddCommGroup V₅] [Module k V₅]
    [AddCommGroup V₆] [Module k V₆] [AddCommGroup V₇] [Module k V₇]
    [AddCommGroup V₈] [Module k V₈]
    [FiniteDimensional k V₀] [FiniteDimensional k V₁] [FiniteDimensional k V₂]
    [FiniteDimensional k V₃] [FiniteDimensional k V₄] [FiniteDimensional k V₅]
    [FiniteDimensional k V₆] [FiniteDimensional k V₇]
    (d₀ : V₀ →ₗ[k] V₁) (d₁ : V₁ →ₗ[k] V₂) (d₂ : V₂ →ₗ[k] V₃) (d₃ : V₃ →ₗ[k] V₄)
    (d₄ : V₄ →ₗ[k] V₅) (d₅ : V₅ →ₗ[k] V₆) (d₆ : V₆ →ₗ[k] V₇) (d₇ : V₇ →ₗ[k] V₈)
    (e₀ : LinearMap.ker d₀ = ⊥)
    (e₁ : LinearMap.range d₀ = LinearMap.ker d₁) (e₂ : LinearMap.range d₁ = LinearMap.ker d₂)
    (e₃ : LinearMap.range d₂ = LinearMap.ker d₃) (e₄ : LinearMap.range d₃ = LinearMap.ker d₄)
    (e₅ : LinearMap.range d₄ = LinearMap.ker d₅) (e₆ : LinearMap.range d₅ = LinearMap.ker d₆)
    (e₇ : LinearMap.range d₆ = LinearMap.ker d₇) (e₈ : LinearMap.range d₇ = ⊤) :
    Module.finrank k V₀ + Module.finrank k V₂ + Module.finrank k V₄ + Module.finrank k V₆ + Module.finrank k V₈
      = Module.finrank k V₁ + Module.finrank k V₃ + Module.finrank k V₅ + Module.finrank k V₇ := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_finrank_even_eq_finrank_odd_of_nineTerm_exact.solution

end
