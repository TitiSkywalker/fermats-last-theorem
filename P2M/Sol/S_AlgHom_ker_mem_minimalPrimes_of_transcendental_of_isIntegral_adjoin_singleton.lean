import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgHom_ker_mem_minimalPrimes_of_transcendental_of_isIntegral_adjoin_singleton

set_option autoImplicit false

theorem solution
    (A₀ R K : Type) [CommRing A₀] [CommRing R] [Field K] [Algebra A₀ R] [Algebra A₀ K]
    (j₀ : R) (ι : R →ₐ[A₀] K) (htr : Transcendental A₀ (ι j₀))
    (hint : Algebra.IsIntegral ↥(Algebra.adjoin A₀ {j₀}) R) :
    RingHom.ker ι.toRingHom ∈ (⊥ : Ideal R).minimalPrimes := by
  classical
  set R0 : Subalgebra A₀ R := Algebra.adjoin A₀ {j₀} with hR0
  have hR0f : ∀ r : ↥R0, ∃ f : Polynomial A₀, Polynomial.aeval j₀ f = (r : R) := by
    intro r
    have : (r : R) ∈ (Polynomial.aeval (R := A₀) j₀).range := by
      rw [← Algebra.adjoin_singleton_eq_range_aeval]; exact r.2
    exact this

  have hcomap : (RingHom.ker ι.toRingHom).comap (algebraMap (↥R0) R) = ⊥ := by
    rw [eq_bot_iff]
    intro r hr
    rw [Ideal.mem_comap, RingHom.mem_ker] at hr
    rw [Ideal.mem_bot]
    obtain ⟨f, hf⟩ := hR0f r
    have hf0 : Polynomial.aeval (ι j₀) f = 0 := by
      rw [Polynomial.aeval_algHom_apply, hf]; exact hr
    have hf00 : f = 0 := (transcendental_iff.mp htr) _ hf0
    apply Subtype.ext
    show (r : R) = 0
    rw [← hf, hf00, map_zero]

  haveI hprime : (RingHom.ker ι.toRingHom).IsPrime := RingHom.ker_isPrime _
  refine ⟨⟨hprime, bot_le⟩, ?_⟩
  rintro 𝔮 ⟨h𝔮, -⟩ hle
  by_contra hnot
  obtain ⟨x, hxp, hxq⟩ := Set.not_subset.mp hnot
  haveI := h𝔮
  have hlt := Ideal.comap_lt_comap_of_integral_mem_sdiff (R := ↥R0) hle ⟨hxp, hxq⟩ (hint.isIntegral x)
  rw [hcomap] at hlt
  exact not_lt_bot hlt

end S_AlgHom_ker_mem_minimalPrimes_of_transcendental_of_isIntegral_adjoin_singleton
end P2MW

-- merged from Theorems/Thm_AlgHom_ker_mem_minimalPrimes_of_transcendental_of_isIntegral_adjoin_singleton.lean
section
set_option autoImplicit false

theorem AlgHom.ker_mem_minimalPrimes_of_transcendental_of_isIntegral_adjoin_singleton
    (A₀ R K : Type) [CommRing A₀] [CommRing R] [Field K] [Algebra A₀ R] [Algebra A₀ K]
    (j₀ : R) (ι : R →ₐ[A₀] K) (htr : Transcendental A₀ (ι j₀))
    (hint : Algebra.IsIntegral ↥(Algebra.adjoin A₀ {j₀}) R) :
    RingHom.ker ι.toRingHom ∈ (⊥ : Ideal R).minimalPrimes := by p2m_exact_reverting @_root_.P2MW.S_AlgHom_ker_mem_minimalPrimes_of_transcendental_of_isIntegral_adjoin_singleton.solution

end
