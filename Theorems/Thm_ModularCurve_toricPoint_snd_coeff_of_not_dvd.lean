module
public import Definitions.Def_ModularCurve_TateSlots
public import P2M.Util
public import P2M.Sol.S_ModularCurve_toricPoint_snd_coeff_of_not_dvd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.toricPoint_snd_coeff_of_not_dvd (K : Type*) [Field K] (p : ℕ) (c : K) {m : ℕ} (hpm : ¬ p ∣ m) : (toricPoint K p c).2.coeff (m : ℤ) = 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_toricPoint_snd_coeff_of_not_dvd.solution
