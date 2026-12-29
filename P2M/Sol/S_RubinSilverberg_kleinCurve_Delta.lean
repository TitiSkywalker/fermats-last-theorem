module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_kleinCurve_Delta

open RubinSilverberg

theorem solution {K : Type*} [Field K] [CharZero K] (u : K) : (kleinCurve u).Δ = -kleinV u ^ 5 := by
  simp only [kleinCurve, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, kleinH, kleinT, kleinV]
  field_simp
  ring
