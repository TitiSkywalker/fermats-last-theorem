module
public import Definitions.Def_ModularCurve_MultCoveringFamily
public import Theorems.Thm_ModularCurve_MultCovering_infChart_residue_goodFamily
public import Theorems.Thm_ModularCurve_ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_MultCovering_infChart_goodFamily_residue_ne_zero

set_option autoImplicit false
set_option Elab.async false
set_option Elab.async true

p2m_open "AlgebraicCurve IsLocalRing ModularCurve P2MW.S_ModularCurve_MultCovering_infChart_goodFamily_residue_ne_zero.ModularCurve ModularCurve.MultCovering P2MW.S_ModularCurve_MultCovering_infChart_goodFamily_residue_ne_zero.ModularCurve.MultCovering"

namespace ModularCurve
p2m_export "ModularCurve" "jqModC modularFunctionFieldC jqModC_mem ratFuncEquivCharLOneC charLGeomPlaceOfPoint transcendental_jqModC MultCovering.infChart_residue_goodFamily ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap"
namespace MultCovering
p2m_export "ModularCurve.MultCovering" "ssPolyBar FamCtx goodFamily jBar mAnnuli ChartCtx infChart chart ssValue ssValue_injective infChart_residue_goodFamily"
namespace FamProj
p2m_open "ModularCurve.MultCovering ModularCurve"

theorem jBar_sub_algebraMap_ne_zero (k : Type) [Field k] [DecidableEq k] (c : k) :
    jBar k - algebraMap k ↥(modularFunctionFieldC k 1) c ≠ 0 := by
  intro h
  have := ord_charLGeomPlaceOfPoint_jqModC_sub_algebraMap k c c
  rw [show ((⟨jqModC k, jqModC_mem k 1⟩ : ↥(modularFunctionFieldC k 1))) = jBar k from rfl, h,
    Place.ord_zero, if_pos rfl] at this
  exact zero_ne_one this

theorem aeval_jBar_injective (k : Type) [Field k] :
    Function.Injective (Polynomial.aeval (R := k) (jBar k)) := by
  have htr : Transcendental k (jBar k) :=
    (transcendental_algebraMap_iff
      (algebraMap (↥(modularFunctionFieldC k 1)) (LaurentSeries k)).injective).mp (transcendental_jqModC k)
  exact transcendental_iff_injective.mp htr

section PerA
variable {p : ℕ} [Fact p.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
  [DecidableEq (IsLocalRing.ResidueField ↥A)] [CharP (IsLocalRing.ResidueField ↥A) p] (Γ : ChartCtx p A)

theorem ssPolyBar_ne_zero : ssPolyBar Γ ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr fun e _ => jBar_sub_algebraMap_ne_zero _ _

end PerA

end ModularCurve.MultCovering.FamProj

open ModularCurve.MultCovering.FamProj

set_option maxHeartbeats 1600000 in
set_option synthInstance.maxHeartbeats 1600000 in
theorem solution (p : ℕ) [Fact p.Prime] (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    [DecidableEq (IsLocalRing.ResidueField ↥A)] [CharP (IsLocalRing.ResidueField ↥A) p] (Γ : ChartCtx p A)
    {r : ℕ} (Φ : FamCtx p r) :
    ∃ hint : ∀ l, goodFamily Φ l ∈ (infChart Γ).integers,
      ∀ l, (infChart Γ).residue ⟨goodFamily Φ l, hint l⟩ ≠ 0 := by
  obtain ⟨hint, h0, P, hP, hli, -⟩ := ModularCurve.MultCovering.infChart_residue_goodFamily p A hA Γ Φ
  refine ⟨hint, fun i => ?_⟩
  rcases Nat.eq_zero_or_pos (i : ℕ) with hi | hi
  · rw [h0 i hi]; exact one_ne_zero
  · rw [(hP i hi).2]
    exact mul_ne_zero (ssPolyBar_ne_zero Γ)
      ((map_ne_zero_iff _ (aeval_jBar_injective (IsLocalRing.ResidueField ↥A))).mpr (hli.ne_zero ⟨i, hi⟩))
