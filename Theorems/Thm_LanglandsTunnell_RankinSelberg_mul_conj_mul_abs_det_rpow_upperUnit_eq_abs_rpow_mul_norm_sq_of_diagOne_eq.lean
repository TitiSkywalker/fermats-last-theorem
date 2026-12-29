module
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_RSCarrierSplit
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_RankinSelberg_mul_conj_mul_abs_det_rpow_upperUnit_eq_abs_rpow_mul_norm_sq_of_diagOne_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCoordinates RSCarrier

theorem LanglandsTunnell.RankinSelberg.mul_conj_mul_abs_det_rpow_upperUnit_eq_abs_rpow_mul_norm_sq_of_diagOne_eq
    (WA : GL (Fin 2) ℝ → ℂ) (χ : ℝˣ → ℂ) (Wr : ℝ → ℂ) (e : ℝ)
    (hχ : ∀ z : ℝˣ, ‖χ z‖ = |(z : ℝ)| ^ e)
    (hZ : ∀ (z : ℝˣ) (h : GL (Fin 2) ℝ), WA (Matrix.GeneralLinearGroup.scalar (Fin 2) z * h) = χ z * WA h)
    (hdiag : ∀ t : ℝˣ, WA (diagOne t) = Wr (t : ℝ)) :
    ∀ (a₁ a₂ : ℝ) (h₁ : a₁ ≠ 0) (h₂ : 0 < a₂),
      WA (upperUnit a₁ 0 a₂ h₁ h₂.ne') *
          ((starRingEnd ℂ) (WA (upperUnit a₁ 0 a₂ h₁ h₂.ne')) * (((|a₁ * a₂| ^ (-e) : ℝ) : ℝ) : ℂ)) =
        (((|a₁ / a₂| ^ (-e) * ‖Wr (a₁ / a₂)‖ ^ 2 : ℝ) : ℝ) : ℂ) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_RankinSelberg_mul_conj_mul_abs_det_rpow_upperUnit_eq_abs_rpow_mul_norm_sq_of_diagOne_eq.solution
