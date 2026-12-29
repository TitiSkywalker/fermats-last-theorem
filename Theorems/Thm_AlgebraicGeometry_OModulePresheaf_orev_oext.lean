module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechCup
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCochainPullback
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechOrdered
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechReversal
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_OModulePresheaf_orev_oext
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.OModulePresheaf.orev_oext
    {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (CommRingCat.of R)}
    (F : OModulePresheaf π) (K : V.OrderedAffineCover) (n : ℕ) (z : F.cochain K n) :
    F.orev K n (F.oext K n z) = F.oext K n z := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_OModulePresheaf_orev_oext.solution
