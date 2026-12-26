module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechCup
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCochainPullback
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechOrdered
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechOrderedChains
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_Scheme_OrderedAffineCover_obd_ocone_add_ocone_obd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.Scheme.OrderedAffineCover.obd_ocone_add_ocone_obd
    {V : Scheme.{u}} (K : V.OrderedAffineCover) (m : K.ι) (n : ℕ) (x : K.OCh (n + 1)) :
    K.obd (n + 1) (K.ocone m (n + 1) x) + K.ocone m n (K.obd n x) = x := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_OrderedAffineCover_obd_ocone_add_ocone_obd.solution
