import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_mem_nonZeroDivisors_of_forall_isMaximal_algebraMap_adicCompletion_mem

set_option autoImplicit false

theorem solution
    (B : Type) [CommRing B] [IsNoetherianRing B] (b : B)
    (h : ∀ (𝔪 : Ideal B), 𝔪.IsMaximal →
      algebraMap B (AdicCompletion 𝔪 B) b ∈ nonZeroDivisors (AdicCompletion 𝔪 B)) :
    b ∈ nonZeroDivisors B := by
  classical
  rw [mem_nonZeroDivisors_iff_right]
  intro c hcb
  apply eq_zero_of_localization c
  intro J hJ

  have hc0 : algebraMap B (AdicCompletion J B) c = 0 := by
    have h1 : algebraMap B (AdicCompletion J B) c * algebraMap B (AdicCompletion J B) b = 0 := by
      rw [← map_mul, hcb, map_zero]
    exact (mem_nonZeroDivisors_iff_right.mp (h J hJ)) _ h1
  have hof : AdicCompletion.of J B c = 0 := by
    rwa [AdicCompletion.algebraMap_apply, Algebra.algebraMap_self_apply] at hc0

  have hcn : ∀ n : ℕ, c ∈ J ^ n := by
    intro n
    have h2 : (AdicCompletion.of J B c).1 n = 0 := by rw [hof]; rfl
    rw [AdicCompletion.of_apply] at h2
    have h3 : c ∈ (J ^ n • ⊤ : Submodule B B) := (Submodule.Quotient.mk_eq_zero _).mp h2
    rwa [Ideal.smul_eq_mul, Ideal.mul_top] at h3

  have hmem : algebraMap B (Localization.AtPrime J) c ∈
      ⨅ n : ℕ, IsLocalRing.maximalIdeal (Localization.AtPrime J) ^ n := by
    rw [Ideal.mem_iInf]
    intro n
    rw [← Localization.AtPrime.map_eq_maximalIdeal, ← Ideal.map_pow]
    exact Ideal.mem_map_of_mem _ (hcn n)
  rw [Ideal.iInf_pow_eq_bot_of_isLocalRing _ (IsLocalRing.maximalIdeal.isMaximal _).ne_top] at hmem
  exact (Submodule.mem_bot _).mp hmem

end S_mem_nonZeroDivisors_of_forall_isMaximal_algebraMap_adicCompletion_mem
end P2MW

-- merged from Theorems/Thm_mem_nonZeroDivisors_of_forall_isMaximal_algebraMap_adicCompletion_mem.lean
section
set_option autoImplicit false

theorem mem_nonZeroDivisors_of_forall_isMaximal_algebraMap_adicCompletion_mem
    (B : Type) [CommRing B] [IsNoetherianRing B] (b : B)
    (h : ∀ (𝔪 : Ideal B), 𝔪.IsMaximal →
      algebraMap B (AdicCompletion 𝔪 B) b ∈ nonZeroDivisors (AdicCompletion 𝔪 B)) :
    b ∈ nonZeroDivisors B := by p2m_exact_reverting @_root_.P2MW.S_mem_nonZeroDivisors_of_forall_isMaximal_algebraMap_adicCompletion_mem.solution

end
