module
public import Mathlib
public import Definitions.Def_PeriodPair_Uniformization
public import P2M.Util
public import P2M.Sol.S_PeriodPair_g2_ofTau_and_g3_ofTau
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem PeriodPair.g2_ofTau_and_g3_ofTau (τ : UpperHalfPlane) :
    (PeriodPair.ofTau τ).g₂ = 120 * riemannZeta 4 * ModularForm.E₄ τ ∧
      (PeriodPair.ofTau τ).g₃ = 280 * riemannZeta 6 * ModularForm.E₆ τ := by p2m_exact_reverting @_root_.P2MW.S_PeriodPair_g2_ofTau_and_g3_ofTau.solution
