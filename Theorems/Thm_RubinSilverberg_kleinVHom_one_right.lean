module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import P2M.Util
public import P2M.Sol.S_RubinSilverberg_kleinVHom_one_right
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open RubinSilverberg
theorem RubinSilverberg.kleinVHom_one_right {R : Type*} [CommRing R] (n : R) : kleinVHom n 1 = kleinV n := by p2m_exact_reverting @_root_.P2MW.S_RubinSilverberg_kleinVHom_one_right.solution
