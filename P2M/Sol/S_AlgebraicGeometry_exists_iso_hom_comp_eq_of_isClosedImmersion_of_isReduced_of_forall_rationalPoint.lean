import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib
import P2M.Sol.S_AlgebraicGeometry_eq_of_isClosed_of_forall_rationalPoint_mem_iff

namespace P2MW.S_AlgebraicGeometry_exists_iso_hom_comp_eq_of_isClosedImmersion_of_isReduced_of_forall_rationalPoint

set_option autoImplicit false

open scoped TensorProduct
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace C3

open TopologicalSpace

theorem ker_eq_vanishingIdeal {T Y : Scheme.{0}} (g : T ⟶ Y) [IsReduced T] :
    g.ker = Scheme.IdealSheafData.vanishingIdeal (Closeds.closure (Set.range g.base)) := by
  rw [← Scheme.IdealSheafData.map_bot, ← Scheme.nilradical_eq_bot (X := T), ← Scheme.IdealSheafData.vanishingIdeal_top,
    Scheme.IdealSheafData.map_vanishingIdeal]
  congr 2
  simp [Set.image_univ]

theorem exists_comp_eq_iff_range_subset {Z T Y : Scheme.{0}} (i : Z ⟶ Y) [IsClosedImmersion i] [IsReduced Z]
    (g : T ⟶ Y) [IsReduced T] :
    (∃ l : T ⟶ Z, l ≫ i = g) ↔ Set.range g.base ⊆ Set.range i.base := by
  constructor
  · rintro ⟨l, rfl⟩ _ ⟨t, rfl⟩
    exact ⟨l.base t, rfl⟩
  · intro H
    have hk : i.ker ≤ g.ker := by
      rw [ker_eq_vanishingIdeal i, ker_eq_vanishingIdeal g]
      exact Scheme.IdealSheafData.vanishingIdeal_antimono (Closeds.gi.gc.monotone_l H)
    exact ⟨IsClosedImmersion.lift i g hk, IsClosedImmersion.lift_fac i g hk⟩

end C3

theorem solution
    {k : Type} [Field k] [IsAlgClosed k] {Y : Scheme.{0}} (f : Y ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType f]
    {Z₁ Z₂ : Scheme.{0}} (i₁ : Z₁ ⟶ Y) (i₂ : Z₂ ⟶ Y) [IsClosedImmersion i₁] [IsClosedImmersion i₂]
    [IsReduced Z₁] [IsReduced Z₂]
    (h : ∀ y : Spec (CommRingCat.of k) ⟶ Y, y ≫ f = 𝟙 _ →
      ((∃ z : Spec (CommRingCat.of k) ⟶ Z₁, z ≫ i₁ = y) ↔ (∃ z : Spec (CommRingCat.of k) ⟶ Z₂, z ≫ i₂ = y))) :
    ∃ e : Z₁ ≅ Z₂, e.hom ≫ i₂ = i₁ := by
  classical

  have hc₁ : IsClosed (Set.range i₁.base) := i₁.isClosedEmbedding.isClosed_range
  have hc₂ : IsClosed (Set.range i₂.base) := i₂.isClosedEmbedding.isClosed_range

  have hpt : ∀ {Z : Scheme.{0}} (i : Z ⟶ Y) [IsClosedImmersion i] [IsReduced Z] (y : Spec (CommRingCat.of k) ⟶ Y),
      (∃ z : Spec (CommRingCat.of k) ⟶ Z, z ≫ i = y) ↔ y.base (IsLocalRing.closedPoint k) ∈ Set.range i.base := by
    intro Z i _ _ y
    rw [C3.exists_comp_eq_iff_range_subset i y]
    constructor
    · intro H; exact H ⟨_, rfl⟩
    · rintro H _ ⟨t, rfl⟩
      rw [Subsingleton.elim t (IsLocalRing.closedPoint k)]
      exact H

  have hS : Set.range i₁.base = Set.range i₂.base :=
    AlgebraicGeometry.eq_of_isClosed_of_forall_rationalPoint_mem_iff f hc₁ hc₂ fun y hy => by
      rw [← hpt i₁ y, ← hpt i₂ y]
      exact h y hy

  have hker : i₂.ker = i₁.ker := by
    rw [C3.ker_eq_vanishingIdeal i₁, C3.ker_eq_vanishingIdeal i₂, hS]
  haveI := IsClosedImmersion.isIso_lift i₂ i₁ hker
  exact ⟨asIso (IsClosedImmersion.lift i₂ i₁ hker.le), IsClosedImmersion.lift_fac i₂ i₁ hker.le⟩

end S_AlgebraicGeometry_exists_iso_hom_comp_eq_of_isClosedImmersion_of_isReduced_of_forall_rationalPoint
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_iso_hom_comp_eq_of_isClosedImmersion_of_isReduced_of_forall_rationalPoint.lean
section
set_option autoImplicit false

open scoped TensorProduct
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.exists_iso_hom_comp_eq_of_isClosedImmersion_of_isReduced_of_forall_rationalPoint
    {k : Type} [Field k] [IsAlgClosed k] {Y : Scheme.{0}} (f : Y ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType f]
    {Z₁ Z₂ : Scheme.{0}} (i₁ : Z₁ ⟶ Y) (i₂ : Z₂ ⟶ Y) [IsClosedImmersion i₁] [IsClosedImmersion i₂]
    [IsReduced Z₁] [IsReduced Z₂]
    (h : ∀ y : Spec (CommRingCat.of k) ⟶ Y, y ≫ f = 𝟙 _ →
      ((∃ z : Spec (CommRingCat.of k) ⟶ Z₁, z ≫ i₁ = y) ↔ (∃ z : Spec (CommRingCat.of k) ⟶ Z₂, z ≫ i₂ = y))) :
    ∃ e : Z₁ ≅ Z₂, e.hom ≫ i₂ = i₁ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_iso_hom_comp_eq_of_isClosedImmersion_of_isReduced_of_forall_rationalPoint.solution

end
