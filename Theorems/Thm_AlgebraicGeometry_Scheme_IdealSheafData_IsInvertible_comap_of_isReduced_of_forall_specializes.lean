module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_RelCartier
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_IdealSheafData_IsInvertible_comap_of_isReduced_of_forall_specializes
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.IdealSheafData.IsInvertible.comap_of_isReduced_of_forall_specializes
    {X Y : Scheme.{u}} [IsReduced X] {I : Y.IdealSheafData} (hI : I.IsInvertible) (g : X ⟶ Y)
    (h : ∀ ξ : X, (∀ y : X, y ⤳ ξ → y = ξ) → ξ ∉ ((I.comap g).support : Set X)) :
    (I.comap g).IsInvertible := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_IsInvertible_comap_of_isReduced_of_forall_specializes.solution
