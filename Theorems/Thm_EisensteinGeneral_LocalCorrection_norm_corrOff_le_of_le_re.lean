module
public import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
public import Definitions.Def_EisensteinGeneral_LocalCorrection
public import P2M.Util
public import P2M.Sol.S_EisensteinGeneral_LocalCorrection_norm_corrOff_le_of_le_re
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open EisensteinGeneral.LocalCorrection

theorem EisensteinGeneral.LocalCorrection.norm_corrOff_le_of_le_re
    {χϖ : ℂ} (hχ : ‖χϖ‖ = 1) {N : ℕ} (hN : 2 ≤ N) (e : ℤ) {σ₁ : ℝ} (k' : ℕ)
    (hk' : 2 * max 0 (-σ₁) ≤ k') {s : ℂ} (hs : σ₁ ≤ s.re) :
    ‖corrOff χϖ N e s‖ ≤ ((N : ℝ) ^ (-e).toNat) ^ (k' + 1) := by p2m_exact_reverting @_root_.P2MW.S_EisensteinGeneral_LocalCorrection_norm_corrOff_le_of_le_re.solution
