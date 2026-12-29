module
public import Mathlib
public import Definitions.Def_ModularForm_KatzLevelOne
public import P2M.Util
public import P2M.Sol.S_KatzModularForm_exists_qExpansion_eq_C_of_dvd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem KatzModularForm.exists_qExpansion_eq_C_of_dvd (m : ℕ) (c : ℤ)
    (hc : ((m / Nat.gcd m 12 : ℕ) : ℤ) ∣ c) :
    ∃ F : KatzModularForm (ZMod m) 2, F.qExpansion = HahnSeries.C (c : ZMod m) := by p2m_exact_reverting @_root_.P2MW.S_KatzModularForm_exists_qExpansion_eq_C_of_dvd.solution
