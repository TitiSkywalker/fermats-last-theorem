import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Constructions.ProjectiveFamilyContent
import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.OuterMeasure.OfAddContent
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.FractionalIdeal
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Basic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Probability.Kernel.CondDistrib
import Mathlib.Probability.Kernel.IonescuTulcea.PartialTraj
import Mathlib.Probability.Kernel.SetIntegral
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Profinite
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_mixedEmbedding_exists_continuousLinearEquiv_measurePreserving_fst_eq_of_isComplex

set_option autoImplicit false

open MeasureTheory NumberField

namespace SplitCoordComplex

variable (K : Type) [Field K] [NumberField K]

abbrev RIdx := {v : NumberField.InfinitePlace K // v.IsReal}

abbrev CIdx := {w : NumberField.InfinitePlace K // w.IsComplex}

open scoped Classical in

noncomputable def splitLinearEquiv (i₀ : CIdx K) :
    NumberField.mixedEmbedding.mixedSpace K ≃ₗ[ℝ]
      (ℂ × ((RIdx K → ℝ) × ({w : CIdx K // w ≠ i₀} → ℂ))) where
  toFun X := (X.2 i₀, (X.1, fun w => X.2 w.1))
  invFun Y := (Y.2.1, fun w => if h : w = i₀ then Y.1 else Y.2.2 ⟨w, h⟩)
  map_add' X Y := by rfl
  map_smul' c X := by rfl
  left_inv X := by
    rcases X with ⟨f, g⟩
    simp only [Prod.mk.injEq, true_and]
    funext w
    by_cases h : w = i₀
    · subst h; simp
    · simp [h]
  right_inv Y := by
    rcases Y with ⟨r, f, g⟩
    simp only [Prod.mk.injEq]
    refine ⟨by simp, trivial, ?_⟩
    funext w
    have hw : (w : CIdx K) ≠ i₀ := w.2
    simp [hw]

open scoped Classical in

theorem measurePreserving_splitLinearEquiv (i₀ : CIdx K) :
    MeasurePreserving (splitLinearEquiv K i₀) volume volume := by

  letI instF : Fintype {w : CIdx K // w = i₀} := Subtype.fintype fun w => w = i₀

  have h0 : MeasurePreserving (Prod.swap : NumberField.mixedEmbedding.mixedSpace K → (CIdx K → ℂ) × (RIdx K → ℝ))
      volume volume :=
    Measure.measurePreserving_swap

  have h1 := volume_preserving_piEquivPiSubtypeProd (fun _ : CIdx K => ℂ) (fun w => w = i₀)
  have hA := (h1.prod (MeasurePreserving.id (volume : Measure (RIdx K → ℝ)))).comp h0

  have hB := (volume_preserving_prodAssoc
    (α₁ := ({w : CIdx K // w = i₀} → ℂ)) (β₁ := ({w : CIdx K // ¬ w = i₀} → ℂ)) (γ₁ := (RIdx K → ℝ)))
  have hAB := hB.comp hA

  have h3 : MeasurePreserving
      (Prod.swap : ({w : CIdx K // ¬ w = i₀} → ℂ) × (RIdx K → ℝ) → (RIdx K → ℝ) × ({w : CIdx K // ¬ w = i₀} → ℂ))
      volume volume :=
    Measure.measurePreserving_swap
  have hC := (MeasurePreserving.id (volume : Measure ({w : CIdx K // w = i₀} → ℂ))).prod h3
  have hABC := hC.comp hAB

  have h4 := measurePreserving_piUnique (ι := {w : CIdx K // w = i₀}) (fun _ => (volume : Measure ℂ))
  have hD := h4.prod (MeasurePreserving.id
    (volume : Measure ((RIdx K → ℝ) × ({w : CIdx K // ¬ w = i₀} → ℂ))))
  have hABCD := hD.comp hABC

  have hfun : (⇑(splitLinearEquiv K i₀) : NumberField.mixedEmbedding.mixedSpace K →
      ℂ × ((RIdx K → ℝ) × ({w : CIdx K // w ≠ i₀} → ℂ))) =
      (Prod.map (⇑(MeasurableEquiv.piUnique fun _ : {w : CIdx K // w = i₀} => ℂ)) id) ∘
        ((Prod.map id Prod.swap) ∘
          ((⇑(MeasurableEquiv.prodAssoc :
              (({w : CIdx K // w = i₀} → ℂ) × ({w : CIdx K // ¬ w = i₀} → ℂ)) × (RIdx K → ℝ) ≃ᵐ
                ({w : CIdx K // w = i₀} → ℂ) × (({w : CIdx K // ¬ w = i₀} → ℂ) × (RIdx K → ℝ)))) ∘
            (Prod.map (⇑(MeasurableEquiv.piEquivPiSubtypeProd (fun _ : CIdx K => ℂ) fun w => w = i₀)) id ∘
              Prod.swap))) := by
    funext X
    rfl
  rw [hfun]
  exact hABCD

end SplitCoordComplex

open scoped Classical in
theorem solution
    (K : Type) [Field K] [NumberField K] (i₀ : {v : NumberField.InfinitePlace K // v.IsComplex}) :
    ∃ e : NumberField.mixedEmbedding.mixedSpace K ≃L[ℝ] (ℂ × (({v : NumberField.InfinitePlace K // v.IsReal} → ℝ) × ({w : {w : NumberField.InfinitePlace K // w.IsComplex} // w ≠ i₀} → ℂ))),
      MeasurePreserving e volume volume ∧
      ∀ X : NumberField.mixedEmbedding.mixedSpace K, (e X).1 = X.2 i₀ :=
  ⟨(SplitCoordComplex.splitLinearEquiv K i₀).toContinuousLinearEquiv,
    SplitCoordComplex.measurePreserving_splitLinearEquiv K i₀, fun _ => rfl⟩

end S_NumberField_mixedEmbedding_exists_continuousLinearEquiv_measurePreserving_fst_eq_of_isComplex
end P2MW

-- merged from Theorems/Thm_NumberField_mixedEmbedding_exists_continuousLinearEquiv_measurePreserving_fst_eq_of_isComplex.lean
section
set_option autoImplicit false

open MeasureTheory NumberField

open scoped Classical in

theorem NumberField.mixedEmbedding.exists_continuousLinearEquiv_measurePreserving_fst_eq_of_isComplex
    (K : Type) [Field K] [NumberField K] (i₀ : {v : NumberField.InfinitePlace K // v.IsComplex}) :
    ∃ e : NumberField.mixedEmbedding.mixedSpace K ≃L[ℝ] (ℂ × (({v : NumberField.InfinitePlace K // v.IsReal} → ℝ) × ({w : {w : NumberField.InfinitePlace K // w.IsComplex} // w ≠ i₀} → ℂ))),
      MeasurePreserving e volume volume ∧
      ∀ X : NumberField.mixedEmbedding.mixedSpace K, (e X).1 = X.2 i₀ := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_exists_continuousLinearEquiv_measurePreserving_fst_eq_of_isComplex.solution

end
