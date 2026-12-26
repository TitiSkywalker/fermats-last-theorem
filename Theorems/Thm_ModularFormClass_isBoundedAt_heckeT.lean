module
public import Mathlib
public import Definitions.Def_ModularForm_HeckeOperator
public import P2M.Util
public import P2M.Sol.S_ModularFormClass_isBoundedAt_heckeT
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularFormClass.isBoundedAt_heckeT {F : Type*} [FunLike F UpperHalfPlane ℂ] {Γ : Subgroup (Matrix.GeneralLinearGroup (Fin 2) ℝ)} [Γ.IsArithmetic] {k : ℤ} [ModularFormClass F Γ k] (f : F) (p : ℕ) {c : OnePoint ℝ} (hc : IsCusp c Γ) : OnePoint.IsBoundedAt c (ModularForm.heckeT k p ⇑f) k := by p2m_exact_reverting @_root_.P2MW.S_ModularFormClass_isBoundedAt_heckeT.solution
