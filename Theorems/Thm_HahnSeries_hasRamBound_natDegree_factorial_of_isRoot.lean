module
public import Mathlib
public import Definitions.Def_HahnSeries_RamificationBound
public import P2M.Util
public import P2M.Sol.S_HahnSeries_hasRamBound_natDegree_factorial_of_isRoot
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem HahnSeries.hasRamBound_natDegree_factorial_of_isRoot
    {K : Type*} [Field K] [IsAlgClosed K] [CharZero K]
    {p : Polynomial (HahnSeries ℚ K)} (hp : p ≠ 0)
    (hcoeff : ∀ i : ℕ, HahnSeries.HasRamBound 1 (p.coeff i))
    {y : HahnSeries ℚ K} (hy : p.IsRoot y) :
    HahnSeries.HasRamBound p.natDegree.factorial y := by p2m_exact_reverting @_root_.P2MW.S_HahnSeries_hasRamBound_natDegree_factorial_of_isRoot.solution
