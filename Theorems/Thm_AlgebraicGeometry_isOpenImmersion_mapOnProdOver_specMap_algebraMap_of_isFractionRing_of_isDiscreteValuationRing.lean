module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDiv
public import Definitions.Def_AlgebraicCurve_RelCartier
public import Definitions.Def_AlgebraicGeometry_IdealSheafHom
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_isOpenImmersion_mapOnProdOver_specMap_algebraMap_of_isFractionRing_of_isDiscreteValuationRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.isOpenImmersion_mapOnProdOver_specMap_algebraMap_of_isFractionRing_of_isDiscreteValuationRing
    {𝒞 S : Scheme.{u}} (f : 𝒞 ⟶ S)
    {O : Type u} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O] {g : Spec (CommRingCat.of O) ⟶ S}
    (T' : Type u) [Field T'] [Algebra O T'] [IsFractionRing O T']
    {gT : Spec (CommRingCat.of T') ⟶ S} (hψ : Spec.map (CommRingCat.ofHom (algebraMap O T')) ≫ g = gT) :
    IsOpenImmersion (mapOnProdOver f (Spec.map (CommRingCat.ofHom (algebraMap O T'))) hψ) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isOpenImmersion_mapOnProdOver_specMap_algebraMap_of_isFractionRing_of_isDiscreteValuationRing.solution
