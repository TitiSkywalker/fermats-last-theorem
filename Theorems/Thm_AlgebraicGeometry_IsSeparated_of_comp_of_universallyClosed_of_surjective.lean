module
public import Mathlib.AlgebraicGeometry.Morphisms.Separated
public import Mathlib.AlgebraicGeometry.Morphisms.UniversallyClosed
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_IsSeparated_of_comp_of_universallyClosed_of_surjective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.IsSeparated.of_comp_of_universallyClosed_of_surjective
    {X Y Z : Scheme.{u}} (f : X ⟶ Y) (g : Y ⟶ Z) [IsSeparated (f ≫ g)] [UniversallyClosed f]
    [Surjective f] : IsSeparated g := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_IsSeparated_of_comp_of_universallyClosed_of_surjective.solution
