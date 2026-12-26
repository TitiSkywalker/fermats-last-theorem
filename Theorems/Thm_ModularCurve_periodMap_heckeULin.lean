module
public import Definitions.Def_ModularCurve_PeriodMapBundled
public import Definitions.Def_Gamma0HeckeOperatorHom
public import Definitions.Def_ModularForm_HeckeOperatorForms
public import P2M.Sol.S_ModularCurve_periodMap_heckeULin
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.periodMap_heckeULin {N : ℕ} [NeZero N] {q : ℕ} (hq : q.Prime) (hqN : q ∣ N)
    (f : CuspForm (CongruenceSubgroup.Gamma0 N) 2) :
    haveI : NeZero q := ⟨hq.ne_zero⟩
    ModularCurve.periodMap N (CuspForm.heckeULin 2 hqN f)
      = HeckeEis.heckeOperatorHom N q ℂ (ModularCurve.periodMap N f) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_periodMap_heckeULin.solution
