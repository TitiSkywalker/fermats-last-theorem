module
public import Mathlib
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_KatzLevelPCusps
public import P2M.Util
public import P2M.Sol.S_ModularCurve_cuspData_map_coeffMap
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.cuspData_map_coeffMap {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S)
    (p : ℕ) [Fact p.Prime] (hp : IsUnit (p : R)) (ζ : Rˣ)
    (hζ : ∑ i ∈ Finset.range p, (ζ : R) ^ i = 0) (v w : Fin 2 → ZMod p) :
    (ModularCurve.cuspData R p ζ v w).map (ModularCurve.coeffMap f) =
      ModularCurve.cuspData S p (Units.map (f : R →* S) ζ) v w := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_cuspData_map_coeffMap.solution
