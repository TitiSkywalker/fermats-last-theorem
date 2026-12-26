module
public import Mathlib
public import Definitions.Def_Dieudonne_DatumAndHonda
public import Definitions.Def_Dieudonne_WittVectorHom
public import Definitions.Def_Dieudonne_WittHomColimit
public import Definitions.Def_Dieudonne_FontaineHodge
public import Definitions.Def_Dieudonne_UnipotentWittCovector
public import Definitions.Def_Dieudonne_FontaineFunctor
public import P2M.Util
public import P2M.Sol.S_Deformation_PLoc_isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

theorem Deformation.PLoc.isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span
    (p : ℕ) [Fact p.Prime] (g : Type u) [CommRing g] [IsAdicComplete (Ideal.span {(p : g)}) g]
    (c : ℕ → g) (hc : ∃ n : ℕ, ∀ k, n ≤ k → c k ∈ Ideal.span {(p : g)}) :
    Deformation.PLoc.IsPadicLimit p (Deformation.PLoc.wPartialSum p c) (Deformation.PLoc.wSeries p c) := by p2m_exact_reverting @_root_.P2MW.S_Deformation_PLoc_isPadicLimit_wPartialSum_wSeries_of_eventually_mem_span.solution
