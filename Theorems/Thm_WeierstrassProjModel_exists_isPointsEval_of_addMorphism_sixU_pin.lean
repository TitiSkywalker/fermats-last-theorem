module
public import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_ProjModel_GroupLawVocabulary
public import P2M.Util
public import P2M.Sol.S_WeierstrassProjModel_exists_isPointsEval_of_addMorphism_sixU_pin
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra WeierstrassProjModel
attribute [local instance] MvPolynomial.gradedAlgebra WeierstrassProjModel.kw_pbac_awayAlgebra in

theorem WeierstrassProjModel.exists_isPointsEval_of_addMorphism_sixU_pin
    {R : Type} [CommRing R] (W : WeierstrassCurve R) (hΔ : IsUnit W.Δ)
    (m : pullback (projModelStrCR W.toProjective) (projModelStrCR W.toProjective)
          ⟶ projModelCR W.toProjective)
    (hmpin : ∀ (i j : Fin 3) (l : Fin 3 ⊕ Fin 3),
      kw_lrSixU_locMap W i j l
        ≫ (kwProjPullbackChartIsoCR R W.toProjective i j).inv
        ≫ (kwProjPullbackOpenCoverCR R W.toProjective).f (i, j) ≫ m
      = kw_lrSixU_toE W i j l)
    (G : RelativeGroupLaw R (projModelStrCR W.toProjective))
    (hGmul : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of R))
          (x y : SchemeHomOver t (projModelStrCR W.toProjective)),
          (G.mul t x y).1 = pullback.lift x.1 y.1 (x.2.trans y.2.symm) ≫ m) :
    ∃ ev : ∀ (F : Type) [Field F] [DecidableEq F] [Algebra R F],
          SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap R F))) (projModelStrCR W.toProjective) ≃
            (W.toProjective.baseChange F).toAffine.Point,
        IsPointsEval W.toProjective G ev := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassProjModel_exists_isPointsEval_of_addMorphism_sixU_pin.solution
