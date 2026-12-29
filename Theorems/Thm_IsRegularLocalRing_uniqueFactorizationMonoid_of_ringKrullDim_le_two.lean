module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsRegularLocalRing_uniqueFactorizationMonoid_of_ringKrullDim_le_two
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open IsLocalRing

theorem IsRegularLocalRing.uniqueFactorizationMonoid_of_ringKrullDim_le_two
    (R : Type*) [CommRing R] [IsRegularLocalRing R] [IsDomain R] (hdim : ringKrullDim R ≤ 2) :
    UniqueFactorizationMonoid R := by p2m_exact_reverting @_root_.P2MW.S_IsRegularLocalRing_uniqueFactorizationMonoid_of_ringKrullDim_le_two.solution
