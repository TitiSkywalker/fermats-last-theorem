module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_ModulesLocallyFreeOfRank
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
public import Definitions.Def_AlgebraicGeometry_ModulesPushforwardRestrict
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsLocallyFreeOfRank_of_forall_exists_opens
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsLocallyFreeOfRank_of_iso
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsLocallyFreeOfRank_pullback
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_TwoAffineOpenCover_finiteType_algebraOfHom

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_TwoAffineOpenCover_finiteType_algebraOfHom.AlgebraicGeometry Opposite TopologicalSpace"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec.map_comp IsAffineOpen.fromSpec_top isPullback_morphismRestrict IsAffineOpen.SpecMap_appLE_fromSpec LocallyOfFiniteType Spec Spec.map Scheme Scheme.isoSpec_Spec_inv isAffineOpen_top IsAffineOpen Scheme.Modules Scheme.ΓSpecIso Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.algebraOfHom"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "mk Γ isoSpec_Spec_inv isoSpec Modules Opens ΓSpecIso TwoAffineOpenCover TwoAffineOpenCover.algebraOfHom"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "pushforwardCongr pushforward pushforwardComp pullback pushforwardId restrictFunctorIsoPullback pullbackCongr pullbackPushforwardAdjunction pullbackComp IsLocallyFreeOfRank pushforwardRestrictIso IsLocallyFreeOfRank.of_forall_exists_opens IsLocallyFreeOfRank.of_iso"
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"

section iso
variable {Y Y' : Scheme.{u}} (e : Y ≅ Y')

end iso

end AlgebraicGeometry.Scheme.Modules

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec.map_comp IsAffineOpen.fromSpec_top isPullback_morphismRestrict IsAffineOpen.SpecMap_appLE_fromSpec LocallyOfFiniteType Spec Spec.map Scheme Scheme.isoSpec_Spec_inv isAffineOpen_top IsAffineOpen Scheme.Modules Scheme.ΓSpecIso Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.algebraOfHom"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "mk Γ isoSpec_Spec_inv isoSpec Modules Opens ΓSpecIso TwoAffineOpenCover TwoAffineOpenCover.algebraOfHom"
namespace TwoAffineOpenCover
p2m_export "AlgebraicGeometry.Scheme.TwoAffineOpenCover" "specMap algebraOfHom pullback mk"
p2m_open "AlgebraicGeometry.Scheme.TwoAffineOpenCover AlgebraicGeometry.Scheme AlgebraicGeometry"

theorem finiteType_algebraOfHom_aux {R : Type u} [CommRing R] {T : Scheme.{u}} (t : T ⟶ Spec (.of R))
    [LocallyOfFiniteType t] (W : T.Opens) (hW : IsAffineOpen W) :
    letI := algebraOfHom t W
    Algebra.FiniteType R Γ(T, W) := by
  letI := algebraOfHom t W
  have h : (t.appLE ⊤ W le_top).hom.FiniteType :=
    t.finiteType_appLE (isAffineOpen_top _) hW le_top
  have h' : (Scheme.ΓSpecIso (.of R)).inv.hom.FiniteType :=
    RingHom.FiniteType.of_surjective _ (Scheme.ΓSpecIso (.of R)).symm.commRingCatIsoToRingEquiv.surjective
  rw [← RingHom.finiteType_algebraMap]
  exact h.comp h'

end AlgebraicGeometry.Scheme.TwoAffineOpenCover

open _root_.AlgebraicGeometry.Scheme.TwoAffineOpenCover _root_.P2MW.S_AlgebraicGeometry_Scheme_TwoAffineOpenCover_finiteType_algebraOfHom.AlgebraicGeometry.Scheme.TwoAffineOpenCover in
theorem solution
    {R : Type u} [CommRing R] {T : Scheme.{u}} (t : T ⟶ Spec (.of R)) [LocallyOfFiniteType t]
    (W : T.Opens) (hW : IsAffineOpen W) :
    letI := Scheme.TwoAffineOpenCover.algebraOfHom t W
    Algebra.FiniteType R Γ(T, W) :=
  finiteType_algebraOfHom_aux t W hW

