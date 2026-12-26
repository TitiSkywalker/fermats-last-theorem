module
public import Mathlib
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import Definitions.Def_IsDedekindDomain_FiniteUnitIdelesOutside
public import P2M.Util
public import P2M.Sol.S_NumberField_AdeleRing_principalIdeles_inf_unitIdelesOutside_eq_map_unit
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem NumberField.AdeleRing.principalIdeles_inf_unitIdelesOutside_eq_map_unit
    (R : Type*) [CommRing R] [IsDedekindDomain R] (K : Type*) [Field K] [Algebra R K] [IsFractionRing R K]
    (S : Set (IsDedekindDomain.HeightOneSpectrum R)) :
    M4aHerbrand.principalIdeles R K ⊓ NumberField.AdeleRing.unitIdelesOutside R K S
      = (S.unit K).map (Units.map (algebraMap K (NumberField.AdeleRing R K) :
          K →* NumberField.AdeleRing R K)) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdeleRing_principalIdeles_inf_unitIdelesOutside_eq_map_unit.solution
