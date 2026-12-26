module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_VeluOrderTwo
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_veluQuotient2_cFour
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace WeierstrassCurve
variable {R : Type*} [CommRing R] (W : WeierstrassCurve R) (x₀ y₀ : R)
theorem veluQuotient2_cFour :
    (W.veluQuotient2 x₀ y₀).c₄ = W.c₄ + 240 * W.veluGx x₀ y₀ := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_veluQuotient2_cFour.solution
end WeierstrassCurve
