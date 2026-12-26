module
public import Definitions.Def_ModularCurve_TateSlots
public import P2M.Util
public import P2M.Sol.S_ModularCurve_nonToricPoint_inv_tsub
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve

theorem ModularCurve.nonToricPoint_inv_tsub {K : Type*} [CommRing K] (p : ℕ) (c : Kˣ) (j : ℕ)
    (hj : 0 < j) (hjp : j < p) :
    nonToricPoint K p c⁻¹ (p - j) =
      ((nonToricPoint K p c j).1, -(nonToricPoint K p c j).2 - (nonToricPoint K p c j).1) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_nonToricPoint_inv_tsub.solution
