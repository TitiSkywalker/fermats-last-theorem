module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_rsBeta_sub_mul_rsGamma

open RubinSilverberg

theorem solution {K : Type*} [Field K] (u : K) (hu : u ≠ 0) (hf : u ^ 10 + 11 * u ^ 5 - 1 ≠ 0) : rsBeta u - u * rsGamma u = -(kleinT u * kleinH u) / (144 * u ^ 4 * (u ^ 10 + 11 * u ^ 5 - 1) ^ 4) := by
  have _h := hf
  unfold rsBeta rsGamma kleinH
  field_simp
  ring
