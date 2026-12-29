module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_PhiGen
public import P2M.Util
public import P2M.Sol.S_ModularCurve_PhiGen_tPoleOrderLE_coeffEmb_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve ModularCurve.PhiGen
theorem ModularCurve.PhiGen.tPoleOrderLE_coeffEmb_iff {K : Type*} [Field K] [Algebra ℚ K] (f : LaurentSeries ℚ) (n : ℕ) : TPoleOrderLE (coeffEmb K f) n ↔ TPoleOrderLE f n := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_PhiGen_tPoleOrderLE_coeffEmb_iff.solution
