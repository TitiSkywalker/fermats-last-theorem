module
public import Mathlib.NumberTheory.ModularForms.DedekindEta
public import P2M.Util
public import P2M.Sol.S_ModularForm_eta_add_intCast
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularForm.eta_add_intCast (z : ℂ) (m : ℤ) : ModularForm.eta (z + m) = Complex.exp (Real.pi * Complex.I * m / 12) * ModularForm.eta z := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_eta_add_intCast.solution
