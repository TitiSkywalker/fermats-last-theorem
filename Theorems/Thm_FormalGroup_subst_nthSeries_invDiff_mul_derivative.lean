module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import P2M.Util
public import P2M.Sol.S_FormalGroup_subst_nthSeries_invDiff_mul_derivative
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem FormalGroup.subst_nthSeries_invDiff_mul_derivative {R : Type*} [CommRing R] (F : FormalGroup R) [F.IsComm] (n : ℕ) :
    PowerSeries.subst (F.nthSeries n) F.invDiff * PowerSeries.derivative R (F.nthSeries n) = n • F.invDiff := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_subst_nthSeries_invDiff_mul_derivative.solution
