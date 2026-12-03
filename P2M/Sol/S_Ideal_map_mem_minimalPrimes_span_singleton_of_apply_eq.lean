import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_map_mem_minimalPrimes_span_singleton_of_apply_eq

set_option autoImplicit false

theorem solution
    {S : Type*} [CommRing S] (γ : S ≃+* S) (π : S) (hγπ : γ π = π)
    {P : Ideal S} (hP : P ∈ (Ideal.span {π}).minimalPrimes) :
    P.map (γ : S →+* S) ∈ (Ideal.span {π}).minimalPrimes := by

  have key : ∀ (e : S ≃+* S), e π = π → ∀ Q ∈ (Ideal.span {π}).minimalPrimes,
      Q.map (e : S →+* S) ∈ (Ideal.span {π}).minimalPrimes := by
    intro e he Q hQ
    have hQp : Q.IsPrime := hQ.1.1
    have hle : Ideal.span {π} ≤ Q := hQ.1.2
    refine ⟨⟨Ideal.map_isPrime_of_equiv e, ?_⟩, ?_⟩
    · rw [Ideal.span_singleton_le_iff_mem, ← he]
      exact Ideal.mem_map_of_mem _ ((Ideal.span_singleton_le_iff_mem _).mp hle)
    · rintro q ⟨hq, hπq⟩ hqle

      have hq' : (q.map ((e.symm : S ≃+* S) : S →+* S)).IsPrime := Ideal.map_isPrime_of_equiv e.symm
      have hπq' : Ideal.span {π} ≤ q.map ((e.symm : S ≃+* S) : S →+* S) := by
        rw [Ideal.span_singleton_le_iff_mem]
        have : e.symm π = π := by rw [← he, RingEquiv.symm_apply_apply, he]
        rw [← this]
        exact Ideal.mem_map_of_mem _ ((Ideal.span_singleton_le_iff_mem _).mp hπq)
      have hq'le : q.map ((e.symm : S ≃+* S) : S →+* S) ≤ Q := by
        have := Ideal.map_mono (f := ((e.symm : S ≃+* S) : S →+* S)) hqle
        rwa [Ideal.map_map, show ((e.symm : S ≃+* S) : S →+* S).comp (e : S →+* S) = RingHom.id S from by
          ext x; simp, Ideal.map_id] at this
      have heq : q.map ((e.symm : S ≃+* S) : S →+* S) = Q := le_antisymm hq'le (hQ.2 ⟨hq', hπq'⟩ hq'le)

      have := congrArg (Ideal.map (e : S →+* S)) heq
      rw [Ideal.map_map, show (e : S →+* S).comp ((e.symm : S ≃+* S) : S →+* S) = RingHom.id S from by
          ext x; simp, Ideal.map_id] at this
      exact this.symm.le
  exact key γ hγπ P hP

end S_Ideal_map_mem_minimalPrimes_span_singleton_of_apply_eq
end P2MW

-- merged from Theorems/Thm_Ideal_map_mem_minimalPrimes_span_singleton_of_apply_eq.lean
section
set_option autoImplicit false

theorem Ideal.map_mem_minimalPrimes_span_singleton_of_apply_eq
    {S : Type*} [CommRing S] (γ : S ≃+* S) (π : S) (hγπ : γ π = π)
    {P : Ideal S} (hP : P ∈ (Ideal.span {π}).minimalPrimes) :
    P.map (γ : S →+* S) ∈ (Ideal.span {π}).minimalPrimes := by p2m_exact_reverting @_root_.P2MW.S_Ideal_map_mem_minimalPrimes_span_singleton_of_apply_eq.solution

end
