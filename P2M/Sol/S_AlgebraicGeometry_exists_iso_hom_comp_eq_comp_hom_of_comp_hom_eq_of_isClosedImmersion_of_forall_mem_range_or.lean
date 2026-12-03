import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.Henselian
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_iso_hom_comp_eq_comp_hom_of_comp_hom_eq_of_isClosedImmersion_of_forall_mem_range_or

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

namespace C2StabAux

theorem ker_eq_vanishingIdeal {X Y : Scheme.{u}} [IsReduced X] (f : X ⟶ Y) :
    f.ker = Scheme.IdealSheafData.vanishingIdeal (TopologicalSpace.Closeds.closure (Set.range f.base)) := by
  rw [← Scheme.IdealSheafData.map_bot, ← Scheme.nilradical_eq_bot (X := X),
    ← Scheme.IdealSheafData.vanishingIdeal_top, Scheme.IdealSheafData.map_vanishingIdeal]
  congr 1
  ext1
  simp [Set.image_univ]

theorem image_eq_of_forall_mem_or {α : Type u} [TopologicalSpace α] (e : α ≃ₜ α) (Z₁ Z₂ : Set α)
    (hZ₁ : IsClosed Z₁) (hZ₂ : IsClosed Z₂) (hirr : IsPreirreducible Z₂)
    (hcover : ∀ z, z ∈ Z₁ ∨ z ∈ Z₂) (hfix : ∀ z ∈ Z₁, e z = z) : e '' Z₂ = Z₂ := by
  have key : ∀ (g : α ≃ₜ α), (∀ z ∈ Z₁, g z = z) → g '' Z₂ ⊆ Z₂ ∨ (∀ z ∈ Z₂, g z = z) := by
    intro g hg
    have hirr' : IsPreirreducible (g '' Z₂) := hirr.image g g.continuous.continuousOn
    rcases (isPreirreducible_iff_isClosed_union_isClosed.mp hirr') Z₁ Z₂ hZ₁ hZ₂
        (by rintro _ ⟨z, hz, rfl⟩; exact hcover _) with h | h
    · right
      intro z hz
      have h1 : g z ∈ Z₁ := h ⟨z, hz, rfl⟩
      have h2 : g (g z) = g z := hg _ h1
      exact g.injective h2
    · left; exact h
  rcases key e hfix with h | h
  · refine subset_antisymm h ?_
    have hfix' : ∀ z ∈ Z₁, e.symm z = z := fun z hz => by
      rw [Homeomorph.symm_apply_eq]; exact (hfix z hz).symm
    rcases key e.symm hfix' with h' | h'
    · intro z hz
      exact ⟨e.symm z, h' ⟨z, hz, rfl⟩, e.apply_symm_apply z⟩
    · intro z hz
      refine ⟨z, hz, ?_⟩
      have := h' z hz
      rw [Homeomorph.symm_apply_eq] at this
      exact this.symm
  · ext y
    constructor
    · rintro ⟨z, hz, rfl⟩; rw [h z hz]; exact hz
    · intro hy; exact ⟨y, hy, h y hy⟩

end C2StabAux

theorem solution
    {X C₁ C₂ S : Scheme.{u}} (x : X ⟶ S) (c₂ : C₂ ⟶ S)
    (i₁ : C₁ ⟶ X) (i₂ : C₂ ⟶ X) (hi₂ : i₂ ≫ x = c₂)
    [IsClosedImmersion i₁] [IsClosedImmersion i₂] [IsIntegral C₂]
    (hcover : ∀ z : X, z ∈ Set.range i₁.base ∨ z ∈ Set.range i₂.base)
    (w : X ≅ X) (hw : w.hom ≫ x = x) (hfix : i₁ ≫ w.hom = i₁) :
    ∃ α₂ : C₂ ≅ C₂, α₂.hom ≫ c₂ = c₂ ∧ α₂.hom ≫ i₂ = i₂ ≫ w.hom  := by
  classical

  let e : ↥X ≃ₜ ↥X := TopCat.homeoOfIso (Scheme.forgetToTop.mapIso w)
  have he : ∀ z, e z = w.hom.base z := fun z => rfl
  have hfix' : ∀ z ∈ Set.range i₁.base, e z = z := by
    rintro _ ⟨c, rfl⟩
    have h := Scheme.Hom.comp_apply i₁ w.hom c
    rw [hfix] at h
    exact h.symm
  have hZ₁ : IsClosed (Set.range i₁.base) := i₁.isClosedEmbedding.isClosed_range
  have hZ₂ : IsClosed (Set.range i₂.base) := i₂.isClosedEmbedding.isClosed_range
  have hirr : IsPreirreducible (Set.range i₂.base) := by
    rw [← Set.image_univ]
    exact (IrreducibleSpace.isIrreducible_univ (X := ↥C₂)).isPreirreducible.image _ i₂.base.hom.continuous.continuousOn
  have himg : w.hom.base '' Set.range i₂.base = Set.range i₂.base :=
    C2StabAux.image_eq_of_forall_mem_or e _ _ hZ₁ hZ₂ hirr hcover hfix'
  have hrange : Set.range (i₂ ≫ w.hom).base = Set.range i₂.base := by
    have hc : ⇑(i₂ ≫ w.hom).base = w.hom.base ∘ i₂.base := funext fun c => Scheme.Hom.comp_apply i₂ w.hom c
    rw [hc, Set.range_comp, himg]

  have hker : i₂.ker = (i₂ ≫ w.hom).ker := by
    rw [C2StabAux.ker_eq_vanishingIdeal, C2StabAux.ker_eq_vanishingIdeal, hrange]
  haveI : IsClosedImmersion (i₂ ≫ w.hom) := inferInstance
  haveI := IsClosedImmersion.isIso_lift i₂ (i₂ ≫ w.hom) hker
  refine ⟨asIso (IsClosedImmersion.lift i₂ (i₂ ≫ w.hom) hker.le), ?_, ?_⟩
  · rw [asIso_hom, ← hi₂, ← Category.assoc, IsClosedImmersion.lift_fac, Category.assoc, hw]
  · rw [asIso_hom, IsClosedImmersion.lift_fac]

end S_AlgebraicGeometry_exists_iso_hom_comp_eq_comp_hom_of_comp_hom_eq_of_isClosedImmersion_of_forall_mem_range_or
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_iso_hom_comp_eq_comp_hom_of_comp_hom_eq_of_isClosedImmersion_of_forall_mem_range_or.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.exists_iso_hom_comp_eq_comp_hom_of_comp_hom_eq_of_isClosedImmersion_of_forall_mem_range_or
    {X C₁ C₂ S : Scheme.{u}} (x : X ⟶ S) (c₂ : C₂ ⟶ S)
    (i₁ : C₁ ⟶ X) (i₂ : C₂ ⟶ X) (hi₂ : i₂ ≫ x = c₂)
    [IsClosedImmersion i₁] [IsClosedImmersion i₂] [IsIntegral C₂]
    (hcover : ∀ z : X, z ∈ Set.range i₁.base ∨ z ∈ Set.range i₂.base)
    (w : X ≅ X) (hw : w.hom ≫ x = x) (hfix : i₁ ≫ w.hom = i₁) :
    ∃ α₂ : C₂ ≅ C₂, α₂.hom ≫ c₂ = c₂ ∧ α₂.hom ≫ i₂ = i₂ ≫ w.hom  := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_iso_hom_comp_eq_comp_hom_of_comp_hom_eq_of_isClosedImmersion_of_forall_mem_range_or.solution

end
