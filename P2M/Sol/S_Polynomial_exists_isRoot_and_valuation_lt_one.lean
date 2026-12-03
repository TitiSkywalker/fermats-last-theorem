import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.RingTheory.Valuation.ValuationSubring
import P2M.Util
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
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
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent

namespace P2MW.S_Polynomial_exists_isRoot_and_valuation_lt_one

open Polynomial

namespace M3dS11

theorem valuation_coeff_prod_X_sub_C_le {K : Type*} [Field K] (A : ValuationSubring K)
    (s : Multiset K) (hs : ∀ r ∈ s, 1 ≤ A.valuation r) :
    A.valuation ((s.map (X - C ·)).prod.coeff 0) = (s.map A.valuation).prod ∧
      ∀ m, A.valuation ((s.map (X - C ·)).prod.coeff m) ≤ (s.map A.valuation).prod := by
  induction s using Multiset.induction_on with
  | empty =>
    refine ⟨by simp, fun m => ?_⟩
    rcases m with _ | m
    · simp
    · simp only [Multiset.map_zero, Multiset.prod_zero, coeff_one, Nat.succ_ne_zero, if_false,
        map_zero]
      exact zero_le'
  | cons a s ih =>
    obtain ⟨ih0, ihm⟩ := ih fun r hr => hs r (Multiset.mem_cons_of_mem hr)
    have ha : 1 ≤ A.valuation a := hs a (Multiset.mem_cons_self a s)
    set P : Polynomial K := (s.map (X - C ·)).prod with hP
    rw [Multiset.map_cons, Multiset.prod_cons, Multiset.map_cons, Multiset.prod_cons]
    have hexp : (X - C a) * P = X * P - C a * P := by ring
    have hc0 : ((X - C a) * P).coeff 0 = -(a * P.coeff 0) := by
      rw [hexp, coeff_sub, coeff_X_mul_zero, coeff_C_mul, zero_sub]
    have hcs : ∀ m, ((X - C a) * P).coeff (m + 1) = P.coeff m - a * P.coeff (m + 1) := by
      intro m
      rw [hexp, coeff_sub, coeff_X_mul, coeff_C_mul]
    have hPle : (s.map A.valuation).prod ≤ A.valuation a * (s.map A.valuation).prod :=
      le_mul_of_one_le_left zero_le' ha
    refine ⟨?_, fun m => ?_⟩
    · rw [hc0, Valuation.map_neg, map_mul, ih0]
    · rcases m with _ | m
      · rw [hc0, Valuation.map_neg, map_mul, ih0]
      · rw [hcs m]
        refine le_trans (A.valuation.map_sub _ _) (max_le ((ihm m).trans hPle) ?_)
        rw [map_mul]
        gcongr
        exact ihm (m + 1)

end M3dS11

theorem solution {K : Type*} [Field K] [IsAlgClosed K] (A : ValuationSubring K) {f : Polynomial K} (h0 : A.valuation (f.coeff 0) < 1) {n : ℕ} (hn : A.valuation (f.coeff n) = 1) : ∃ r : K, f.IsRoot r ∧ A.valuation r < 1 := by
  by_contra hno
  push Not at hno
  have hf0 : f ≠ 0 := fun h => by simp [h] at hn
  have hsplit : f.Splits := IsAlgClosed.splits f
  have hfac := hsplit.eq_prod_roots
  have hroots : ∀ r ∈ f.roots, 1 ≤ A.valuation r := fun r hr => hno r ((mem_roots hf0).mp hr)
  obtain ⟨hP0, hPm⟩ := M3dS11.valuation_coeff_prod_X_sub_C_le A f.roots hroots
  have hcn : A.valuation (f.coeff n) ≤ A.valuation (f.coeff 0) := by
    conv_lhs => rw [hfac]
    conv_rhs => rw [hfac]
    rw [coeff_C_mul, coeff_C_mul, map_mul, map_mul, hP0]
    gcongr
    exact hPm n
  rw [hn] at hcn
  exact absurd (lt_of_le_of_lt hcn h0) (lt_irrefl 1)

end S_Polynomial_exists_isRoot_and_valuation_lt_one
end P2MW

-- merged from Theorems/Thm_Polynomial_exists_isRoot_and_valuation_lt_one.lean
section
open Polynomial
theorem Polynomial.exists_isRoot_and_valuation_lt_one {K : Type*} [Field K] [IsAlgClosed K] (A : ValuationSubring K) {f : Polynomial K} (h0 : A.valuation (f.coeff 0) < 1) {n : ℕ} (hn : A.valuation (f.coeff n) = 1) : ∃ r : K, f.IsRoot r ∧ A.valuation r < 1 := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_exists_isRoot_and_valuation_lt_one.solution

end
