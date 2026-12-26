module
public import Mathlib
public import Definitions.Def_ModularForm_HeckeOperatorForms
public import P2M.Sol.S_CuspForm_IsNormalizedEigenform_heckeTLin_apply_eq_qCoeff_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.IsNormalizedEigenform.heckeTLin_apply_eq_qCoeff_smul (N : ℕ)
    (f : CuspForm (CongruenceSubgroup.Gamma0 N) 2) (hf : f.IsNormalizedEigenform)
    (ℓ : ℕ) (hℓ : ℓ.Prime) (hℓN : ¬ ℓ ∣ N) :
    CuspForm.heckeTLin 2 hℓ hℓN f = ModularFormClass.qCoeff f ℓ • f := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_IsNormalizedEigenform_heckeTLin_apply_eq_qCoeff_smul.solution
