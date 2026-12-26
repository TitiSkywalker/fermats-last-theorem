module
public import Mathlib
public import Definitions.Def_ModularForm_HeckeOperator
public import P2M.Util
public import P2M.Sol.S_ModularForm_coeffHeckeT_coeffHeckeU_comm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularForm.coeffHeckeT_coeffHeckeU_comm (k : ℤ) {p q : ℕ} (hpq : Nat.Coprime p q) (a : ℕ → ℂ) : ModularForm.coeffHeckeT k p (ModularForm.coeffHeckeU q a) = ModularForm.coeffHeckeU q (ModularForm.coeffHeckeT k p a) := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_coeffHeckeT_coeffHeckeU_comm.solution
