module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_GeometricallyIrreducible_geometricallyConnected

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem solution {X Y : Scheme.{u}} (f : X ⟶ Y)
    [GeometricallyIrreducible f] : GeometricallyConnected f := by
  refine ⟨?_⟩
  have h := GeometricallyIrreducible.geometrically_irreducibleSpace (f := f)
  rw [geometrically_eq_universally] at h ⊢
  refine MorphismProperty.universally_mono ?_ _ h
  intro X' Y' g hg hI hS
  haveI : IrreducibleSpace X' := hg hI hS
  infer_instance

end S_AlgebraicGeometry_GeometricallyIrreducible_geometricallyConnected
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_GeometricallyIrreducible_geometricallyConnected.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

open CategoryTheory AlgebraicGeometry
theorem AlgebraicGeometry.GeometricallyIrreducible.geometricallyConnected {X Y : Scheme.{u}} (f : X ⟶ Y)
    [GeometricallyIrreducible f] : GeometricallyConnected f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_GeometricallyIrreducible_geometricallyConnected.solution

end
