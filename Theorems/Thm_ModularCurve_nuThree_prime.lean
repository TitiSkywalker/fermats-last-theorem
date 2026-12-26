module
public import Definitions.Def_ModularCurve_GenusNumerics
public import P2M.Util
public import P2M.Sol.S_ModularCurve_nuThree_prime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.nuThree_prime {p : ℕ} (hp : p.Prime) (hp3 : p ≠ 3) : nuThree p = if p % 3 = 1 then 2 else 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_nuThree_prime.solution
