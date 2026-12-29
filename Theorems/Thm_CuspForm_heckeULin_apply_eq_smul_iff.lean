module
public import Mathlib
public import Definitions.Def_ModularForm_HeckeOperatorForms
public import P2M.Sol.S_CuspForm_heckeULin_apply_eq_smul_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.heckeULin_apply_eq_smul_iff {N : ℕ} [NeZero N] (k : ℤ) {p : ℕ} (hpN : p ∣ N)
    (f : CuspForm (CongruenceSubgroup.Gamma0 N) k) (c : ℂ) :
    CuspForm.heckeULin k hpN f = c • f ↔
      ∀ n : ℕ, ModularForm.coeffHeckeU p (ModularFormClass.qCoeff f) n = c * ModularFormClass.qCoeff f n := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_heckeULin_apply_eq_smul_iff.solution
