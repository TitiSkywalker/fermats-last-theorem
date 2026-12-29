module
public import Definitions.Def_ModularCurve_EichlerShimuraData
public import Mathlib.NumberTheory.Padics.RingHoms
public import P2M.Util
public import P2M.Sol.S_W54_pow_smul_tateModule_eq_vanishing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem W54.pow_smul_tateModule_eq_vanishing {p : ℕ} {J : Type} [AddCommGroup J] [Module HeckeAlg J]
    (n : ℕ) {x : ℕ → J} (hx : x ∈ TateModule p J) :
    (∃ y ∈ TateModule p J, (p ^ n : ℕ) • y = x) ↔ x n = 0 := by p2m_exact_reverting @_root_.P2MW.S_W54_pow_smul_tateModule_eq_vanishing.solution
