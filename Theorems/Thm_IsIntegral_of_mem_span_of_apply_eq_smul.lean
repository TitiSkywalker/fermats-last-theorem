module
public import Mathlib.Data.Complex.Basic
public import Mathlib.RingTheory.Finiteness.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import P2M.Util
public import P2M.Sol.S_IsIntegral_of_mem_span_of_apply_eq_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsIntegral.of_mem_span_of_apply_eq_smul {V : Type*} [AddCommGroup V] [Module ℂ V] (L : Submodule ℤ V) (hfg : L.FG) (T : V →ₗ[ℂ] V) (hTL : ∀ x ∈ L, T x ∈ L) {v : V} (hv : v ∈ Submodule.span ℂ (L : Set V)) (hv0 : v ≠ 0) {c : ℂ} (hTv : T v = c • v) : IsIntegral ℤ c := by p2m_exact_reverting @_root_.P2MW.S_IsIntegral_of_mem_span_of_apply_eq_smul.solution
