module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
public import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
public import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
public import Definitions.Def_CerednikDrinfeld_CartierModuleModel
public import Definitions.Def_CerednikDrinfeld_CartierQuadruple
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalOmega_hasDetIndex_of_forall_mem_iff_exists_mulVec_eq_pow_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

theorem CerednikDrinfeld.FormalOmega.hasDetIndex_of_forall_mem_iff_exists_mulVec_eq_pow_smul
    (p : ℕ) [Fact p.Prime] (γ : Matrix (Fin 2) (Fin 2) ℤ_[p]) (u : ℤ_[p]ˣ) (e h : ℕ)
    (hγ : γ.det = (u : ℤ_[p]) * (p : ℤ_[p]) ^ h)
    (N : Submodule ℤ_[p] (Fin 2 → ℚ_[p]))
    (hN : ∀ v : Fin 2 → ℚ_[p], v ∈ N ↔
      ∃ (m : ℕ) (w c : Fin 2 → ℤ_[p]),
        (p : ℚ_[p]) ^ m • v = (fun i => ((w i : ℤ_[p]) : ℚ_[p])) ∧
          γ.mulVec w = (p : ℤ_[p]) ^ (e + m) • c) :
    FormalOmega.HasDetIndex (K := ℚ_[p]) (p : ℤ_[p]) N (2 * (e : ℤ) - (h : ℤ)) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalOmega_hasDetIndex_of_forall_mem_iff_exists_mulVec_eq_pow_smul.solution
