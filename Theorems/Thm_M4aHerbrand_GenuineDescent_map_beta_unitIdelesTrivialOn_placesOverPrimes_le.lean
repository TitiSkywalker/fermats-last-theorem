module
public import Mathlib
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import P2M.Util
public import P2M.Sol.S_M4aHerbrand_GenuineDescent_map_beta_unitIdelesTrivialOn_placesOverPrimes_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open NumberField IsDedekindDomain M4aHerbrand M4aHerbrand.GenuineDescent

theorem M4aHerbrand.GenuineDescent.map_beta_unitIdelesTrivialOn_placesOverPrimes_le
    (E F : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Algebra E F] (S : Set Nat.Primes) :
    (unitIdelesTrivialOn (𝓞 E) E (NumberField.placesOverPrimes E S)).map
        (Units.map ((genuineBaseChange E F).β : AdeleRing (𝓞 E) E →+* AdeleRing (𝓞 F) F).toMonoidHom)
      ≤ unitIdelesTrivialOn (𝓞 F) F (NumberField.placesOverPrimes F S) := by p2m_exact_reverting @_root_.P2MW.S_M4aHerbrand_GenuineDescent_map_beta_unitIdelesTrivialOn_placesOverPrimes_le.solution
