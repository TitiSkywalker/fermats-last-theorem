module
public import Mathlib
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_HahnSeries_RamificationBound
public import P2M.Util
public import P2M.Sol.S_HahnSeries_mem_puiseuxRamSubfield_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem HahnSeries.mem_puiseuxRamSubfield_iff {K : Type*} [Field K] {e : ℕ} (he : 0 < e)
    {y : HahnSeries ℚ K} :
    y ∈ HahnSeries.puiseuxRamSubfield K he ↔ HahnSeries.HasRamBound e y := by p2m_exact_reverting @_root_.P2MW.S_HahnSeries_mem_puiseuxRamSubfield_iff.solution
