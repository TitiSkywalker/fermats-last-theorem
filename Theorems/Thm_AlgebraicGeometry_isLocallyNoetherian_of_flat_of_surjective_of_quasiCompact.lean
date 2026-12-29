module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_isLocallyNoetherian_of_flat_of_surjective_of_quasiCompact
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.isLocallyNoetherian_of_flat_of_surjective_of_quasiCompact
    {X Y : Scheme.{u}} (f : X ⟶ Y) [Flat f] [Surjective f] [QuasiCompact f] [IsLocallyNoetherian X] :
    IsLocallyNoetherian Y := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isLocallyNoetherian_of_flat_of_surjective_of_quasiCompact.solution
