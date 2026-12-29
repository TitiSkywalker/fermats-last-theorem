module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_GeometricallyIrreducible_geometricallyConnected
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

open CategoryTheory AlgebraicGeometry
theorem AlgebraicGeometry.GeometricallyIrreducible.geometricallyConnected {X Y : Scheme.{u}} (f : X ⟶ Y)
    [GeometricallyIrreducible f] : GeometricallyConnected f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_GeometricallyIrreducible_geometricallyConnected.solution
