module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import P2M.Util
public import P2M.Sol.S_RubinSilverberg_kleinVHom_atomsU
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open RubinSilverberg
theorem RubinSilverberg.kleinVHom_atomsU {K : Type*} [Field K] [CharZero K] (α β s n d : K) (h1 : α * β = -s) (h2 : 2 * α ^ 2 = -5 - s) (h3 : 2 * β ^ 2 = s - 5) (h4 : s ^ 2 = 5) : kleinVHom (-α * n + β * d) (β * n + α * d) = s ^ 12 * kleinVHom n d := by p2m_exact_reverting @_root_.P2MW.S_RubinSilverberg_kleinVHom_atomsU.solution
