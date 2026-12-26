module
public import Definitions.Def_CohCarrier_HeckeData
public import Definitions.Def_IharaLemma_IdempotentSplitting
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Noetherian.Defs
public import P2M.Util
public import P2M.Sol.S_CohCarrier_HeckeData_nonempty_idempotentSplitting_opSubalgebra
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped IsMulCommutative

theorem CohCarrier.HeckeData.nonempty_idempotentSplitting_opSubalgebra
    {𝒪 : Type} [CommRing 𝒪] [IsLocalRing 𝒪] [IsNoetherianRing 𝒪]
    [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪]
    {V : Type} [AddCommGroup V] [Module 𝒪 V] [Module.Finite 𝒪 V]
    {k : Type} [Field k] [Algebra 𝒪 k] (D : CohCarrier.HeckeData 𝒪 V k) :
    Nonempty (IharaLemma.IdempotentSplitting ↥D.opSubalgebra) := by p2m_exact_reverting @_root_.P2MW.S_CohCarrier_HeckeData_nonempty_idempotentSplitting_opSubalgebra.solution
