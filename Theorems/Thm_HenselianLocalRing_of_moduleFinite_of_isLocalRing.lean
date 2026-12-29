module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_HenselianLocalRing_of_moduleFinite_of_isLocalRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u v

theorem HenselianLocalRing.of_moduleFinite_of_isLocalRing
    {R : Type u} [CommRing R] [HenselianLocalRing R]
    {S : Type v} [CommRing S] [IsLocalRing S] [Algebra R S] [Module.Finite R S] :
    HenselianLocalRing S := by p2m_exact_reverting @_root_.P2MW.S_HenselianLocalRing_of_moduleFinite_of_isLocalRing.solution
