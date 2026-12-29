module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import P2M.Util
public import P2M.Sol.S_FormalGroup_coeff_one_nthSeries
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FormalGroup.coeff_one_nthSeries {R : Type*} [CommRing R] (F : FormalGroup R) (n : ℕ) :
    PowerSeries.coeff 1 (F.nthSeries n) = (n : R) := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_coeff_one_nthSeries.solution
