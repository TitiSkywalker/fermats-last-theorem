module
public import Mathlib
public import Definitions.Def_EllipticCurve_FifteenA1
public import P2M.Util
public import P2M.Sol.S_ModularCurve_FifteenA1_selmerBound
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve.FifteenA1
theorem ModularCurve.FifteenA1.selmerBound (P : shortW.Point) : ∃ v ∈ V₀, IsSqClass v.1 (deltaPair P).1 ∧ IsSqClass v.2 (deltaPair P).2 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_FifteenA1_selmerBound.solution
