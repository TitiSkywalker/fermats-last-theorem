module
public import Definitions.Def_AlgebraicGeometry_PolarisationRosati
public import Definitions.Def_CerednikDrinfeld_QMModuli
public import P2M.Sol.S_AlgebraicGeometry_Polarisation_schemeNsmul_comp_negMor
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] NeronModelInfra.NeronModelPropertyBundle.endExtensionEquiv_symm_restrict NeronModelInfra.schemeHomOverComp_id_left NeronModelInfra.schemeHomOverComp_id_right NeronModelInfra.schemeHomOverId_coe NeronModelInfra.NeronModelPropertyBundle.endExtensionEquiv_apply NeronModelInfra.NeronModelPropertyBundle.restrict_endExtensionEquiv_symm NeronModelInfra.schemeHomOverComp_coe

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

theorem AlgebraicGeometry.Polarisation.schemeNsmul_comp_negMor
    {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
    (L : RelativeGroupLaw R f) (hc : L.IsCommutative) (m : ℕ) :
    L.schemeNsmul m ≫ Polarisation.negMor f L = Polarisation.negMor f L ≫ L.schemeNsmul m := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Polarisation_schemeNsmul_comp_negMor.solution
