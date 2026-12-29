module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_LaurentSeries_eq_C_coeff_zero_of_isAlgebraic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem LaurentSeries.eq_C_coeff_zero_of_isAlgebraic {K : Type*} [Field K] {x : LaurentSeries K} (hx : IsAlgebraic K x) : x = HahnSeries.C (x.coeff 0) := by p2m_exact_reverting @_root_.P2MW.S_LaurentSeries_eq_C_coeff_zero_of_isAlgebraic.solution
