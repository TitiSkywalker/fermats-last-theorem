module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_NumberField_tendsto_norm_tprod_inv_one_sub_absNorm_cpow_neg_nhdsGT_one_atTop
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField Filter Topology

theorem NumberField.tendsto_norm_tprod_inv_one_sub_absNorm_cpow_neg_nhdsGT_one_atTop
    (K : Type) [Field K] [NumberField K] (T : Finset (HeightOneSpectrum (𝓞 K))) :
    Tendsto
      (fun σ : ℝ => ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
        (1 - ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖)
      (𝓝[>] 1) atTop := by p2m_exact_reverting @_root_.P2MW.S_NumberField_tendsto_norm_tprod_inv_one_sub_absNorm_cpow_neg_nhdsGT_one_atTop.solution
