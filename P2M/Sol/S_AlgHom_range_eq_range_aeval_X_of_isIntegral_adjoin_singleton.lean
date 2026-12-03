import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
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
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Polynomial.IsIntegral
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IntegralClosure.IsIntegral.AlmostIntegral
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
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

namespace P2MW.S_AlgHom_range_eq_range_aeval_X_of_isIntegral_adjoin_singleton
set_option autoImplicit false
universe u v

set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

theorem solution
    (k : Type u) [Field k] (B : Type v) [CommRing B] [Algebra k B] (b₀ : B)
    (hint : ∀ b : B, IsIntegral ↥(Algebra.adjoin k ({b₀} : Set B)) b)
    (ψ : B →ₐ[k] RatFunc k) (hψ : ψ b₀ = RatFunc.X) :
    ψ.range = (Polynomial.aeval (RatFunc.X : RatFunc k)).range := by
  classical

  have haev : ∀ q : Polynomial k,
      Polynomial.aeval (RatFunc.X : RatFunc k) q = algebraMap (Polynomial k) (RatFunc k) q := by
    intro q
    rw [← RatFunc.algebraMap_X, Polynomial.aeval_algebraMap_apply, Polynomial.aeval_X_left_apply]
  apply le_antisymm
  · rintro _ ⟨b, rfl⟩

    obtain ⟨P, hPm, hPb⟩ := hint b
    have hlift : P.map (ψ.toRingHom.comp (algebraMap ↥(Algebra.adjoin k ({b₀} : Set B)) B)) ∈
        Polynomial.lifts (algebraMap (Polynomial k) (RatFunc k)) := by
      rw [Polynomial.lifts_iff_coeff_lifts]
      intro n
      rw [Polynomial.coeff_map]
      have hmem : ψ ((P.coeff n : ↥(Algebra.adjoin k ({b₀} : Set B))) : B) ∈
          (Algebra.adjoin k ({b₀} : Set B)).map ψ :=
        Subalgebra.mem_map.mpr ⟨_, (P.coeff n).2, rfl⟩
      rw [AlgHom.map_adjoin, Set.image_singleton, hψ, Algebra.adjoin_singleton_eq_range_aeval] at hmem
      obtain ⟨q, hq⟩ := (AlgHom.mem_range _).mp hmem
      exact ⟨q, (haev q).symm.trans hq⟩
    obtain ⟨Q, hQmap, -, hQm⟩ := Polynomial.lifts_and_degree_eq_and_monic hlift (hPm.map _)
    have hI : IsIntegral (Polynomial k) (ψ b) := by
      refine ⟨Q, hQm, ?_⟩
      rw [← Polynomial.eval_map, hQmap, Polynomial.eval_map]
      exact (Polynomial.hom_eval₂ P (algebraMap ↥(Algebra.adjoin k ({b₀} : Set B)) B) ψ.toRingHom b).symm.trans
        (by rw [hPb, map_zero])
    obtain ⟨q, hq⟩ := (IsIntegrallyClosed.isIntegral_iff (R := Polynomial k) (K := RatFunc k)).mp hI
    exact (AlgHom.mem_range _).mpr ⟨q, (haev q).trans hq⟩
  · rw [← Algebra.adjoin_singleton_eq_range_aeval]
    exact Algebra.adjoin_le (Set.singleton_subset_iff.mpr ⟨b₀, hψ⟩)

end S_AlgHom_range_eq_range_aeval_X_of_isIntegral_adjoin_singleton
end P2MW

-- merged from Theorems/Thm_AlgHom_range_eq_range_aeval_X_of_isIntegral_adjoin_singleton.lean
section
set_option autoImplicit false
universe u v
set_option synthInstance.maxHeartbeats 400000
set_option maxHeartbeats 800000

theorem AlgHom.range_eq_range_aeval_X_of_isIntegral_adjoin_singleton
    (k : Type u) [Field k] (B : Type v) [CommRing B] [Algebra k B] (b₀ : B)
    (hint : ∀ b : B, IsIntegral ↥(Algebra.adjoin k ({b₀} : Set B)) b)
    (ψ : B →ₐ[k] RatFunc k) (hψ : ψ b₀ = RatFunc.X) :
    ψ.range = (Polynomial.aeval (RatFunc.X : RatFunc k)).range := by p2m_exact_reverting @_root_.P2MW.S_AlgHom_range_eq_range_aeval_X_of_isIntegral_adjoin_singleton.solution

end
