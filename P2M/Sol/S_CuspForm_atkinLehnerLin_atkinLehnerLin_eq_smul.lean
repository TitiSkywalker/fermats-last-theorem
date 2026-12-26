module
public import Mathlib
public import Definitions.Def_CuspForm_AtkinLehnerOperator
public import Theorems.Thm_ModularForm_alSlash_alSlash
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_atkinLehnerLin_atkinLehnerLin_eq_smul

open ModularForm

namespace CuspForm
p2m_export "CuspForm" "IsGLPos.coe_smul coe_smul atkinLehnerLin coe_atkinLehnerLin_apply"
p2m_open "CuspForm"
variable {M q : ℕ}
theorem wc_sq [NeZero M] (W : AtkinLehnerDatum M q) (k : ℤ)
    (f : CuspForm (CongruenceSubgroup.Gamma0 M) k) :
    atkinLehnerLin W k (atkinLehnerLin W k f) = ((q : ℂ) ^ (k - 2)) • f := by
  apply DFunLike.coe_injective
  show ⇑(atkinLehnerLin W k (atkinLehnerLin W k f)) = ⇑(((q : ℂ) ^ (k - 2)) • f)
  rw [coe_atkinLehnerLin_apply, coe_atkinLehnerLin_apply, CuspForm.IsGLPos.coe_smul]
  exact ModularForm.alSlash_alSlash W k (fun γ hγ => SlashInvariantFormClass.slash_action_eq f γ hγ)

end CuspForm

theorem solution {M q : ℕ} [NeZero M]
    (W : ModularForm.AtkinLehnerDatum M q) (k : ℤ) (f : CuspForm (CongruenceSubgroup.Gamma0 M) k) :
    CuspForm.atkinLehnerLin W k (CuspForm.atkinLehnerLin W k f) = ((q : ℂ) ^ (k - 2)) • f :=
  CuspForm.wc_sq W k f
