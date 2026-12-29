module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_kleinY_sq

open RubinSilverberg

theorem solution {K : Type*} [Field K] [CharZero K] (u : K) : kleinY u ^ 2 = kleinX u ^ 3 + (-kleinH u / 48) * kleinX u + kleinT u / 864 := by
  unfold kleinY kleinX kleinH kleinT; ring
