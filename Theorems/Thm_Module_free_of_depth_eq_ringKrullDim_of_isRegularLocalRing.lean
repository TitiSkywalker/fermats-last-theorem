module
public import Mathlib
public import Definitions.Def_Patching_SystemTypes
public import P2M.Util
public import P2M.Sol.S_Module_free_of_depth_eq_ringKrullDim_of_isRegularLocalRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open IsLocalRing RingTheory
theorem Module.free_of_depth_eq_ringKrullDim_of_isRegularLocalRing
    (R : Type*) [CommRing R] [IsRegularLocalRing R]
    (M : Type*) [AddCommGroup M] [Module R M] [Module.Finite R M]
    (H : (Module.depth R M : WithBot ℕ∞) = ringKrullDim R) : Module.Free R M := by p2m_exact_reverting @_root_.P2MW.S_Module_free_of_depth_eq_ringKrullDim_of_isRegularLocalRing.solution
