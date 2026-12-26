module
public import Definitions.Def_ModularCurve_ModularUnit
public import P2M.Util
public import P2M.Sol.S_ModularCurve_eisensteinNumerator_eq_gcd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve

theorem ModularCurve.eisensteinNumerator_eq_gcd (p : ℕ) (hp : p.Prime) (hp2 : p ≠ 2) : eisensteinNumerator p = Nat.gcd ((p - 1) / 2) ((p ^ 2 - 1) / 24) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_eisensteinNumerator_eq_gcd.solution
