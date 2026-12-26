module
public import Definitions.Def_ModularForm_HeckeOperatorForms
public import Theorems.Thm_ModularFormClass_heckeU_heckeU_comm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_heckeULin_comm

theorem solution {N : ℕ} [NeZero N] (k : ℤ) {p q : ℕ} (hpN : p ∣ N) (hqN : q ∣ N) :
    Commute (CuspForm.heckeULin k hpN) (CuspForm.heckeULin k hqN) := by
  rw [commute_iff_eq]; ext f τ
  exact congrFun (ModularFormClass.heckeU_heckeU_comm f (by simp) p q) τ
