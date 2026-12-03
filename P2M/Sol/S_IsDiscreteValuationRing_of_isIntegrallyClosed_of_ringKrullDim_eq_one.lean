import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.KrullDimension.Field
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
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_of_isIntegrallyClosed_of_ringKrullDim_eq_one

namespace IsDiscreteValuationRing p2m_export "IsDiscreteValuationRing" "mk TFAE" end IsDiscreteValuationRing
p2m_open_scoped "IsDiscreteValuationRing" in

theorem IsDiscreteValuationRing.of_isIntegrallyClosed_of_ringKrullDim_eq_one
    (R : Type*) [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsLocalRing R] [IsIntegrallyClosed R]
    (h : ringKrullDim R = 1) : IsDiscreteValuationRing R := by
  have hnf : ¬ IsField R := fun hf => by
    have h0 := ringKrullDim_eq_zero_of_isField hf
    rw [h] at h0
    exact one_ne_zero h0
  have hdim : Ring.DimensionLEOne R := by
    refine ⟨fun {p} hp hpp => ?_⟩
    obtain ⟨m, hm, hpm⟩ := Ideal.exists_le_maximal p hpp.ne_top
    by_contra hnot
    have hlt : p < m := lt_of_le_of_ne hpm (fun e => hnot (e ▸ hm))
    have hmh : (m.height : WithBot ℕ∞) ≤ 1 := by
      rw [← h]
      exact (ringKrullDim_le_iff_isMaximal_height_le (ringKrullDim R)).mp le_rfl hm
    have hmh' : m.height ≤ (1 : ℕ) := by exact_mod_cast hmh
    rw [Ideal.height_le_iff] at hmh'
    have hp0 : p.height = 0 := by
      exact ENat.lt_one_iff_eq_zero.mp (hmh' p hpp hlt)
    rw [Ideal.height_eq_zero_iff] at hp0
    exact hp (le_bot_iff.mp (hp0.2 ⟨Ideal.isPrime_bot, le_rfl⟩ bot_le))
  have hded : IsDedekindRing R := IsDedekindRing.mk
  have hdd : IsDedekindDomain R := IsDedekindDomain.mk
  exact ((IsDiscreteValuationRing.TFAE R hnf).out 0 2).mpr hdd

theorem solution
    (R : Type*) [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsLocalRing R] [IsIntegrallyClosed R]
    (h : ringKrullDim R = 1) : IsDiscreteValuationRing R :=
  IsDiscreteValuationRing.of_isIntegrallyClosed_of_ringKrullDim_eq_one R h

end S_IsDiscreteValuationRing_of_isIntegrallyClosed_of_ringKrullDim_eq_one
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_of_isIntegrallyClosed_of_ringKrullDim_eq_one.lean
section
theorem IsDiscreteValuationRing.of_isIntegrallyClosed_of_ringKrullDim_eq_one
    (R : Type*) [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsLocalRing R] [IsIntegrallyClosed R]
    (h : ringKrullDim R = 1) : IsDiscreteValuationRing R := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_of_isIntegrallyClosed_of_ringKrullDim_eq_one.solution

end
