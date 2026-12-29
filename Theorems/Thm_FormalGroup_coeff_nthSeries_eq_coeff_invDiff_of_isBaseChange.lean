module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_WeierstrassCurve_FormalGroupLaw
public import Definitions.Def_WeierstrassCurve_FormalGroup
public import Definitions.Def_WeierstrassCurve_HasseInvariant
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_FormalGroup_coeff_nthSeries_eq_coeff_invDiff_of_isBaseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup

theorem FormalGroup.coeff_nthSeries_eq_coeff_invDiff_of_isBaseChange
    (p : ℕ) [Fact p.Prime] {A R : Type*} [CommRing A] [CommRing R] [CharP R p]
    (hA : ∀ a : A, (p : A) * a = 0 → a = 0)
    (Fl : FormalGroup A) [Fl.IsComm] (f : A →+* R) (G : FormalGroup R) (hG : Fl.IsBaseChange f G) :
    PowerSeries.coeff p (G.nthSeries p) = PowerSeries.coeff (p - 1) G.invDiff := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_coeff_nthSeries_eq_coeff_invDiff_of_isBaseChange.solution
