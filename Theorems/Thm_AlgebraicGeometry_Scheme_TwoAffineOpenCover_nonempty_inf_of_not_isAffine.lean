module
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_TwoAffineOpenCover_nonempty_inf_of_not_isAffine
public import Mathlib
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.TwoAffineOpenCover.nonempty_inf_of_not_isAffine
    {X : Scheme.{u}} [IrreducibleSpace X] (𝒱 : X.TwoAffineOpenCover) (hX : ¬ IsAffine X) :
    ((𝒱.U0 ⊓ 𝒱.U1 : X.Opens) : Set X).Nonempty := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_TwoAffineOpenCover_nonempty_inf_of_not_isAffine.solution
