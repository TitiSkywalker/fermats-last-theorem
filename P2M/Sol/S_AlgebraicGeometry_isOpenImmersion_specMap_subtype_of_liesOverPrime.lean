module
public import Mathlib
public import Definitions.Def_FLTPrelim_Ramification
public import Theorems.Thm_ValuationSubring_isLocalization_away_natCast_of_liesOverPrime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_isOpenImmersion_specMap_subtype_of_liesOverPrime

set_option autoImplicit false

open AlgebraicGeometry

theorem solution
    (O : ValuationSubring (AlgebraicClosure ℚ)) (p : ℕ) (hp : p.Prime) (hO : O.LiesOverPrime p) :
    IsOpenImmersion (Spec.map (CommRingCat.ofHom O.subtype)) := by
  haveI := ValuationSubring.isLocalization_away_natCast_of_liesOverPrime O p hp hO
  exact IsOpenImmersion.of_isLocalization ((p : ℕ) : ↥O)
