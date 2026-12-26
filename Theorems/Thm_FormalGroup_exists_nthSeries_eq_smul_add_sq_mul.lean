module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import P2M.Util
public import P2M.Sol.S_FormalGroup_exists_nthSeries_eq_smul_add_sq_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FormalGroup.exists_nthSeries_eq_smul_add_sq_mul {R : Type*} [CommRing R] (F : FormalGroup R) (n : ℕ) :
    ∃ G : PowerSeries R, F.nthSeries n = (n : R) • PowerSeries.X + PowerSeries.X ^ 2 * G := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_exists_nthSeries_eq_smul_add_sq_mul.solution
