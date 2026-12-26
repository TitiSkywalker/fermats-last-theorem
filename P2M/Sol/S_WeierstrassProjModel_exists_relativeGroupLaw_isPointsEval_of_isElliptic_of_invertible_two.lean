module
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_ProjModel_GroupLawVocabulary
public import Theorems.Thm_WeierstrassProjModel_kw_bc_baseChangeIso
public import Theorems.Thm_WeierstrassProjModel_projModelStrCR_smooth
public import Theorems.Thm_WeierstrassProjModel_kw_hgi_geometricallyIntegral_of_baseChangeIso
public import Theorems.Thm_WeierstrassProjModel_relativeGroupLaw_exists
public import Theorems.Thm_WeierstrassProjModel_kw_a2_exists_isPointsEval_of_addMorphism
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassProjModel_exists_relativeGroupLaw_isPointsEval_of_isElliptic_of_invertible_two

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel

theorem solution
    {R : Type} [CommRing R] [IsDomain R] [IsNoetherianRing R] [Invertible (2 : R)]
    (V : WeierstrassCurve.Projective R) [V.toAffine.IsElliptic] :
    ∃ (hbc : ∀ (K : Type) [Field K] [Algebra R K],
        Nonempty (pullback (projModelStrCR V)
            (Spec.map (CommRingCat.ofHom (algebraMap R K)))
          ≅ projModelCR (V.baseChange K)))
      (G : RelativeGroupLaw R (projModelStrCR V))
      (ev : ∀ (F : Type) [Field F] [DecidableEq F] [Algebra R F],
        SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap R F))) (projModelStrCR V) ≃
          (V.baseChange F).toAffine.Point),
      IsPointsEval V G ev := by

  haveI hE : WeierstrassCurve.IsElliptic (V : WeierstrassCurve R) := ‹V.toAffine.IsElliptic›
  have hΔ : IsUnit (V : WeierstrassCurve R).Δ := hE.isUnit
  have hbc : ∀ (K : Type) [Field K] [Algebra R K],
      Nonempty (pullback (projModelStrCR V)
          (Spec.map (CommRingCat.ofHom (algebraMap R K)))
        ≅ projModelCR (V.baseChange K)) :=
    WeierstrassProjModel.kw_bc_baseChangeIso (R := R) V
  have hsm : Smooth (projModelStrCR V) := WeierstrassProjModel.projModelStrCR_smooth V
  have hgi : GeometricallyIntegral (projModelStrCR V) :=
    WeierstrassProjModel.kw_hgi_geometricallyIntegral_of_baseChangeIso (R := R) V hbc
  obtain ⟨hcov, hcompat, houter, G, hGmul, hGone, -⟩ :=
    WeierstrassProjModel.relativeGroupLaw_exists (R := R) V hsm hgi hΔ
  obtain ⟨ev, hev⟩ :=
    WeierstrassProjModel.kw_a2_exists_isPointsEval_of_addMorphism (R := R) V hΔ hcov hcompat houter G
      (fun t x y => hGmul t x y) (fun t => hGone t)
  exact ⟨hbc, G, ev, hev⟩
