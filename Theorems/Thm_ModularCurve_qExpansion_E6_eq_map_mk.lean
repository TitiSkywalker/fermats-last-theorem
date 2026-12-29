module
public import Definitions.Def_ModularCurve_X0
public import Mathlib.NumberTheory.ModularForms.EisensteinSeries.QExpansion
public import P2M.Util
public import P2M.Sol.S_ModularCurve_qExpansion_E6_eq_map_mk
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open UpperHalfPlane ModularForm Finset
theorem ModularCurve.qExpansion_E6_eq_map_mk :
    UpperHalfPlane.qExpansion 1 ⇑ModularForm.E₆ =
      PowerSeries.map (Int.castRingHom ℂ)
        (PowerSeries.mk fun n => if n = 0 then 1 else -504 * ∑ d ∈ n.divisors, (d : ℤ) ^ 5) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_qExpansion_E6_eq_map_mk.solution
