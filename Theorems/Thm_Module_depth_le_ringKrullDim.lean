module
public import Definitions.Def_Patching_SystemTypes
public import Mathlib.RingTheory.KrullDimension.Basic
public import Mathlib.RingTheory.Support
public import P2M.Util
public import P2M.Sol.S_Module_depth_le_ringKrullDim
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Module.depth_le_ringKrullDim {R M : Type*} [CommRing R] [IsLocalRing R]
    [AddCommGroup M] [Module R M] [Nontrivial M] [Module.Finite R M] :
    .some (Module.depth R M) ≤ ringKrullDim R := by p2m_exact_reverting @_root_.P2MW.S_Module_depth_le_ringKrullDim.solution
