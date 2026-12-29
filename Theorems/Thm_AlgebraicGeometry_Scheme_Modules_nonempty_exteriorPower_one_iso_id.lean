module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_ModulesDet
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_Modules_nonempty_exteriorPower_one_iso_id
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.Modules.nonempty_exteriorPower_one_iso_id (X : Scheme.{u}) :
    Nonempty (Scheme.Modules.exteriorPower X 1 ≅ 𝟭 X.Modules) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Modules_nonempty_exteriorPower_one_iso_id.solution
