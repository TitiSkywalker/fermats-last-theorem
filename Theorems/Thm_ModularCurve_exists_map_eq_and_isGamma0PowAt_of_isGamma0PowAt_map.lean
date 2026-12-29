module
public import Mathlib
public import Definitions.Def_ModularCurve_WeierstrassLevelCarrier
public import Definitions.Def_ModularCurve_WeierstrassGamma0Pow
public import P2M.Util
public import P2M.Sol.S_ModularCurve_exists_map_eq_and_isGamma0PowAt_of_isGamma0PowAt_map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open Polynomial

theorem ModularCurve.exists_map_eq_and_isGamma0PowAt_of_isGamma0PowAt_map
    {R₀ : Type u} [CommRing R₀] [IsDomain R₀] [IsIntegrallyClosed R₀]
    {K : Type u} [Field K] [Algebra R₀ K] [IsFractionRing R₀ K]
    (W₀ : WeierstrassCurve R₀) (p k : ℕ) (hp : IsUnit ((p : ℕ) : R₀))
    (h' : Polynomial K) (hh' : ModularCurve.IsGamma0PowAt (W₀.map (algebraMap R₀ K)) p k h') :
    ∃ h₀ : Polynomial R₀, h₀.map (algebraMap R₀ K) = h' ∧ ModularCurve.IsGamma0PowAt W₀ p k h₀ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_map_eq_and_isGamma0PowAt_of_isGamma0PowAt_map.solution
