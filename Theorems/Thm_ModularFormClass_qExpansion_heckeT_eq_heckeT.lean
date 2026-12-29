module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_ModularForm_HeckeOperator
public import Definitions.Def_PowerSeries_FormalHeckeOperators
public import P2M.Util
public import P2M.Sol.S_ModularFormClass_qExpansion_heckeT_eq_heckeT
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularFormClass.qExpansion_heckeT_eq_heckeT {F : Type*} [FunLike F UpperHalfPlane ℂ]
    {Γ : Subgroup (Matrix.GeneralLinearGroup (Fin 2) ℝ)} {k : ℕ} [ModularFormClass F Γ k] (f : F)
    (hΓ : (1 : ℝ) ∈ Γ.strictPeriods) {p : ℕ} (hp : p ≠ 0) (hk : 1 ≤ k) :
    UpperHalfPlane.qExpansion 1 (ModularForm.heckeT k p ⇑f)
      = PowerSeries.heckeT p k (UpperHalfPlane.qExpansion 1 ⇑f) := by p2m_exact_reverting @_root_.P2MW.S_ModularFormClass_qExpansion_heckeT_eq_heckeT.solution
