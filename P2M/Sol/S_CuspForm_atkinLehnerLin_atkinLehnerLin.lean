module
public import Mathlib
public import Definitions.Def_CuspForm_AtkinLehnerOperator
public import Theorems.Thm_CuspForm_atkinLehnerLin_atkinLehnerLin_eq_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_atkinLehnerLin_atkinLehnerLin

open ModularForm

namespace CuspForm
p2m_export "CuspForm" "atkinLehnerLin atkinLehnerLin_atkinLehnerLin_eq_smul"
p2m_open "CuspForm"
variable {M q : ℕ}
end CuspForm

theorem solution {M q : ℕ} [NeZero M]
    (W : ModularForm.AtkinLehnerDatum M q) (f : CuspForm (CongruenceSubgroup.Gamma0 M) 2) :
    CuspForm.atkinLehnerLin W 2 (CuspForm.atkinLehnerLin W 2 f) = f := by
  rw [CuspForm.atkinLehnerLin_atkinLehnerLin_eq_smul]
  norm_num
