module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_LaurentSeries_exists_eq_C_of_isAlgebraic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

theorem LaurentSeries.exists_eq_C_of_isAlgebraic
    {K : Type u} [Field K] (x : LaurentSeries K) (hx : IsAlgebraic K x) :
    ∃ c : K, x = HahnSeries.C c := by p2m_exact_reverting @_root_.P2MW.S_LaurentSeries_exists_eq_C_of_isAlgebraic.solution
