module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_RelCartier
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_IdealSheafData_isInvertible_and_isInvertible_of_mul_of_sup_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.IdealSheafData.isInvertible_and_isInvertible_of_mul_of_sup_eq_top
    {X : Scheme.{u}} {I J : X.IdealSheafData} (hIJ : (I * J).IsInvertible) (hcop : I ⊔ J = ⊤) :
    I.IsInvertible ∧ J.IsInvertible := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_isInvertible_and_isInvertible_of_mul_of_sup_eq_top.solution
