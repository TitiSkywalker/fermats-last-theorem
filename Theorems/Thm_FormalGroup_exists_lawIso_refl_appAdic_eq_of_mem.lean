module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
public import P2M.Sol.S_FormalGroup_exists_lawIso_refl_appAdic_eq_of_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open FormalGroup IsLocalRing

theorem FormalGroup.exists_lawIso_refl_appAdic_eq_of_mem
    {R : Type*} [CommRing R] (I : Ideal R) [IsAdicComplete I R] (F : FormalGroup R) :
    ∃ ψ : FormalGroup.LawIso F F, ψ.series = PowerSeries.X ∧ ∀ y ∈ I, ψ.toLawHom.appAdic I y = y := by p2m_exact_reverting @_root_.P2MW.S_FormalGroup_exists_lawIso_refl_appAdic_eq_of_mem.solution
