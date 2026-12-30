module
public import Mathlib.NumberTheory.Height.NumberField
public import P2M.Util
public import P2M.Sol.S_Height_logHeight_coeff_factor_le
public import Mathlib.Analysis.Polynomial.MahlerMeasure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Height.logHeight_coeff_factor_le (K : Type*) [Field K] [NumberField K] (n : ℕ) :
    ∃ c : ℝ, ∀ p q : Polynomial K, p ≠ 0 → p.natDegree ≤ n → q.Monic → q ∣ p →
      Height.logHeight (fun k : Fin (n + 1) => q.coeff k)
        ≤ Height.logHeight (fun k : Fin (n + 1) => p.coeff k) + c := by p2m_exact_reverting @_root_.P2MW.S_Height_logHeight_coeff_factor_le.solution
