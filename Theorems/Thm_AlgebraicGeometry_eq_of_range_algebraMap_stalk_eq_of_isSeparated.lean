module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_eq_of_range_algebraMap_stalk_eq_of_isSeparated
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.eq_of_range_algebraMap_stalk_eq_of_isSeparated
    {X : Scheme.{u}} [IsIntegral X] [X.IsSeparated] (x y : X)
    (h : (algebraMap (X.presheaf.stalk x) X.functionField).range =
      (algebraMap (X.presheaf.stalk y) X.functionField).range) :
    x = y := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_eq_of_range_algebraMap_stalk_eq_of_isSeparated.solution
