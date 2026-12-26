module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_FormalGroup_exists_lawIso_series_eq_of_isUnit_coeff_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup IsLocalRing

universe u

theorem FormalGroup.exists_lawIso_series_eq_of_isUnit_coeff_one
    {R : Type u} [CommRing R] (F : FormalGroup R) (u : PowerSeries R)
    (hu0 : PowerSeries.constantCoeff u = 0) (hu1 : IsUnit (PowerSeries.coeff 1 u)) :
    ∃ F' : FormalGroup R, (∃ ψ : FormalGroup.LawIso F F', ψ.series = u) ∧ (F.IsComm → F'.IsComm) ∧
      ∀ F'' : FormalGroup R, (∃ ψ : FormalGroup.LawIso F F'', ψ.series = u) → F'' = F' := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_exists_lawIso_series_eq_of_isUnit_coeff_one.solution
