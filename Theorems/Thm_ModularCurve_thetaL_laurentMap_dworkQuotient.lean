module
public import Mathlib
public import Definitions.Def_ModularCurve_KroneckerTransport
public import Definitions.Def_ModularCurve_QExpansionDiff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_thetaL_laurentMap_dworkQuotient
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option synthInstance.maxHeartbeats 400000
set_option autoImplicit false
open ModularCurve
theorem ModularCurve.thetaL_laurentMap_dworkQuotient
    (q : ℕ) [Fact q.Prime]
    (S : LaurentSeries ℤ) (hS : qExpand ℤ q jqInt - jqInt ^ q = (q : LaurentSeries ℤ) * S)
    (k : Type*) [Field k] [CharP k q] :
    thetaL k (laurentMap (Int.castRingHom k) S) =
      thetaL k (laurentMap (Int.castRingHom k) jqInt) ^ q
        - laurentMap (Int.castRingHom k) jqInt ^ (q - 1) * thetaL k (laurentMap (Int.castRingHom k) jqInt) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_thetaL_laurentMap_dworkQuotient.solution
