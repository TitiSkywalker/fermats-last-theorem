module
public import Mathlib.RingTheory.Regular.RegularSequence
public import Mathlib.RingTheory.MvPowerSeries.Basic
public import Mathlib.Data.Finsupp.Order
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_span_range_X_eq_ker_constantCoeff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open MvPowerSeries
theorem MvPowerSeries.span_range_X_eq_ker_constantCoeff {R : Type*} [CommRing R] (n : ℕ) :
    Ideal.span (Set.range (X : Fin n → MvPowerSeries (Fin n) R)) =
      RingHom.ker (constantCoeff : MvPowerSeries (Fin n) R →+* R) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_span_range_X_eq_ker_constantCoeff.solution
