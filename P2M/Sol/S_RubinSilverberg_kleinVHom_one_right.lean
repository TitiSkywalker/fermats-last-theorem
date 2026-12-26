module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_kleinVHom_one_right

open RubinSilverberg

theorem solution {R : Type*} [CommRing R] (n : R) : kleinVHom n 1 = kleinV n := by
  unfold kleinVHom kleinV; ring
