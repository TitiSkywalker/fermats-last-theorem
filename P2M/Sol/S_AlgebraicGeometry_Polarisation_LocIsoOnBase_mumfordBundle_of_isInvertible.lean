module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_PolarisationRosati
public import Theorems.Thm_AlgebraicGeometry_Polarisation_LocIsoOnBase_pullback_of_comp_eq
public import Theorems.Thm_AlgebraicGeometry_Polarisation_LocIsoOnBase_equivalence
public import Theorems.Thm_AlgebraicGeometry_Polarisation_LocIsoOnBase_tensor
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_pullback_dual_monoidalV2
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_geomFibreH0Finrank_eq_of_isPullback
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Polarisation_LocIsoOnBase_mumfordBundle_of_isInvertible
attribute [-instance] PresheafOfModules.PullbackMonoidal.pullback_monoidal PresheafOfModules.PullbackMonoidal.isIso_δ PresheafOfModules.pushforward_laxMonoidal PresheafOfModules.PullbackMonoidal.isIso_η PresheafOfModules.free_monoidal PresheafOfModules.restrictScalars_laxMonoidal PresheafOfModules.PullbackMonoidal.isIso_δ_gS PresheafOfModules.pullback_oplaxMonoidal PresheafOfModules.PullbackMonoidal.instPreservesColimitsOfSizeCompOppositeCommRingCatRingCatForget₂RingHomCarrierCarrierPb PresheafOfModules.pullback_monoidal' AlgebraicGeometry.Scheme.Modules.preservesBinaryProducts_opensMap AlgebraicGeometry.Scheme.Modules.pullback_monoidal AlgebraicGeometry.Scheme.Modules.sheafify_isLocalization' AlgebraicGeometry.Scheme.Modules.preservesTerminal_opensMap AlgebraicGeometry.Scheme.Modules.pullback₀_monoidal AlgebraicGeometry.Scheme.Modules.preservesFiniteProducts_opensMap AlgebraicGeometry.Scheme.Modules.instLiftingPresheafOfModulesSheafifyPresheafWOpensCarrierCarrierCommRingCatGrothendieckTopologyObjFunctorOppositeIsSheafSheafCompPullback₀Pullback
attribute [-simp] PresheafOfModules.freeεIso_hom_app PresheafOfModules.freeμIso_hom_app

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.Polarisation"

universe u v

namespace R2LocIso

variable {S : Type u} [CommRing S]

noncomputable def dualIso {X : Scheme.{u}} {M M' : X.Modules} (e : M ≅ M') :
    Scheme.Modules.dual M ≅ Scheme.Modules.dual M' :=
  ((MonoidalClosed.internalHom (C := X.Modules)).mapIso e.op.symm).app (𝟙_ X.Modules)

theorem locIsoOnBase_dual {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of S)) {𝓛 𝓛' : A.Modules}
    (h𝓛 : Scheme.Modules.IsInvertible 𝓛) (h𝓛' : Scheme.Modules.IsInvertible 𝓛') (h : LocIsoOnBase f 𝓛 𝓛') :
    LocIsoOnBase f (Scheme.Modules.dual 𝓛) (Scheme.Modules.dual 𝓛') := by
  intro s
  obtain ⟨U, hsU, ⟨e⟩⟩ := h s
  obtain ⟨d⟩ := AlgebraicGeometry.Scheme.Modules.IsInvertible.pullback_dual_monoidalV2 (f ⁻¹ᵁ U).ι h𝓛
  obtain ⟨d'⟩ := AlgebraicGeometry.Scheme.Modules.IsInvertible.pullback_dual_monoidalV2 (f ⁻¹ᵁ U).ι h𝓛'
  exact ⟨U, hsU, ⟨d ≪≫ dualIso e ≪≫ d'.symm⟩⟩

theorem locIsoOnBase_mumfordBundle {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of S)) (L : RelativeGroupLaw S f)
    {𝓛 𝓛' : A.Modules} (h𝓛 : Scheme.Modules.IsInvertible 𝓛) (h𝓛' : Scheme.Modules.IsInvertible 𝓛')
    (h : LocIsoOnBase f 𝓛 𝓛') :
    LocIsoOnBase (pullback.fst f f ≫ f) (mumfordBundle f L 𝓛) (mumfordBundle f L 𝓛') := by
  have hd := locIsoOnBase_dual f h𝓛 h𝓛' h
  have h1 : LocIsoOnBase (pullback.fst f f ≫ f) ((Scheme.Modules.pullback (addMor f L)).obj 𝓛)
      ((Scheme.Modules.pullback (addMor f L)).obj 𝓛') :=
    LocIsoOnBase.pullback_of_comp_eq (pullback.fst f f ≫ f) (addMor f L) (𝟙 _)
      (by rw [Category.comp_id]; exact addMor_over f L) h
  have h2 : LocIsoOnBase (pullback.fst f f ≫ f) ((Scheme.Modules.pullback (pullback.fst f f)).obj (Scheme.Modules.dual 𝓛))
      ((Scheme.Modules.pullback (pullback.fst f f)).obj (Scheme.Modules.dual 𝓛')) :=
    LocIsoOnBase.pullback_of_comp_eq (pullback.fst f f ≫ f) (pullback.fst f f) (𝟙 _)
      (by rw [Category.comp_id]) hd
  have h3 : LocIsoOnBase (pullback.fst f f ≫ f) ((Scheme.Modules.pullback (pullback.snd f f)).obj (Scheme.Modules.dual 𝓛))
      ((Scheme.Modules.pullback (pullback.snd f f)).obj (Scheme.Modules.dual 𝓛')) :=
    LocIsoOnBase.pullback_of_comp_eq (pullback.fst f f ≫ f) (pullback.snd f f) (𝟙 _)
      (by rw [Category.comp_id]; exact pullback.condition.symm) hd
  exact LocIsoOnBase.tensor h1 (LocIsoOnBase.tensor h2 h3)

end R2LocIso

open R2LocIso in
theorem solution
    {S : Type u} [CommRing S] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of S)) (L : RelativeGroupLaw S f)
    {𝓛 𝓛' : A.Modules} (h𝓛 : Scheme.Modules.IsInvertible 𝓛) (h𝓛' : Scheme.Modules.IsInvertible 𝓛')
    (h : LocIsoOnBase f 𝓛 𝓛') :
    LocIsoOnBase (pullback.fst f f ≫ f) (mumfordBundle f L 𝓛) (mumfordBundle f L 𝓛') :=
  locIsoOnBase_mumfordBundle f L h𝓛 h𝓛' h
