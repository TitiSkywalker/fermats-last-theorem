module
public import Theorems.Thm_ModularCurve_IgusaScheme_nonempty_algHom_chartAlgInf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_IgusaScheme_nonempty_schemeHomOver_id_igusaTo
attribute [-simp] ModularCurve.qInftyPlaceBar_toValuationSubring ModularCurve.qSeriesBar_zero ModularCurve.qSeriesBar_add ModularCurve.cuspInftyFull_toValuationSubring ModularCurve.qInftyPlaceRat_toValuationSubring ModularCurve.qSeriesBar_mul ModularCurve.qSeriesBar_div ModularCurve.qSeriesBar_eq_zero_iff ModularCurve.coe_uniformizerBar ModularCurve.qSeriesBar_pow ModularCurve.cuspInfty_toValuationSubring ModularCurve.qSeriesBar_one ModularCurve.qSeriesBar_inv ModularCurve.qSeriesBar_sub ModularCurve.qSeriesBar_neg

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian ModularCurve AlgebraicCurve IsLocalRing ModularCurve.IgusaScheme

set_option maxHeartbeats 6400000 in
set_option synthInstance.maxHeartbeats 1600000 in
theorem solution
    (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime] :
    Nonempty (SchemeHomOver (𝟙 (Spec (CommRingCat.of ↥(GaloisRep.ratLocalizedAt ℓ))))
      (igusaTo N ℓ)) := by
  obtain ⟨cuspHom⟩ := ModularCurve.IgusaScheme.nonempty_algHom_chartAlgInf N ℓ
  have hcomp : cuspHom.toRingHom.comp
      (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgInf N ℓ)) =
      RingHom.id ↥(GaloisRep.ratLocalizedAt ℓ) := by
    ext x
    simpa using cuspHom.commutes x
  refine ⟨⟨Spec.map (CommRingCat.ofHom cuspHom.toRingHom) ≫ ιInf N ℓ, ?_⟩⟩
  rw [Category.assoc, ιInf_igusaTo, ← Spec.map_comp, ← CommRingCat.ofHom_comp, hcomp]
  simp
