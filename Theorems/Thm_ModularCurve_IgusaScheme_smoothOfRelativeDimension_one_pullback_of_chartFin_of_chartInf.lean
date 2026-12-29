module
public import Mathlib
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_ModularCurve_ReductionModL
public import Definitions.Def_ModularCurve_ReductionOfPointsAgreesModL
public import Definitions.Def_ModularCurve_HeckeModule
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_GaloisRep_Flat
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_ModularCurve_FibreModel
public import Definitions.Def_ModularCurve_IgusaScheme
public import P2M.Sol.S_ModularCurve_IgusaScheme_smoothOfRelativeDimension_one_pullback_of_chartFin_of_chartInf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian
  ModularCurve AlgebraicCurve IsLocalRing ModularCurve.IgusaScheme
set_option maxHeartbeats 1600000 in
set_option synthInstance.maxHeartbeats 400000 in

theorem ModularCurve.IgusaScheme.smoothOfRelativeDimension_one_pullback_of_chartFin_of_chartInf
    (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime]
    (k : Type) [Field k] (φ : ↥(GaloisRep.ratLocalizedAt ℓ) →+* k)
    (hFin : SmoothOfRelativeDimension 1
      (pullback.snd
        (Spec.map (CommRingCat.ofHom
          (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgFin N ℓ))))
        (Spec.map (CommRingCat.ofHom φ))))
    (hInf : SmoothOfRelativeDimension 1
      (pullback.snd
        (Spec.map (CommRingCat.ofHom
          (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgInf N ℓ))))
        (Spec.map (CommRingCat.ofHom φ)))) :
    SmoothOfRelativeDimension 1
      (pullback.snd (igusaTo N ℓ) (Spec.map (CommRingCat.ofHom φ))) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_IgusaScheme_smoothOfRelativeDimension_one_pullback_of_chartFin_of_chartInf.solution
