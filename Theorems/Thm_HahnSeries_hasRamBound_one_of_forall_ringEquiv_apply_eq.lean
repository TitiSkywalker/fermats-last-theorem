module
public import Mathlib
public import Definitions.Def_HahnSeries_RamificationBound
public import P2M.Util
public import P2M.Sol.S_HahnSeries_hasRamBound_one_of_forall_ringEquiv_apply_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem HahnSeries.hasRamBound_one_of_forall_ringEquiv_apply_eq
    {K : Type*} [Field K] [IsAlgClosed K] [CharZero K] {x : HahnSeries ℚ K}
    (hx : ∀ σ : HahnSeries ℚ K ≃+* HahnSeries ℚ K,
      (∀ z : HahnSeries ℚ K, (σ z).orderTop = z.orderTop) →
      (∀ z : HahnSeries ℚ K, HahnSeries.HasRamBound 1 z → σ z = z) → σ x = x) :
    HahnSeries.HasRamBound 1 x := by p2m_exact_reverting @_root_.P2MW.S_HahnSeries_hasRamBound_one_of_forall_ringEquiv_apply_eq.solution
