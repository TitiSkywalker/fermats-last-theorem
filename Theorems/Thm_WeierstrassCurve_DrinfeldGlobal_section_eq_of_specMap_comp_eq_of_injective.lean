module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
public import Definitions.Def_AlgebraicCurve_SymmetricPower
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_WeierstrassLevelComponents
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_DrinfeldGlobal_section_eq_of_specMap_comp_eq_of_injective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal

attribute [local instance] MvPolynomial.gradedAlgebra

theorem WeierstrassCurve.DrinfeldGlobal.section_eq_of_specMap_comp_eq_of_injective
    {T K : Type u} [CommRing T] [IsReduced T] [CommRing K] (f : T →+* K) (hf : Function.Injective f)
    (W : WeierstrassCurve T) (P P' : Section W)
    (h : Spec.map (CommRingCat.ofHom f) ≫ P.1 = Spec.map (CommRingCat.ofHom f) ≫ P'.1) :
    P = P' := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_DrinfeldGlobal_section_eq_of_specMap_comp_eq_of_injective.solution
