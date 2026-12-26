module
public import Mathlib
public import Definitions.Def_ModularCurve_TateSlots
public import P2M.Util
public import P2M.Sol.S_ModularCurve_map_slotSubst
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ModularCurve.map_slotSubst
    {A B : Type} [CommRing A] [CommRing B] (g : A →+* B) (p : ℕ) (c : Aˣ) (j : ℕ) (hj : 0 < j) (hjp : j < p)
    (f : MvPowerSeries (Fin 2) ℤ) :
    (ModularCurve.slotSubst A p c j f).map g = ModularCurve.slotSubst B p (Units.map (g : A →* B) c) j f := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_map_slotSubst.solution
