module
public import Mathlib.Data.Complex.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import P2M.Util
public import P2M.Sol.S_integralClosure_exists_complex_ringEquiv_apply_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem integralClosure.exists_complex_ringEquiv_apply_eq (k : Type*) [Field k]
    (φ ψ : integralClosure ℤ ℂ →+* k) :
    ∃ σ : ℂ ≃+* ℂ, ∀ x y : integralClosure ℤ ℂ, (y : ℂ) = σ (x : ℂ) → φ x = ψ y := by p2m_exact_reverting @_root_.P2MW.S_integralClosure_exists_complex_ringEquiv_apply_eq.solution
