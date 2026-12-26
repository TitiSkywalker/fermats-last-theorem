module
public import Mathlib
public import Definitions.Def_EllipticCurve_FifteenA1
public import P2M.Util
public import P2M.Sol.S_ModularCurve_FifteenA1_secondDescentInput
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve.FifteenA1
theorem ModularCurve.FifteenA1.secondDescentInput (P : shortW.Point) (h1 : IsSqClass 1 (deltaPair P).1) (h2 : IsSqClass 1 (deltaPair P).2) : ∃ Q : shortW.Point, P = 2 • Q := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_FifteenA1_secondDescentInput.solution
