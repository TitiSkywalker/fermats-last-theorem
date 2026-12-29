module
public import Mathlib
public import Definitions.Def_ModularForm_KatzLevelOne
public import Definitions.Def_ModularCurve_KatzLevelP
public import Definitions.Def_ModularCurve_KatzLevelPCusps
public import P2M.Util
public import P2M.Sol.S_ModularCurve_cuspData_map_qTwist
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

theorem ModularCurve.cuspData_map_qTwist {R : Type u} [CommRing R] {p : ℕ} [Fact p.Prime]
    (ζ : Rˣ) (hζ : ζ ^ p = 1) (v w : Fin 2 → ZMod p) :
    (ModularCurve.cuspData R p ζ v w).map (ModularCurve.qTwist ζ)
      = ModularCurve.cuspData R p ζ (ModularCurve.cuspShift p v) (ModularCurve.cuspShift p w) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_cuspData_map_qTwist.solution
