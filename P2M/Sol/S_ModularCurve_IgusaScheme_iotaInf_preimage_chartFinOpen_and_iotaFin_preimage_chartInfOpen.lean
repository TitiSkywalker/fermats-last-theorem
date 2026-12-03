import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Satisfiability
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.Tactic.ModCases
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_IgusaScheme
import P2M.Util
namespace P2MW.S_ModularCurve_IgusaScheme_iotaInf_preimage_chartFinOpen_and_iotaFin_preimage_chartInfOpen

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry ModularCurve P2MW.S_ModularCurve_IgusaScheme_iotaInf_preimage_chartFinOpen_and_iotaFin_preimage_chartInfOpen.ModularCurve ModularCurve.IgusaScheme P2MW.S_ModularCurve_IgusaScheme_iotaInf_preimage_chartFinOpen_and_iotaFin_preimage_chartInfOpen.ModularCurve.IgusaScheme"

namespace ModularCurve
p2m_export "ModularCurve" "IgusaScheme"
namespace IgusaScheme
p2m_export "ModularCurve.IgusaScheme" "chartAlgFin chartAlgInf chartAlgMid jChartFin jInvChartInf inclFin inclInf isLocalization_away_inclFin isLocalization_away_inclInf XFin XInf XMid fFin fInf ιFin ιInf chartFinOpen chartInfOpen"
p2m_open "ModularCurve.IgusaScheme ModularCurve"

section ChartIntersection

variable (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime]

theorem ιFin_apply_eq_ιInf_apply_iff (a : ↥(XFin N ℓ)) (b : ↥(XInf N ℓ)) :
    (ιFin N ℓ).base a = (ιInf N ℓ).base b ↔ ∃ m : ↥(XMid N ℓ), (fFin N ℓ).base m = a ∧ (fInf N ℓ).base m = b := by
  have h := Scheme.IsLocallyDirected.ι_eq_ι_iff (F := span (fFin N ℓ) (fInf N ℓ))
    (i := WalkingSpan.left) (j := WalkingSpan.right) (xi := a) (xj := b)
  have h' : (ιFin N ℓ).base a = (ιInf N ℓ).base b ↔
      ∃ (k : WalkingSpan) (fi : k ⟶ WalkingSpan.left) (fj : k ⟶ WalkingSpan.right)
        (x : ↥((span (fFin N ℓ) (fInf N ℓ)).obj k)),
        ((span (fFin N ℓ) (fInf N ℓ)).map fi).base x = a ∧ ((span (fFin N ℓ) (fInf N ℓ)).map fj).base x = b := h
  rw [h']
  constructor
  · rintro ⟨k, fi, fj, x, ha, hb⟩
    rcases k with (_ | _ | _)
    · obtain rfl : fi = WidePushoutShape.Hom.init _ := Subsingleton.elim _ _
      obtain rfl : fj = WidePushoutShape.Hom.init _ := Subsingleton.elim _ _
      exact ⟨x, ha, hb⟩
    · change WidePushoutShape.Hom _ _ at fj; cases fj
    · change WidePushoutShape.Hom _ _ at fi; cases fi
  · rintro ⟨m, ha, hb⟩
    exact ⟨WalkingSpan.zero, WalkingSpan.Hom.fst, WalkingSpan.Hom.snd, m, ha, hb⟩

theorem ιInf_apply_mem_range_ιFin_iff (b : ↥(XInf N ℓ)) :
    (ιInf N ℓ).base b ∈ Set.range (ιFin N ℓ).base ↔ b ∈ Set.range (fInf N ℓ).base := by
  constructor
  · rintro ⟨a, ha⟩
    obtain ⟨m, -, hm⟩ := (ιFin_apply_eq_ιInf_apply_iff N ℓ a b).mp ha
    exact ⟨m, hm⟩
  · rintro ⟨m, rfl⟩
    exact ⟨(fFin N ℓ).base m, (ιFin_apply_eq_ιInf_apply_iff N ℓ _ _).mpr ⟨m, rfl, rfl⟩⟩

theorem ιFin_apply_mem_range_ιInf_iff (a : ↥(XFin N ℓ)) :
    (ιFin N ℓ).base a ∈ Set.range (ιInf N ℓ).base ↔ a ∈ Set.range (fFin N ℓ).base := by
  constructor
  · rintro ⟨b, hb⟩
    obtain ⟨m, hm, -⟩ := (ιFin_apply_eq_ιInf_apply_iff N ℓ a b).mp hb.symm
    exact ⟨m, hm⟩
  · rintro ⟨m, rfl⟩
    exact ⟨(fInf N ℓ).base m, ((ιFin_apply_eq_ιInf_apply_iff N ℓ _ _).mpr ⟨m, rfl, rfl⟩).symm⟩

set_option synthInstance.maxHeartbeats 1600000 in

theorem range_fInf :
    Set.range (fInf N ℓ).base = (PrimeSpectrum.basicOpen (jInvChartInf N ℓ) : Set (PrimeSpectrum ↥(chartAlgInf N ℓ))) := by
  letI := (inclInf N ℓ).toRingHom.toAlgebra
  haveI := isLocalization_away_inclInf N ℓ
  exact PrimeSpectrum.localization_away_comap_range (chartAlgMid N ℓ) (jInvChartInf N ℓ)

set_option synthInstance.maxHeartbeats 1600000 in

theorem range_fFin :
    Set.range (fFin N ℓ).base = (PrimeSpectrum.basicOpen (jChartFin N ℓ) : Set (PrimeSpectrum ↥(chartAlgFin N ℓ))) := by
  letI := (inclFin N ℓ).toRingHom.toAlgebra
  haveI := isLocalization_away_inclFin N ℓ
  exact PrimeSpectrum.localization_away_comap_range (chartAlgMid N ℓ) (jChartFin N ℓ)

end ChartIntersection

end ModularCurve.IgusaScheme

open _root_.ModularCurve.IgusaScheme _root_.P2MW.S_ModularCurve_IgusaScheme_iotaInf_preimage_chartFinOpen_and_iotaFin_preimage_chartInfOpen.ModularCurve.IgusaScheme in
theorem solution (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime] :
    ιInf N ℓ ⁻¹ᵁ chartFinOpen N ℓ = PrimeSpectrum.basicOpen (jInvChartInf N ℓ) ∧
    ιFin N ℓ ⁻¹ᵁ chartInfOpen N ℓ = PrimeSpectrum.basicOpen (jChartFin N ℓ) := by
  constructor
  · apply TopologicalSpace.Opens.ext
    ext b
    change (ιInf N ℓ).base b ∈ Set.range (ιFin N ℓ).base ↔ b ∈ (PrimeSpectrum.basicOpen (jInvChartInf N ℓ) : Set (PrimeSpectrum ↥(chartAlgInf N ℓ)))
    rw [ιInf_apply_mem_range_ιFin_iff, range_fInf]
    exact Iff.rfl
  · apply TopologicalSpace.Opens.ext
    ext a
    change (ιFin N ℓ).base a ∈ Set.range (ιInf N ℓ).base ↔ a ∈ (PrimeSpectrum.basicOpen (jChartFin N ℓ) : Set (PrimeSpectrum ↥(chartAlgFin N ℓ)))
    rw [ιFin_apply_mem_range_ιInf_iff, range_fFin]
    exact Iff.rfl
