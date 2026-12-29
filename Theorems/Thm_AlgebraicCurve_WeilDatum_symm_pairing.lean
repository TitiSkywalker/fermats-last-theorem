module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_WeilDatum
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_WeilDatum_symm_pairing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve
theorem AlgebraicCurve.WeilDatum.symm_pairing {K F : Type*} [Field K] [Field F] [Algebra K F] {n : ℕ} (d : WeilDatum K F n) : d.symm.pairing = d.pairing⁻¹ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_WeilDatum_symm_pairing.solution
