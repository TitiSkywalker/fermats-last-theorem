module
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivSum
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivFunctor
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_RelEffCartierDiv_isUniversal_empty
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.RelEffCartierDiv.isUniversal_empty {𝒞 S : Scheme.{u}} (f : 𝒞 ⟶ S) :
    (RelEffCartierDiv.empty f (𝟙 S)).IsUniversal := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_RelEffCartierDiv_isUniversal_empty.solution
