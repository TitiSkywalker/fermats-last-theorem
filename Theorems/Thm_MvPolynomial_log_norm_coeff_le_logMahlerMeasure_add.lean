module
public import Definitions.Def_MvPolynomial_LogMahlerMeasure
public import P2M.Util
public import P2M.Sol.S_MvPolynomial_log_norm_coeff_le_logMahlerMeasure_add
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem MvPolynomial.log_norm_coeff_le_logMahlerMeasure_add {n : ℕ} (P : MvPolynomial (Fin n) ℂ) {m : Fin n →₀ ℕ} (hm : m ∈ P.support) :
    Real.log ‖MvPolynomial.coeff m P‖ ≤
      P.logMahlerMeasure + (∑ i, (MvPolynomial.degreeOf i P : ℝ)) * Real.log 2 := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_log_norm_coeff_le_logMahlerMeasure_add.solution
