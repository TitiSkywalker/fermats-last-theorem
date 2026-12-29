module
public import Definitions.Def_ModularCurve_EisensteinTwoCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_eisensteinTwoCoeff_mul_level
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve

theorem ModularCurve.eisensteinTwoCoeff_mul_level (p : ℕ) [Fact p.Prime] (n : ℕ) : eisensteinTwoCoeff p (n * p) = eisensteinTwoCoeff p n := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_eisensteinTwoCoeff_mul_level.solution
