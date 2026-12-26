module
public import Mathlib
public import Definitions.Def_ModularCurve_FibrePoly
public import P2M.Util
public import P2M.Sol.S_ModularCurve_natDegree_fibrePoly
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Polynomial
namespace ModularCurve
theorem natDegree_fibrePoly {K : Type*} [Field K] {Φ : Polynomial (Polynomial ℤ)}
    (hΦ : Φ.Monic) (a : K) : (fibrePoly Φ a).natDegree = Φ.natDegree := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_natDegree_fibrePoly.solution
end ModularCurve
