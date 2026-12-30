module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDiv
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivOfPoint
public import Definitions.Def_AlgebraicGeometry_IdealSheafModule
public import P2M.Util
public import Definitions.Def_AlgebraicCurve_RelCartier
public import Definitions.Def_AlgebraicGeometry_IdealSheafHom
public import P2M.Sol.S_AlgebraicGeometry_Scheme_IdealSheafData_flat_subschemeIota_mul_comp_of_isInvertible
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.IdealSheafData.flat_subschemeIota_mul_comp_of_isInvertible
    {X T : Scheme.{u}} (q : X ⟶ T) (I J : X.IdealSheafData) (hI : I.IsInvertible)
    [Flat (I.subschemeι ≫ q)] [Flat (J.subschemeι ≫ q)] :
    Flat ((I * J).subschemeι ≫ q) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_flat_subschemeIota_mul_comp_of_isInvertible.solution
