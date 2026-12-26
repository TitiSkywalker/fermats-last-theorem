module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_ProjSpace
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_ProjSpace_flat_pi
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

attribute [local instance] MvPolynomial.gradedAlgebra

open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.ProjSpace.flat_pi (R : Type u) [CommRing R] (n : ℕ) : Flat (ProjSpace.π R n) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_ProjSpace_flat_pi.solution
