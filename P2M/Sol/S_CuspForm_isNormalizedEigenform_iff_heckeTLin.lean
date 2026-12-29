module
public import Definitions.Def_ModularForm_HeckeOperatorForms
public import Theorems.Thm_CuspForm_isNormalizedEigenform_iff_heckeT
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_isNormalizedEigenform_iff_heckeTLin

theorem solution {N : ℕ} [NeZero N] (f : CuspForm (CongruenceSubgroup.Gamma0 N) 2) :
    f.IsNormalizedEigenform ↔ (ModularFormClass.qCoeff f 1 = 1 ∧ ∀ (p : ℕ) (hp : p.Prime),
      ((hpN : ¬ p ∣ N) → CuspForm.heckeTLin 2 hp hpN f = ModularFormClass.qCoeff f p • f) ∧
      ((hpN : p ∣ N) → CuspForm.heckeULin 2 hpN f = ModularFormClass.qCoeff f p • f)) := by
  rw [CuspForm.isNormalizedEigenform_iff_heckeT]
  simp only [DFunLike.ext'_iff (f := CuspForm.heckeTLin 2 _ _ f), DFunLike.ext'_iff (f := CuspForm.heckeULin 2 _ f),
    CuspForm.coe_heckeTLin_apply, CuspForm.coe_heckeULin_apply, CuspForm.IsGLPos.coe_smul]
