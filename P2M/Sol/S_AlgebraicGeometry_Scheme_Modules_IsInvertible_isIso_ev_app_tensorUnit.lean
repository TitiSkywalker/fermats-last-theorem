module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_SheafOfModules_Monoidal
public import Definitions.Def_AlgebraicGeometry_ModulesSectionZeroScheme
public import Definitions.Def_AlgebraicGeometry_ModulesPullbackMonoidal
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_dual
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_IsInvertible_isIso_ev_app_tensorUnit

section E6Coev
set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Modules_IsInvertible_isIso_ev_app_tensorUnit.AlgebraicGeometry"

noncomputable section

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Modules.pullback Scheme Scheme.Modules Scheme.Modules.IsInvertible Scheme.Modules.dual Scheme.Modules.pullbackSection Scheme.Modules.pullbackSection_def"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "Modules.pullback mk Modules evaluation Modules.IsInvertible Modules.dual Modules.pullbackSection Modules.pullbackSection_def"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "pullback IsInvertible dual pullbackSection pullbackSection_def IsInvertible.dual"
namespace CoevAux
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"

variable {Y : Scheme.{u}}

def tensorLeftEquivalence {Z Z' : Y.Modules} (i : Z' ⊗ Z ≅ 𝟙_ Y.Modules) (j : Z ⊗ Z' ≅ 𝟙_ Y.Modules) :
    Y.Modules ≌ Y.Modules :=
  CategoryTheory.Equivalence.mk (tensorLeft Z) (tensorLeft Z')
    ((leftUnitorNatIso Y.Modules).symm ≪≫ (tensoringLeft Y.Modules).mapIso i.symm ≪≫ tensorLeftTensor Z' Z)
    ((tensorLeftTensor Z Z').symm ≪≫ (tensoringLeft Y.Modules).mapIso j ≪≫ leftUnitorNatIso Y.Modules)

theorem isEquivalence_tensorLeft {Z : Y.Modules} (hZ : Scheme.Modules.IsInvertible Z) :
    (tensorLeft Z).IsEquivalence :=
  (tensorLeftEquivalence (β_ _ _ ≪≫ hZ.dual.2.some) hZ.dual.2.some).isEquivalence_functor

theorem isIso_ev_app (X : Y.Modules) (hX : Scheme.Modules.IsInvertible X) (N : Y.Modules) :
    IsIso ((ihom.ev X).app N) := by
  haveI := isEquivalence_tensorLeft hX
  let e : ihom X ≅ (tensorLeft X).inv :=
    (ihom.adjunction X).rightAdjointUniq (tensorLeft X).asEquivalence.toAdjunction
  haveI : (ihom X).Full := Functor.Full.of_iso e.symm
  haveI : (ihom X).Faithful := Functor.Faithful.of_iso e.symm
  haveI : IsIso (ihom.adjunction X).counit := Adjunction.counit_isIso_of_R_fully_faithful _
  exact NatIso.isIso_app_of_isIso (ihom.adjunction X).counit N

end AlgebraicGeometry.Scheme.Modules.CoevAux

open CategoryTheory CategoryTheory.Limits _root_.CategoryTheory.MonoidalCategory _root_.AlgebraicGeometry _root_.P2MW.S_AlgebraicGeometry_Scheme_Modules_IsInvertible_isIso_ev_app_tensorUnit.AlgebraicGeometry in
theorem solution
    {Y : Scheme.{u}} {X : Y.Modules} (hX : Scheme.Modules.IsInvertible X) :
    IsIso ((ihom.ev X).app (𝟙_ Y.Modules)) :=
  AlgebraicGeometry.Scheme.Modules.CoevAux.isIso_ev_app X hX _

end
end E6Coev
