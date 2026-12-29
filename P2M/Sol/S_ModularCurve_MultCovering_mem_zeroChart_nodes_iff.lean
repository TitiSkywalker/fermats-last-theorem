module
public import Mathlib
public import Definitions.Def_ModularCurve_MultCoveringCharts
public import Theorems.Thm_ModularCurve_pow_mem_ssJSet_iff_of_perfectField
public import Theorems.Thm_ValuationSubring_isAlgClosed_residueField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_MultCovering_mem_zeroChart_nodes_iff

set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 1600000
set_option autoImplicit false

open AlgebraicCurve IsLocalRing ModularCurve ModularCurve.MultCovering

theorem solution {p : ℕ} [Fact p.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
    [DecidableEq (IsLocalRing.ResidueField ↥A)] [CharP (IsLocalRing.ResidueField ↥A) p] (Γ : ChartCtx p A)
    (x : Place (IsLocalRing.ResidueField ↥A) ↥(modularFunctionFieldC (IsLocalRing.ResidueField ↥A) 1)) :
    x ∈ (zeroChart Γ).nodes ↔
      ∃ a ∈ ssJSet p (IsLocalRing.ResidueField ↥A), charLGeomPlaceOfPoint (IsLocalRing.ResidueField ↥A) (a ^ p) = x := by
  haveI : IsAlgClosed (IsLocalRing.ResidueField ↥A) := ValuationSubring.isAlgClosed_residueField A
  rw [show (zeroChart Γ).nodes = Γ.Wn from rfl,
    ← PlaceSpecialization.LevelOneProlongationPair.chartFst_nodes Γ.R Γ.S₁ Γ.Wn Γ.hWn Γ.supply,
    PlaceSpecialization.LevelOneProlongationPair.mem_chartFst_nodes_iff]
  constructor
  · rintro ⟨b, hb, hbx⟩
    refine ⟨b ^ p, (ModularCurve.pow_mem_ssJSet_iff_of_perfectField p b).mpr hb, ?_⟩
    rw [← pow_mul, ← sq, Γ.supply.pow_sq_eq_self_of_mem b hb]; exact hbx
  · rintro ⟨a, ha, hax⟩
    exact ⟨a ^ p, (ModularCurve.pow_mem_ssJSet_iff_of_perfectField p a).mpr ha, hax⟩
