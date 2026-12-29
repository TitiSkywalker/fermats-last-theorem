module
public import Mathlib
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_AlgebraicGeometry_RelativeGroupLawEndDegree
public import Definitions.Def_SheafOfModules_MonoidalV2
public import Definitions.Def_AlgebraicGeometry_ModulesTensorPowV2
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_OModulePresheafEulerChar
public import Definitions.Def_AlgebraicGeometry_OModulePresheafOfModules
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawTranslate
public import P2M.Sol.S_AlgebraicGeometry_OModulePresheaf_eulerChar_ofModules_eq_of_iso
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian

theorem AlgebraicGeometry.OModulePresheaf.eulerChar_ofModules_eq_of_iso
    {R : Type} [CommRing R] {V : Scheme.{0}} (π : V ⟶ Spec (CommRingCat.of R))
    (M M' : V.Modules) (e : M ≅ M') (𝒦 : V.OrderedAffineCover) :
    (OModulePresheaf.ofModules π M).eulerChar 𝒦 = (OModulePresheaf.ofModules π M').eulerChar 𝒦 := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_OModulePresheaf_eulerChar_ofModules_eq_of_iso.solution
