module
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_ProjModel_GroupLawVocabulary
public import Theorems.Thm_WeierstrassProjModel_kw_bc_baseChangeIso
public import Theorems.Thm_WeierstrassProjModel_exists_thirdLaw_nineCoverage_of_isElliptic_of_isDomain
public import Theorems.Thm_WeierstrassProjModel_exists_perChart_addMorphism_of_thirdLaw_nineCoverage
public import Theorems.Thm_WeierstrassProjModel_exists_addMorphism_of_perChart_addMorphism_pin
public import Theorems.Thm_WeierstrassProjModel_exists_relativeGroupLaw_mul_eq_one_eq_zeroSect_of_addMorphism_sixU_pin
public import Theorems.Thm_WeierstrassProjModel_exists_isPointsEval_of_addMorphism_sixU_pin
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassProjModel_exists_relativeGroupLaw_isPointsEval_of_isElliptic_of_isDomain
attribute [-simp] WeierstrassProjModel.kw_lrThird_substHom_X

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel

attribute [local instance] MvPolynomial.gradedAlgebra WeierstrassProjModel.kw_pbac_awayAlgebra in
set_option maxHeartbeats 3200000 in
theorem solution
    {R : Type} [CommRing R] [IsDomain R] [IsNoetherianRing R]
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

  obtain ⟨u₃, toE₃, hcov₉, hcompat₃⟩ :=
    WeierstrassProjModel.exists_thirdLaw_nineCoverage_of_isElliptic_of_isDomain (R := R) V

  obtain ⟨pcm, hpin⟩ :=
    WeierstrassProjModel.exists_perChart_addMorphism_of_thirdLaw_nineCoverage (R := R) V
      u₃ toE₃ hcov₉ hcompat₃

  obtain ⟨m, hm_over, hm_chart⟩ :=
    WeierstrassProjModel.exists_addMorphism_of_perChart_addMorphism_pin (R := R) V pcm hpin
  have hmpin : ∀ (i j : Fin 3) (l : Fin 3 ⊕ Fin 3),
      kw_lrSixU_locMap V i j l
        ≫ (kwProjPullbackChartIsoCR R V i j).inv
        ≫ (kwProjPullbackOpenCoverCR R V).f (i, j) ≫ m
      = kw_lrSixU_toE V i j l := fun i j l =>
    .trans (congrArg (kw_lrSixU_locMap V i j l ≫ ·)
      ((Iso.inv_comp_eq (kwProjPullbackChartIsoCR R V i j)).mpr
        (hm_chart (i, j)))) (hpin i j l)

  obtain ⟨G, hGmul, -⟩ :=
    WeierstrassProjModel.exists_relativeGroupLaw_mul_eq_one_eq_zeroSect_of_addMorphism_sixU_pin
      (R := R) V m hm_over hmpin

  obtain ⟨ev, hev⟩ :=
    WeierstrassProjModel.exists_isPointsEval_of_addMorphism_sixU_pin (R := R) V hΔ m hmpin G
      (fun t x y => hGmul t x y)
  exact ⟨hbc, G, ev, hev⟩
