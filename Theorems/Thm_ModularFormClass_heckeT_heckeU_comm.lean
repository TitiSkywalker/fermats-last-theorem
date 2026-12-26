module
public import Mathlib
public import Definitions.Def_ModularForm_HeckeOperator
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
public import P2M.Sol.S_ModularFormClass_heckeT_heckeU_comm
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularFormClass.heckeT_heckeU_comm {F : Type*} [FunLike F UpperHalfPlane ℂ] {Γ : Subgroup (Matrix.GeneralLinearGroup (Fin 2) ℝ)} {k : ℤ} [ModularFormClass F Γ k] (f : F) (hΓ : (1 : ℝ) ∈ Γ.strictPeriods) {p q : ℕ} (hpq : Nat.Coprime p q) : ModularForm.heckeT k p (ModularForm.heckeU k q ⇑f) = ModularForm.heckeU k q (ModularForm.heckeT k p ⇑f) := by p2m_exact_reverting @_root_.P2MW.S_ModularFormClass_heckeT_heckeU_comm.solution
