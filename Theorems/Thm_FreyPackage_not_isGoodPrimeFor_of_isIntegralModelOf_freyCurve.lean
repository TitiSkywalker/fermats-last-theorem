module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
public import P2M.Sol.S_FreyPackage_not_isGoodPrimeFor_of_isIntegralModelOf_freyCurve
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve
theorem FreyPackage.not_isGoodPrimeFor_of_isIntegralModelOf_freyCurve (P : FreyPackage) {W : WeierstrassCurve ℤ} (hW : W.IsIntegralModelOf P.freyCurve) {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓabc : (ℓ : ℤ) ∣ P.a * P.b * P.c) : ¬ W.IsGoodPrimeFor ℓ := by p2m_exact_reverting @_root_.P2MW.S_FreyPackage_not_isGoodPrimeFor_of_isIntegralModelOf_freyCurve.solution
