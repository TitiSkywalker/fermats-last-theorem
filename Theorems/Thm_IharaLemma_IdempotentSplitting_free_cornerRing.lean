module
public import Definitions.Def_IharaLemma_IdempotentSplitting
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.LinearAlgebra.FreeModule.Basic
public import P2M.Util
public import P2M.Sol.S_IharaLemma_IdempotentSplitting_free_cornerRing
public import Mathlib.RingTheory.LocalRing.Module
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IharaLemma.IdempotentSplitting.free_cornerRing {𝒪 : Type} [CommRing 𝒪] {B : Type}
    [CommRing B] [Algebra 𝒪 B] (S : IharaLemma.IdempotentSplitting B) (i : Fin S.n)
    [IsLocalRing 𝒪] [Module.Finite 𝒪 B] [Module.Free 𝒪 B] :
    Module.Free 𝒪 (S.CornerRing i) := by p2m_exact_reverting @_root_.P2MW.S_IharaLemma_IdempotentSplitting_free_cornerRing.solution
