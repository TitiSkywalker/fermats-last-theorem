module

public import Mathlib
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
public import P2M.Sol.S_AlgebraicGeometry_GeometricallyIrreducible_geometricallyConnected
public import P2M.Sol.S_AlgebraicGeometry_bijective_appTop_of_universallyClosed_of_geometricallyReduced_of_geometricallyConnected
public import P2M.Sol.S_AlgebraicGeometry_Smooth_isReduced_of_isReduced_of_isLocallyNoetherian
public import P2M.Sol.S_AlgebraicGeometry_bijective_appTop_pullback_snd_of_bijective_appTop
public import Theorems.Thm_AlgebraicGeometry_geometricallyConnected_of_bijective_algebraMap_sections
public import P2M.Sol.S_AlgebraicGeometry_isIntegral_of_smooth_of_preconnectedSpace
public import P2M.Sol.S_AlgebraicGeometry_geometricallyIrreducible_of_irreducibleSpace_pullback_of_isAlgClosed
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_geometricallyIrreducible_iff_bijective_appTop_of_isProper_of_smooth
attribute [-simp] RegularLocalRingQuotientAscent.dualNumberFst_apply

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace H2a2N1

variable {K : Type u} [Field K] {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of K))

theorem geometricallyReduced_of_smooth [Smooth g] : GeometricallyReduced g := by
  refine ⟨fun L _ y Z fst snd h => ?_⟩
  haveI : Smooth snd := MorphismProperty.of_isPullback (P := @Smooth) h inferInstance
  exact AlgebraicGeometry.Smooth.isReduced_of_isReduced_of_isLocallyNoetherian snd

theorem bijective_of_geometricallyIrreducible [IsProper g] [Smooth g] [GeometricallyIrreducible g] :
    Function.Bijective ((Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ g.appTop).hom := by
  haveI := AlgebraicGeometry.GeometricallyIrreducible.geometricallyConnected g
  haveI := geometricallyReduced_of_smooth g
  have h := AlgebraicGeometry.bijective_appTop_of_universallyClosed_of_geometricallyReduced_of_geometricallyConnected g
  rw [CommRingCat.hom_comp]
  exact h.comp (ConcreteCategory.bijective_of_isIso (Scheme.ΓSpecIso (CommRingCat.of K)).inv)

theorem geometricallyIrreducible_of_bijective [IsProper g] [Smooth g] [Nonempty ↥X]
    (hb : Function.Bijective ((Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ g.appTop).hom) :
    GeometricallyIrreducible g := by
  haveI : CompactSpace ↥X := QuasiCompact.compactSpace_of_compactSpace g
  haveI : QuasiSeparatedSpace ↥X := quasiSeparatedSpace_of_quasiSeparated g

  haveI hgc : GeometricallyConnected g := by
    refine AlgebraicGeometry.geometricallyConnected_of_bijective_algebraMap_sections g fun A _ _ => ?_
    have h0 := AlgebraicGeometry.bijective_appTop_pullback_snd_of_bijective_appTop g hb A
    dsimp only [Scheme.Hom.appTop] at h0
    rw [Scheme.Hom.app_eq_appLE] at h0
    exact h0

  let kb : Type u := AlgebraicClosure K
  let y : Spec (CommRingCat.of kb) ⟶ Spec (CommRingCat.of K) := Spec.map (CommRingCat.ofHom (algebraMap K kb))
  haveI : ConnectedSpace ↥(pullback g y) :=
    hgc.geometrically_connectedSpace y _ _ (IsPullback.of_hasPullback g y)
  haveI : Nonempty ↥(pullback g y) := by
    obtain ⟨x⟩ := (inferInstance : Nonempty ↥X)
    obtain ⟨z, -, -⟩ := Scheme.Pullback.exists_preimage_pullback (f := g) (g := y) x (IsLocalRing.closedPoint kb)
      (Subsingleton.elim _ _)
    exact ⟨z⟩
  haveI : IsIntegral (pullback g y) :=
    AlgebraicGeometry.isIntegral_of_smooth_of_preconnectedSpace (pullback.snd g y)
  exact AlgebraicGeometry.geometricallyIrreducible_of_irreducibleSpace_pullback_of_isAlgClosed g kb

theorem main [IsProper g] [Smooth g] [Nonempty ↥X] :
    GeometricallyIrreducible g ↔ Function.Bijective ((Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ g.appTop).hom :=
  ⟨fun _ => bijective_of_geometricallyIrreducible g, geometricallyIrreducible_of_bijective g⟩

end H2a2N1

theorem solution
    {K : Type u} [Field K] {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of K)) [IsProper g] [Smooth g] [Nonempty ↥X] :
    GeometricallyIrreducible g ↔ Function.Bijective ((Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ g.appTop).hom :=
  H2a2N1.main g

end S_AlgebraicGeometry_geometricallyIrreducible_iff_bijective_appTop_of_isProper_of_smooth
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_geometricallyIrreducible_iff_bijective_appTop_of_isProper_of_smooth.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] TwoChartCech.Sections.M0_moduleA TwoChartCech.Sections.M1_module TwoChartCech.Cover.A01_algebra TwoChartCech.Cover.A0_algebra TwoChartCech.Cover.A1_commRing TwoChartCech.Cover.A1_algebra TwoChartCech.Sections.M01_module TwoChartCech.Sections.M0_addCommGroup TwoChartCech.Sections.M0_tower TwoChartCech.Sections.M01_addCommGroup TwoChartCech.Cover.A0_commRing TwoChartCech.Sections.M1_tower TwoChartCech.Sections.M01_moduleA TwoChartCech.Sections.M0_module TwoChartCech.Sections.M1_moduleA TwoChartCech.Sections.M1_addCommGroup TwoChartCech.Cover.A01_commRing TwoChartCech.Sections.M01_tower CoherentBaseChange.TwoTermComplex.C0_module CoherentBaseChange.TwoTermComplex.C0_addCommGroup CoherentBaseChange.TwoTermComplex.C1_module CoherentBaseChange.TwoTermComplex.C1_addCommGroup CoherentBaseChange.TwoTermComplex.C0_free CoherentBaseChange.TwoTermComplex.C1_finite CoherentBaseChange.TwoTermComplex.C0_finite CoherentBaseChange.TwoTermComplex.C1_free
attribute [-simp] AlgebraicGeometry.Scheme.TwoAffineOpenCover.mk.injEq AlgebraicGeometry.Scheme.TwoAffineOpenCover.mk.sizeOf_spec AlgebraicGeometry.Scheme.TwoAffineOpenCover.pullback_U1 AlgebraicGeometry.Scheme.TwoAffineOpenCover.pullback_U0 TwoChartCech.Sections.mk.injEq TwoChartCech.Cover.mk.injEq TwoChartCech.GrothendieckComplex.mk.injEq TwoChartCech.Sections.mk.sizeOf_spec TwoChartCech.Cover.mk.sizeOf_spec TwoChartCech.Cover.lineBundle_r0_apply TwoChartCech.GrothendieckComplex.mk.sizeOf_spec TwoChartCech.Cover.lineBundle_r1_apply CoherentBaseChange.TwoTermComplex.mk.sizeOf_spec CoherentBaseChange.TwoTermComplex.mk.injEq RegularLocalRingQuotientAscent.dualNumberFst_apply

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits open AlgebraicGeometry hiding isIntegral_of_smooth_of_preconnectedSpace bijective_appTop_pullback_snd_of_bijective_appTop bijective_appTop_of_universallyClosed_of_geometricallyReduced_of_geometricallyConnected geometricallyIrreducible_of_irreducibleSpace_pullback_of_isAlgClosed

universe u

theorem AlgebraicGeometry.geometricallyIrreducible_iff_bijective_appTop_of_isProper_of_smooth
    {K : Type u} [Field K] {X : Scheme.{u}} (g : X ⟶ Spec (CommRingCat.of K)) [IsProper g] [Smooth g] [Nonempty ↥X] :
    GeometricallyIrreducible g ↔ Function.Bijective ((Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫ g.appTop).hom := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_geometricallyIrreducible_iff_bijective_appTop_of_isProper_of_smooth.solution

end
