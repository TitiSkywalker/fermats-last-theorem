module
public import Mathlib.RingTheory.MvPowerSeries.Inverse
public import Mathlib.RingTheory.AdicCompletion.Noetherian
public import Mathlib.RingTheory.PowerSeries.Basic
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_exists_algEquiv_powerSeries_fin_succ
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w
theorem MvPowerSeries.exists_algEquiv_powerSeries_fin_succ (R : Type u) [CommSemiring R] (n : ℕ) : ∃ e : MvPowerSeries (Fin (n + 1)) R ≃ₐ[R] PowerSeries (MvPowerSeries (Fin n) R), e (MvPowerSeries.X 0) = PowerSeries.X ∧ ∀ i : Fin n, e (MvPowerSeries.X i.succ) = PowerSeries.C (MvPowerSeries.X i) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_exists_algEquiv_powerSeries_fin_succ.solution
