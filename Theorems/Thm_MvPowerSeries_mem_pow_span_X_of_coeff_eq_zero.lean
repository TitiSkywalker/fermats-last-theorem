module
public import Mathlib.RingTheory.MvPowerSeries.Inverse
public import Mathlib.RingTheory.AdicCompletion.Noetherian
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_mem_pow_span_X_of_coeff_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w
theorem MvPowerSeries.mem_pow_span_X_of_coeff_eq_zero {σ : Type u} {R : Type v} [Finite σ] [CommRing R] (k : ℕ) (φ : MvPowerSeries σ R) (hφ : ∀ m : σ →₀ ℕ, m.degree < k → MvPowerSeries.coeff m φ = 0) : φ ∈ Ideal.span (Set.range (MvPowerSeries.X : σ → MvPowerSeries σ R)) ^ k := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_mem_pow_span_X_of_coeff_eq_zero.solution
