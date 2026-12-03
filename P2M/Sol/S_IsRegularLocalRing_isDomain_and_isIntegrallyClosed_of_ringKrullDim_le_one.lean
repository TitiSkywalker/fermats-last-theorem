import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Category.BddDistLat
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
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsRegularLocalRing_isDomain_and_isIntegrallyClosed_of_ringKrullDim_le_one

set_option autoImplicit false
set_option maxHeartbeats 800000

open IsLocalRing in
theorem solution
    (A : Type*) [CommRing A] [IsRegularLocalRing A] (h : ringKrullDim A ≤ 1) :
    IsDomain A ∧ IsIntegrallyClosed A := by
  classical
  have hreg : (Submodule.spanFinrank (maximalIdeal A) : WithBot ℕ∞) = ringKrullDim A :=
    IsRegularLocalRing.spanFinrank_maximalIdeal
  have hd1 : Submodule.spanFinrank (maximalIdeal A) ≤ 1 := by
    have h' : (Submodule.spanFinrank (maximalIdeal A) : WithBot ℕ∞) ≤ 1 := hreg ▸ h
    exact_mod_cast h'
  rcases Nat.le_one_iff_eq_zero_or_eq_one.1 hd1 with h0 | h1
  ·
    have hbot : maximalIdeal A = ⊥ :=
      (Submodule.spanFinrank_eq_zero_iff_eq_bot (IsNoetherian.noetherian _)).1 h0
    have hfield : IsField A := (IsLocalRing.isField_iff_maximalIdeal_eq).2 hbot
    letI := hfield.toField
    exact ⟨inferInstance, inferInstance⟩
  ·
    obtain ⟨s, hscard, hsspan⟩ :=
      Submodule.FG.exists_span_finset_card_eq_spanFinrank (IsNoetherian.noetherian (maximalIdeal A))
    rw [h1] at hscard
    obtain ⟨π, rfl⟩ := Finset.card_eq_one.1 hscard
    have hmax : maximalIdeal A = Ideal.span {π} := by
      rw [← hsspan, Finset.coe_singleton]
    have hht : (maximalIdeal A).height = 1 := by
      have h2 := hreg.trans (IsLocalRing.maximalIdeal_height_eq_ringKrullDim (R := A)).symm
      rw [h1] at h2
      exact_mod_cast h2.symm

    have hnotmin : maximalIdeal A ∉ minimalPrimes A := fun hmin => by
      have h0 := (Ideal.height_eq_zero_iff (I := maximalIdeal A)).2 hmin
      rw [hht] at h0
      exact one_ne_zero h0
    obtain ⟨P, hPmin, hP𝔪⟩ := Ideal.exists_minimalPrimes_le (bot_le : (⊥ : Ideal A) ≤ maximalIdeal A)
    haveI hP : P.IsPrime := hPmin.1.1
    have hPne : P ≠ maximalIdeal A := fun h => hnotmin (h ▸ hPmin)
    have hπP : π ∉ P := fun hπ => hPne (le_antisymm hP𝔪 (by
      rw [hmax, Ideal.span_singleton_le_iff_mem]
      exact hπ))
    have hPle : P ≤ maximalIdeal A • P := by
      intro x hx
      have hx𝔪 : x ∈ Ideal.span {π} := hmax ▸ hP𝔪 hx
      obtain ⟨y, rfl⟩ := Ideal.mem_span_singleton'.1 hx𝔪
      have hy : y ∈ P := ((hP.mem_or_mem (by simpa [mul_comm] using hx)).resolve_right hπP)
      rw [mul_comm]
      exact Submodule.smul_mem_smul (hmax ▸ Ideal.mem_span_singleton_self π) hy
    have hPbot : P = ⊥ := Submodule.eq_bot_of_le_smul_of_le_jacobson_bot (maximalIdeal A) P
      (IsNoetherian.noetherian _) hPle (by rw [IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top])
    haveI : (⊥ : Ideal A).IsPrime := hPbot ▸ hP
    haveI : IsDomain A := Function.Injective.isDomain (RingEquiv.quotientBot A).symm.toRingHom
      (RingEquiv.quotientBot A).symm.injective

    have hnf : ¬ IsField A := fun hf => by
      have hb := (IsLocalRing.isField_iff_maximalIdeal_eq).1 hf
      rw [hb, Submodule.spanFinrank_bot] at h1
      exact zero_ne_one h1
    have hprinc : (maximalIdeal A).IsPrincipal := ⟨⟨π, hmax⟩⟩
    haveI : IsDiscreteValuationRing A := ((IsDiscreteValuationRing.TFAE A hnf).out 0 4).2 hprinc
    exact ⟨inferInstance, inferInstance⟩

end S_IsRegularLocalRing_isDomain_and_isIntegrallyClosed_of_ringKrullDim_le_one
end P2MW

-- merged from Theorems/Thm_IsRegularLocalRing_isDomain_and_isIntegrallyClosed_of_ringKrullDim_le_one.lean
section
set_option autoImplicit false

theorem IsRegularLocalRing.isDomain_and_isIntegrallyClosed_of_ringKrullDim_le_one
    (A : Type*) [CommRing A] [IsRegularLocalRing A] (h : ringKrullDim A ≤ 1) :
    IsDomain A ∧ IsIntegrallyClosed A := by p2m_exact_reverting @_root_.P2MW.S_IsRegularLocalRing_isDomain_and_isIntegrallyClosed_of_ringKrullDim_le_one.solution

end
