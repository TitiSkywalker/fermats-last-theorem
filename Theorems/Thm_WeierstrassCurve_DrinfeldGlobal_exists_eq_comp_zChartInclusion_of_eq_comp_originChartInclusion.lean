module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
public import Definitions.Def_WeierstrassCurve_SectionAtOrigin
public import Definitions.Def_WeierstrassCurve_PointChart
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_DrinfeldGlobal_exists_eq_comp_zChartInclusion_of_eq_comp_originChartInclusion
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal HomogeneousLocalization

attribute [local instance] MvPolynomial.gradedAlgebra

theorem WeierstrassCurve.DrinfeldGlobal.exists_eq_comp_zChartInclusion_of_eq_comp_originChartInclusion
    {T : Type u} [CommRing T] (W : WeierstrassCurve T) {F : Type u} [Field F]
    (p : Spec (CommRingCat.of F) ⟶ projModelCR W.toProjective) (χ : OriginChartRing W →+* F)
    (hp : p = Spec.map (CommRingCat.ofHom χ) ≫ originChartι W) (hv : χ (zOverY W) ≠ 0) :
    ∃ χ' : ZChartRing W.toProjective →+* F,
      p = Spec.map (CommRingCat.ofHom χ') ≫ zChartι W.toProjective ∧
      χ' (xOverZ W.toProjective) = χ (xOverY W) / χ (zOverY W) ∧
      χ' (yOverZ W.toProjective) = 1 / χ (zOverY W) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_DrinfeldGlobal_exists_eq_comp_zChartInclusion_of_eq_comp_originChartInclusion.solution
