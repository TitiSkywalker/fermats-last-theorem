module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsRegularRing_uniqueFactorizationMonoid_of_isLocalRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instTopologicallyFGOfFiniteType

set_option autoImplicit false

theorem IsRegularRing.uniqueFactorizationMonoid_of_isLocalRing
    (R : Type*) [CommRing R] [IsDomain R] [IsLocalRing R] [IsRegularRing R] :
    UniqueFactorizationMonoid R := by p2m_exact_reverting @_root_.P2MW.S_IsRegularRing_uniqueFactorizationMonoid_of_isLocalRing.solution
