module
public import Mathlib
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import P2M.Util
public import P2M.Sol.S_M4aHerbrand_disjoint_unitIdelesTrivialOn_principalIdeles
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open NumberField IsDedekindDomain M4aHerbrand CategoryTheory
theorem M4aHerbrand.disjoint_unitIdelesTrivialOn_principalIdeles
    (F : Type) [Field F] [NumberField F] (T : Set (HeightOneSpectrum (𝓞 F))) :
    Disjoint (unitIdelesTrivialOn (𝓞 F) F T) (principalIdeles (𝓞 F) F) := by p2m_exact_reverting @_root_.P2MW.S_M4aHerbrand_disjoint_unitIdelesTrivialOn_principalIdeles.solution
