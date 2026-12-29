module
public import Mathlib.NumberTheory.ModularForms.Discriminant
public import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction
public import P2M.Util
public import P2M.Sol.S_ModularForm_eta_modular_S_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularForm.eta_modular_S_smul (z : UpperHalfPlane) : ModularForm.eta ((ModularGroup.S • z : UpperHalfPlane) : ℂ) = Complex.sqrt (-Complex.I * z) * ModularForm.eta z := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_eta_modular_S_smul.solution
