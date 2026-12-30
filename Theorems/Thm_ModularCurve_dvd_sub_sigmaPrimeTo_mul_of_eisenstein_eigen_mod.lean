module
public import Definitions.Def_ModularCurve_EisensteinTwoCoeff
public import P2M.Util
public import P2M.Sol.S_ModularCurve_dvd_sub_sigmaPrimeTo_mul_of_eisenstein_eigen_mod
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve

theorem ModularCurve.dvd_sub_sigmaPrimeTo_mul_of_eisenstein_eigen_mod (p m : ℕ) [Fact p.Prime] (af : ℕ → ℤ) (hT : ∀ ℓ : ℕ, ℓ.Prime → ℓ ≠ p → ∀ n : ℕ, n ≠ 0 → (m : ℤ) ∣ af (n * ℓ) + (if ℓ ∣ n then (ℓ : ℤ) * af (n / ℓ) else 0) - (1 + ℓ) * af n) (hU : ∀ n : ℕ, n ≠ 0 → (m : ℤ) ∣ af (n * p) - af n) : ∀ n : ℕ, n ≠ 0 → (m : ℤ) ∣ af n - (sigmaPrimeTo p n : ℤ) * af 1 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_dvd_sub_sigmaPrimeTo_mul_of_eisenstein_eigen_mod.solution
