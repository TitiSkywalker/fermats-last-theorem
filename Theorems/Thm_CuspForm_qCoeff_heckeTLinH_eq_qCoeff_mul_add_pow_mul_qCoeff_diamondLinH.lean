module
public import Mathlib
public import Definitions.Def_CuspForm_HeckeOperatorFormsGammaH
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
public import P2M.Sol.S_CuspForm_qCoeff_heckeTLinH_eq_qCoeff_mul_add_pow_mul_qCoeff_diamondLinH
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped ModularForm MatrixGroups

theorem CuspForm.qCoeff_heckeTLinH_eq_qCoeff_mul_add_pow_mul_qCoeff_diamondLinH
    (M : ℕ) [NeZero M] (H : Subgroup (ZMod M)ˣ) (k : ℤ) {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓM : ¬ ℓ ∣ M)
    (f : CuspForm (CohCarrier.GammaH M H) k) (n : ℕ) :
    ModularFormClass.qCoeff (⇑(CuspForm.heckeTLinH k hℓ hℓM f)) n =
      ModularFormClass.qCoeff (⇑f) (n * ℓ) +
        (ℓ : ℂ) ^ (k - 1) *
          (if ℓ ∣ n then
            ModularFormClass.qCoeff (⇑(CuspForm.diamondLinH k (CuspForm.unitOfPrimeNotDvd hℓ hℓM) f)) (n / ℓ)
           else 0) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_qCoeff_heckeTLinH_eq_qCoeff_mul_add_pow_mul_qCoeff_diamondLinH.solution
