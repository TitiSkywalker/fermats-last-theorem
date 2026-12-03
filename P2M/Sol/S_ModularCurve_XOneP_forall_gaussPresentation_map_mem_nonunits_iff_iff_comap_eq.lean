import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ModularCurve_XOneP_forall_gaussPresentation_map_mem_nonunits_iff_iff_comap_eq

set_option autoImplicit false

namespace ValuationSubring
p2m_export "ValuationSubring" "comap mem_comap nonunits_le_nonunits mem_nonunits_iff_or nonunits nonunits_subset valuation"
p2m_open "ValuationSubring"

variable {K K' : Type*} [Field K] [Field K']

theorem map_mem_nonunits_iff (V : ValuationSubring K') (ι : K →+* K') (f : K) :
    ι f ∈ V.nonunits ↔ f ∈ (V.comap ι).nonunits := by
  rw [mem_nonunits_iff_or, mem_nonunits_iff_or, mem_comap, map_inv₀, map_eq_zero_iff ι ι.injective]

theorem forall_mem_map_mem_nonunits_iff_iff_comap_eq (V : ValuationSubring K') (ι : K →+* K')
    (W₀ W₁ : ValuationSubring K) (hV : V.comap ι = W₀ ∨ V.comap ι = W₁) :
    (∀ f : K, f ∈ W₀ → (ι f ∈ V.nonunits ↔ f ∈ W₀.nonunits)) ↔ V.comap ι = W₀ := by
  constructor
  · intro h
    rcases hV with hV | hV
    · exact hV
    · have key : ∀ f : K, f ∈ W₀ → (f ∈ W₁.nonunits ↔ f ∈ W₀.nonunits) := fun f hf => by
        rw [← h f hf, map_mem_nonunits_iff, hV]
      by_cases hle : W₀ ≤ W₁
      ·
        rw [hV]
        refine le_antisymm ?_ hle
        rw [← nonunits_le_nonunits]
        intro f hf
        exact (key f (nonunits_subset hf)).mpr hf
      · exfalso
        obtain ⟨g, hg0, hg1⟩ := Set.not_subset.mp hle

        have hgu : g ∉ W₀.nonunits := fun hn => hg1 (nonunits_subset ((key g hg0).mpr hn))
        rw [mem_nonunits_iff_or, not_or, not_not] at hgu
        obtain ⟨hgne, hginv⟩ := hgu

        have h1 : g⁻¹ ∈ W₁.nonunits := by
          rw [mem_nonunits_iff_or, inv_inv]; exact Or.inr hg1
        have h2 : g⁻¹ ∈ W₀.nonunits := (key g⁻¹ hginv).mp h1
        rw [mem_nonunits_iff_or, inv_inv] at h2
        rcases h2 with h2 | h2
        · exact hgne (inv_eq_zero.mp h2)
        · exact h2 hg0
  · intro hV f hf
    rw [map_mem_nonunits_iff, hV]

end ValuationSubring

theorem solution
    (A : Type*) [CommRing A] [IsLocalRing A] (L : Type*) [Field L] [Algebra A L]
    (K : IntermediateField L (LaurentSeries L))
    (W₀ W₁ : ValuationSubring ↥K)
    (h4 : ∀ f : ↥K, f ∈ W₀ ↔ ∃ x y : PowerSeries A, y.map (IsLocalRing.residue A) ≠ 0 ∧
        (f : LaurentSeries L) * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
          = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L)))
    (h6 : ∀ (f : ↥K) (x y : PowerSeries A), y.map (IsLocalRing.residue A) ≠ 0 →
        (f : LaurentSeries L) * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
          = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L)) →
        (f ∈ W₀.nonunits ↔ x.map (IsLocalRing.residue A) = 0))
    (K' : Type*) [Field K'] (ι : ↥K →+* K') (V : ValuationSubring K')
    (hV : V.comap ι = W₀ ∨ V.comap ι = W₁) :
    (∀ (f : ↥K) (x y : PowerSeries A), y.map (IsLocalRing.residue A) ≠ 0 →
        (f : LaurentSeries L) * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
          = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L)) →
        (ι f ∈ V.nonunits ↔ x.map (IsLocalRing.residue A) = 0)) ↔
      V.comap ι = W₀ := by
  rw [← ValuationSubring.forall_mem_map_mem_nonunits_iff_iff_comap_eq V ι W₀ W₁ hV]
  constructor
  · intro h f hf
    obtain ⟨x, y, hy, hxy⟩ := (h4 f).mp hf
    rw [h f x y hy hxy, h6 f x y hy hxy]
  · intro h f x y hy hxy
    rw [h f ((h4 f).mpr ⟨x, y, hy, hxy⟩), h6 f x y hy hxy]

end S_ModularCurve_XOneP_forall_gaussPresentation_map_mem_nonunits_iff_iff_comap_eq
end P2MW

-- merged from Theorems/Thm_ModularCurve_XOneP_forall_gaussPresentation_map_mem_nonunits_iff_iff_comap_eq.lean
section
set_option autoImplicit false

theorem ModularCurve.XOneP.forall_gaussPresentation_map_mem_nonunits_iff_iff_comap_eq
    (A : Type*) [CommRing A] [IsLocalRing A] (L : Type*) [Field L] [Algebra A L]
    (K : IntermediateField L (LaurentSeries L))
    (W₀ W₁ : ValuationSubring ↥K)
    (h4 : ∀ f : ↥K, f ∈ W₀ ↔ ∃ x y : PowerSeries A, y.map (IsLocalRing.residue A) ≠ 0 ∧
        (f : LaurentSeries L) * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
          = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L)))
    (h6 : ∀ (f : ↥K) (x y : PowerSeries A), y.map (IsLocalRing.residue A) ≠ 0 →
        (f : LaurentSeries L) * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
          = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L)) →
        (f ∈ W₀.nonunits ↔ x.map (IsLocalRing.residue A) = 0))
    (K' : Type*) [Field K'] (ι : ↥K →+* K') (V : ValuationSubring K')
    (hV : V.comap ι = W₀ ∨ V.comap ι = W₁) :
    (∀ (f : ↥K) (x y : PowerSeries A), y.map (IsLocalRing.residue A) ≠ 0 →
        (f : LaurentSeries L) * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
          = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L)) →
        (ι f ∈ V.nonunits ↔ x.map (IsLocalRing.residue A) = 0)) ↔
      V.comap ι = W₀ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_XOneP_forall_gaussPresentation_map_mem_nonunits_iff_iff_comap_eq.solution

end
