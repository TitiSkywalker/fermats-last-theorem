module
public import Definitions.Def_AlgebraicGeometry_FGSubalgebra
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_FGSubalgebra_nonempty_isColimit_cocone
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.FGSubalgebra.nonempty_isColimit_cocone
    (R : Type u) [CommRing R] (A : Type u) [CommRing A] [Algebra R A] :
    Nonempty (IsColimit (FGSubalgebra.cocone R A)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_FGSubalgebra_nonempty_isColimit_cocone.solution
