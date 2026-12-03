import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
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
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_isField_of_isIntegrallyClosedIn_of_isArtinianRing_of_isReduced

set_option autoImplicit false

open Polynomial in
theorem solution
    {B F : Type*} [CommRing B] [IsLocalRing B] [CommRing F] [Nontrivial F] [Algebra B F]
    [IsArtinianRing F] [IsReduced F] (h : IsIntegrallyClosedIn B F) :
    IsField F := by
  classical
  haveI : IsIntegrallyClosedIn B F := h

  have hidem : ∀ e : F, IsIdempotentElem e → e = 0 ∨ e = 1 := by
    intro e he
    have hint : IsIntegral B e := by
      refine ⟨X ^ 2 - X, ?_, ?_⟩
      · exact (monic_X_pow 2).sub_of_left (by
          rw [degree_X_pow, degree_X]; norm_num)
      · simp [eval₂_sub, eval₂_pow, eval₂_X, pow_two, he.eq]
    obtain ⟨b, hb⟩ := (IsIntegrallyClosedIn.isIntegral_iff (R := B) (A := F)).mp hint
    rcases IsLocalRing.isUnit_or_isUnit_one_sub_self b with hu | hu
    · right
      have heu : IsUnit e := hb ▸ hu.map (algebraMap B F)
      obtain ⟨u, rfl⟩ := heu
      have := he.eq

      have h1 : (u : F) = 1 := by
        have := congrArg (fun x => (↑u⁻¹ : F) * x) this
        simpa [← mul_assoc, Units.inv_mul] using this
      exact h1
    · left
      have heu : IsUnit (1 - e) := by
        have := hu.map (algebraMap B F)
        simpa [map_sub, hb] using this
      have he' : IsIdempotentElem (1 - e) := he.one_sub
      obtain ⟨u, hu'⟩ := heu
      have h1 : (1 - e) = 1 := by
        have hh := he'.eq
        rw [← hu'] at hh ⊢
        have := congrArg (fun x => (↑u⁻¹ : F) * x) hh
        simpa [← mul_assoc, Units.inv_mul] using this
      have : e = 0 := by
        have := congrArg (fun x => 1 - x) h1
        simpa using this
      exact this

  let φ := IsArtinianRing.equivPi F
  have hsub : Subsingleton (MaximalSpectrum F) := by
    refine ⟨fun I J => ?_⟩
    by_contra hIJ
    let e : F := φ.symm (Pi.single I 1)
    have he : IsIdempotentElem e := by
      show φ.symm (Pi.single I 1) * φ.symm (Pi.single I 1) = φ.symm (Pi.single I 1)
      rw [← map_mul]
      congr 1
      ext K
      by_cases hK : K = I
      · subst hK; simp
      · simp [Pi.single_apply, hK]
    rcases hidem e he with h0 | h1
    · have : (Pi.single I (1 : F ⧸ I.asIdeal) : ∀ K : MaximalSpectrum F, F ⧸ K.asIdeal) = 0 := by
        have := congrArg φ h0
        simpa [e] using this
      have := congrFun this I
      simp at this
    · have : (Pi.single I (1 : F ⧸ I.asIdeal) : ∀ K : MaximalSpectrum F, F ⧸ K.asIdeal) = 1 := by
        have := congrArg φ h1
        simpa [e] using this
      have := congrFun this J
      rw [Pi.single_eq_of_ne (fun h => hIJ h.symm)] at this
      simp at this

  obtain ⟨M, hM⟩ := Ideal.exists_maximal F
  let I0 : MaximalSpectrum F := ⟨M, hM⟩

  refine ⟨⟨0, 1, zero_ne_one⟩, mul_comm, ?_⟩
  intro a ha
  have hunit : IsUnit (φ a) := by
    rw [Pi.isUnit_iff]
    intro K
    have hK : K = I0 := Subsingleton.elim _ _

    have hne : φ a K ≠ 0 := by
      intro hz
      apply ha
      have : φ a = 0 := by
        funext K'
        have : K' = K := Subsingleton.elim _ _
        subst this; simpa using hz
      simpa using congrArg φ.symm this
    letI : Field (F ⧸ K.asIdeal) := Ideal.Quotient.field K.asIdeal
    exact isUnit_iff_ne_zero.mpr hne
  have : IsUnit a := by
    have := hunit.map φ.symm
    simpa using this
  obtain ⟨u, rfl⟩ := this
  exact ⟨↑u⁻¹, by simp⟩

end S_IsLocalRing_isField_of_isIntegrallyClosedIn_of_isArtinianRing_of_isReduced
end P2MW

-- merged from Theorems/Thm_IsLocalRing_isField_of_isIntegrallyClosedIn_of_isArtinianRing_of_isReduced.lean
section
set_option autoImplicit false

theorem IsLocalRing.isField_of_isIntegrallyClosedIn_of_isArtinianRing_of_isReduced
    {B F : Type*} [CommRing B] [IsLocalRing B] [CommRing F] [Nontrivial F] [Algebra B F]
    [IsArtinianRing F] [IsReduced F] (h : IsIntegrallyClosedIn B F) :
    IsField F := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_isField_of_isIntegrallyClosedIn_of_isArtinianRing_of_isReduced.solution

end
