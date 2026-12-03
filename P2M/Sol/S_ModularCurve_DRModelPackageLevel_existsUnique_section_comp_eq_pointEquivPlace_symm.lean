import Mathlib.Algebra.Azumaya.Basic
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.RegularCategory.Basic
import Mathlib.CategoryTheory.Sites.Coherent.CoherentTopology
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.GradedAlgebra.Noetherian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.TotallySplit
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib
import Definitions.Def_ModularCurve_DRModelPackageLevel
namespace P2MW.S_ModularCurve_DRModelPackageLevel_existsUnique_section_comp_eq_pointEquivPlace_symm

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve NeronModelInfra IsLocalRing ModularCurve ModularCurve.DRLevel

attribute [local instance] ModularCurve.DRModelPackageLevel.neZero_mul

namespace KcG1a

end KcG1a

theorem solution
    (N₀ p : ℕ) [NeZero N₀] [Fact p.Prime] (hpN₀ : ¬ p ∣ N₀) (𝔓 : DRModelPackageLevel N₀ p hpN₀)
    (A : ValuationSubring (AlgebraicClosure ℚ))
    (ρ : R p →+* ↥A) (hρ : A.subtype.comp ρ = algebraMap (R p) (AlgebraicClosure ℚ))
    (V : Place (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (N₀ * p))) :
    ∃! s : SchemeHomOver (Spec.map (CommRingCat.ofHom ρ)) (toBase N₀ p),
      Spec.map (CommRingCat.ofHom A.subtype) ≫ s.1 =
        ((𝔓.Meta.pointEquivPlace).symm V).1 ≫ 𝔓.eeta ≫
          pullback.fst (toBase N₀ p) (Spec.map (CommRingCat.ofHom (algebraMap (R p) (AlgebraicClosure ℚ)))) := by
  haveI : IsProper (toBase N₀ p) := 𝔓.isProper
  have hVC : ValuativeCriterion (toBase N₀ p) := by
    have h : (ValuativeCriterion ⊓ @QuasiCompact ⊓ @QuasiSeparated ⊓ @LocallyOfFiniteType) (toBase N₀ p) := by
      rw [← IsProper.eq_valuativeCriterion]; infer_instance
    exact h.1.1.1

  have halg : (algebraMap ↥A (AlgebraicClosure ℚ)) = A.subtype := rfl
  set pt : Spec (CommRingCat.of (AlgebraicClosure ℚ)) ⟶ X N₀ p :=
    ((𝔓.Meta.pointEquivPlace).symm V).1 ≫ 𝔓.eeta ≫
      pullback.fst (toBase N₀ p) (Spec.map (CommRingCat.ofHom (algebraMap (R p) (AlgebraicClosure ℚ)))) with hpt
  have hsq : CommSq pt (Spec.map (CommRingCat.ofHom (algebraMap ↥A (AlgebraicClosure ℚ)))) (toBase N₀ p)
      (Spec.map (CommRingCat.ofHom ρ)) := by
    constructor
    rw [hpt, Category.assoc, Category.assoc, pullback.condition, ← Category.assoc 𝔓.eeta, 𝔓.heeta,
      ← Category.assoc, ((𝔓.Meta.pointEquivPlace).symm V).2, Category.id_comp, ← Spec.map_comp,
      ← CommRingCat.ofHom_comp, halg, hρ]
  let S : ValuativeCommSq (toBase N₀ p) :=
    { R := ↥A, K := AlgebraicClosure ℚ, i₁ := pt, i₂ := Spec.map (CommRingCat.ofHom ρ), commSq := hsq }
  obtain ⟨hU⟩ := hVC S
  let L : hsq.LiftStruct := (default : S.commSq.LiftStruct)
  refine ⟨⟨L.l, L.fac_right⟩, ?_, ?_⟩
  · show Spec.map (CommRingCat.ofHom A.subtype) ≫ L.l = pt
    rw [← halg]; exact L.fac_left
  · rintro ⟨s, hs⟩ hs'
    have hL' : (⟨s, by rw [← halg] at hs'; exact hs', hs⟩ : S.commSq.LiftStruct) = L := Subsingleton.elim _ _
    exact Subtype.ext (congrArg CommSq.LiftStruct.l hL')
