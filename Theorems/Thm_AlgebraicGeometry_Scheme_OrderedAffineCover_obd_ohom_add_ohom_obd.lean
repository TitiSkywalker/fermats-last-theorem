module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechCup
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCochainPullback
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechOrdered
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechOrderedChains
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_OrderedAffineCover_obd_ohom_add_ohom_obd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.Scheme.OrderedAffineCover.obd_ohom_add_ohom_obd
    {V : Scheme.{u}} (K : V.OrderedAffineCover) (n : ℕ) (σ : K.OIdx (n + 1)) :
    K.obd (n + 1) (K.ohom (n + 1) σ) + K.olin n (K.ohom n) (K.obd n (Finsupp.single σ 1)) =
      Finsupp.single σ 1 - K.oesort (n + 1) (Finsupp.single σ 1) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_OrderedAffineCover_obd_ohom_add_ohom_obd.solution
