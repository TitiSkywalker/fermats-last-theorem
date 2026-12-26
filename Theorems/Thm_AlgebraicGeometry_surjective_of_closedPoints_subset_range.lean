module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_surjective_of_closedPoints_subset_range
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Topology

universe u

theorem AlgebraicGeometry.surjective_of_closedPoints_subset_range {X Y : Scheme.{u}} (f : X ⟶ Y)
    [LocallyOfFinitePresentation f] [QuasiCompact f] [JacobsonSpace Y]
    (h : closedPoints Y ⊆ Set.range f.base) : Surjective f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_surjective_of_closedPoints_subset_range.solution
