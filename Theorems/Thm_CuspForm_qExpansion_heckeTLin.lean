module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_ModularForm_HeckeOperator
public import Definitions.Def_PowerSeries_FormalHeckeOperators
public import Definitions.Def_ModularForm_HeckeOperatorForms
public import P2M.Sol.S_CuspForm_qExpansion_heckeTLin
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.qExpansion_heckeTLin {N p : ℕ} (hp : p.Prime) (hpN : ¬ p ∣ N)
    (f : CuspForm (CongruenceSubgroup.Gamma0 N) 2) :
    UpperHalfPlane.qExpansion 1 ⇑(CuspForm.heckeTLin 2 hp hpN f)
      = PowerSeries.heckeT p 2 (UpperHalfPlane.qExpansion 1 ⇑f) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_qExpansion_heckeTLin.solution
