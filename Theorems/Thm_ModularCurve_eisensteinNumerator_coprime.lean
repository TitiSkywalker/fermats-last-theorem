module
public import Definitions.Def_ModularCurve_ModularUnit
public import P2M.Util
public import P2M.Sol.S_ModularCurve_eisensteinNumerator_coprime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
namespace ModularCurve
theorem eisensteinNumerator_coprime (p : ℕ) (hp : p ≠ 0) : (eisensteinNumerator p).Coprime p := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_eisensteinNumerator_coprime.solution
end ModularCurve
