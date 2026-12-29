module
public import Mathlib
public import Definitions.Def_CuspForm_AtkinLehnerOperator
public import Definitions.Def_ModularForm_HeckeOperatorForms
public import P2M.Sol.S_CuspForm_atkinLehnerLin_heckeULin
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CuspForm.atkinLehnerLin_heckeULin {M q : ℕ} [NeZero M] (A : ModularForm.AtkinLehnerDatum M q) (hq : q.Prime)
    {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓM : ℓ ∣ M) (hne : ℓ ≠ q) (f : CuspForm (CongruenceSubgroup.Gamma0 M) 2) :
    CuspForm.atkinLehnerLin A 2 (CuspForm.heckeULin 2 hℓM f) = CuspForm.heckeULin 2 hℓM (CuspForm.atkinLehnerLin A 2 f) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_atkinLehnerLin_heckeULin.solution
