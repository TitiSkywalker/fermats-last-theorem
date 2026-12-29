module
public import Mathlib
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_isOpenImmersion_specMap_subtype_of_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicGeometry

theorem AlgebraicGeometry.isOpenImmersion_specMap_subtype_of_liesOverPrime
    (O : ValuationSubring (AlgebraicClosure ℚ)) (p : ℕ) (hp : p.Prime) (hO : O.LiesOverPrime p) :
    IsOpenImmersion (Spec.map (CommRingCat.ofHom O.subtype)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isOpenImmersion_specMap_subtype_of_liesOverPrime.solution
