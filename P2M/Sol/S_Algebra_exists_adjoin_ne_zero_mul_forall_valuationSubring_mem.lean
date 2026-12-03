import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_adjoin_ne_zero_mul_forall_valuationSubring_mem

set_option autoImplicit false
set_option maxHeartbeats 9600000

open Polynomial

noncomputable section

theorem solution
    {L : Type*} [Field L] {F : Type*} [Field F] [Algebra L F]
    (f : F) [FiniteDimensional (IntermediateField.adjoin L ({f} : Set F)) F]
    (z : F) :
    ∃ q₀ : Algebra.adjoin L ({f} : Set F), q₀ ≠ 0 ∧
      ∀ V : ValuationSubring F, (∀ a : L, algebraMap L F a ∈ V) → f ∈ V → (q₀ : F) * z ∈ V := by
  classical
  set Lf := Algebra.adjoin L ({f} : Set F) with hLf
  set Kf := IntermediateField.adjoin L ({f} : Set F) with hKf

  have hle : Lf ≤ Kf.toSubalgebra := Algebra.adjoin_le
    (Set.singleton_subset_iff.mpr
      (show f ∈ Kf from IntermediateField.mem_adjoin_simple_self L f))
  let ι : Lf →+* Kf := Subsemiring.inclusion hle
  have hι : ∀ a : Lf, ((ι a : Kf) : F) = (a : F) := fun _ => rfl
  have hιinj : Function.Injective ι := fun a b h => Subtype.ext
    (congrArg (fun x : Kf => (x : F)) h)

  letI algLK : Algebra Lf Kf := ι.toAlgebra
  haveI istLKF : IsScalarTower Lf Kf F := by
    refine IsScalarTower.of_algebraMap_eq' (RingHom.ext fun a => ?_)
    show (a : F) = ((ι a : Kf) : F)
    rfl
  haveI ifrLK : IsFractionRing Lf Kf := by
    refine ⟨⟨?_, ?_, ?_⟩⟩
    ·
      rintro ⟨m, hm⟩
      refine isUnit_iff_ne_zero.mpr fun h => (mem_nonZeroDivisors_iff_ne_zero.mp hm) ?_
      exact hιinj (h.trans (map_zero ι).symm)
    ·
      intro c
      obtain ⟨r, s, hrs⟩ := (IntermediateField.mem_adjoin_simple_iff L (c : F)).mp c.2
      have hrLf : aeval f r ∈ Lf := by
        rw [hLf, Algebra.adjoin_singleton_eq_range_aeval]; exact ⟨r, rfl⟩
      have hsLf : aeval f s ∈ Lf := by
        rw [hLf, Algebra.adjoin_singleton_eq_range_aeval]; exact ⟨s, rfl⟩
      rcases eq_or_ne (aeval f s) 0 with hs0 | hs0
      · have hc0 : c = 0 := Subtype.ext (show (c : F) = 0 from by rw [hrs, hs0, div_zero])
        exact ⟨⟨0, 1⟩, by rw [hc0]; simp⟩
      · refine ⟨⟨⟨aeval f r, hrLf⟩,
          ⟨⟨aeval f s, hsLf⟩,
            mem_nonZeroDivisors_iff_ne_zero.mpr fun h => hs0 (Subtype.ext_iff.mp h)⟩⟩, ?_⟩
        apply Subtype.ext
        show (c : F) * aeval f s = aeval f r
        rw [hrs, div_mul_cancel₀ _ hs0]
    ·
      intro a b h
      exact ⟨1, by rw [hιinj h]⟩

  have hz : IsIntegral Kf z := IsIntegral.of_finite Kf z

  obtain ⟨⟨m, hm⟩, hint⟩ :=
    hz.exists_multiple_integral_of_isLocalization (nonZeroDivisors Lf)
  refine ⟨m, mem_nonZeroDivisors_iff_ne_zero.mp hm, fun V hL hfV => ?_⟩

  have hsmul : (m : F) * z = (m : Lf) • z := (Algebra.smul_def m z).symm
  rw [hsmul]

  set s : Set F := Set.range (algebraMap L F) ∪ {f}
  have hcl : Subring.closure s = Lf.toSubring :=
    (Algebra.adjoin_eq_ring_closure ({f} : Set F)).symm
  have hint2 : IsIntegral (Subring.closure s) ((m : Lf) • z) := by
    refine hint.map_of_comp_eq (Subring.inclusion hcl.ge) (RingHom.id F) ?_
    ext a; rfl
  have hmem : (m : Lf) • z ∈ (integralClosure (Subring.closure s) F).toSubring := hint2
  rw [← iInf_valuationSubring_superset (s := s)] at hmem
  simp only [Subring.mem_iInf] at hmem
  exact hmem ⟨V, fun x hx => hx.elim (fun ⟨c, hc⟩ => hc ▸ hL c) (fun hx => hx ▸ hfV)⟩

end
end S_Algebra_exists_adjoin_ne_zero_mul_forall_valuationSubring_mem
end P2MW

-- merged from Theorems/Thm_Algebra_exists_adjoin_ne_zero_mul_forall_valuationSubring_mem.lean
section
theorem Algebra.exists_adjoin_ne_zero_mul_forall_valuationSubring_mem
    {L : Type*} [Field L] {F : Type*} [Field F] [Algebra L F]
    (f : F) [FiniteDimensional (IntermediateField.adjoin L ({f} : Set F)) F]
    (z : F) :
    ∃ q₀ : Algebra.adjoin L ({f} : Set F), q₀ ≠ 0 ∧
      ∀ V : ValuationSubring F, (∀ a : L, algebraMap L F a ∈ V) → f ∈ V → (q₀ : F) * z ∈ V := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_adjoin_ne_zero_mul_forall_valuationSubring_mem.solution

end
