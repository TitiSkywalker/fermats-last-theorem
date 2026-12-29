module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalOmega_chartERing_flat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega
theorem CerednikDrinfeld.FormalOmega.chartERing.flat
    (R : Type) [CommRing R] (π : R) (q : ℕ) :
    Module.Flat R (chartERing R π q) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalOmega_chartERing_flat.solution
