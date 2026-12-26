module
public import Mathlib
public import Definitions.Def_ModularCurve_TwoChartModel
public import Definitions.Def_ModularCurve_X1
public import Definitions.Def_ModularCurve_JOnePGeom
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_SheafOfModules_Monoidal
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Definitions.Def_AlgebraicGeometry_ModulesRigidify
public import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
public import Definitions.Def_ModularCurve_JOnePOpsV2
public import Definitions.Def_ModularCurve_X1HeckeModule
public import Definitions.Def_AlgebraicGeometry_RelSubPicGroup
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Theorems.Thm_AlgebraicGeometry_RelPicard_RepresentsRelSubPic_nonempty_poincare_pullbackAlong_mul_iso
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_RelPicard_RepresentsRelSubPic_existsUnique_addMonoidHom_pts_eq_comp_of_mul_comp

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra GoodReductionJacobian AlgebraicGeometry.SmoothProperCurve"

universe u

theorem solution
    {R : Type u} [CommRing R] {C : Scheme.{u}} {c : C ⟶ Spec (CommRingCat.of R)}
    {ε : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) c}
    {D : RelativePic0Designation R c} (h : RepresentsRelSubPic c ε (algEquivZeroCut c ε) D)
    (J : Type u) [AddCommGroup J]
    (pts : J ≃ SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) D.toBase)
    (hadd : ∀ a b : J, Nonempty
      ((h.poincare.pullbackAlong (pts (a + b))).L ≅
        (h.poincare.pullbackAlong (pts a)).L ⊗ (h.poincare.pullbackAlong (pts b)).L))
    (ψ : SchemeHomOver D.toBase D.toBase)
    (hψmul : ∀ {T : Scheme.{u}} (s : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver s D.toBase),
      NeronModelInfra.schemeHomOverComp ((RepresentsRelSubPic.relativeGroupLaw (P := algEquivZeroGroupCut c ε) h).mul s x y) ψ =
        (RepresentsRelSubPic.relativeGroupLaw (P := algEquivZeroGroupCut c ε) h).mul s
          (NeronModelInfra.schemeHomOverComp x ψ) (NeronModelInfra.schemeHomOverComp y ψ)) :
    ∃! e : J →+ J, ∀ y : J, (pts (e y)).1 = (pts y).1 ≫ ψ.1 := by
  classical
  have hQadd : ∀ a b : J, pts (a + b) = (RepresentsRelSubPic.relativeGroupLaw (P := algEquivZeroGroupCut c ε) h).mul _ (pts a) (pts b) := by
    intro a b
    apply h.ext_of_iso
    obtain ⟨eab⟩ := hadd a b
    obtain ⟨emul⟩ := RepresentsRelSubPic.nonempty_poincare_pullbackAlong_mul_iso (P := algEquivZeroGroupCut c ε) h
      (T := Over.mk (𝟙 (Spec (CommRingCat.of R)))) (schemeHomOverToOverHom (pts a)) (schemeHomOverToOverHom (pts b))
    exact ⟨eab ≪≫ emul.symm⟩
  let e₀ : J → J := fun y => pts.symm (NeronModelInfra.schemeHomOverComp (pts y) ψ)
  have hread : ∀ y : J, pts (e₀ y) = NeronModelInfra.schemeHomOverComp (pts y) ψ := fun y => Equiv.apply_symm_apply _ _
  have hadd' : ∀ a b : J, e₀ (a + b) = e₀ a + e₀ b := by
    intro a b
    apply pts.injective
    rw [hread, hQadd, hψmul, hQadd, hread, hread]
  refine ⟨AddMonoidHom.mk' e₀ hadd', fun y => congrArg Subtype.val (hread y), ?_⟩
  intro e' he'
  ext y
  apply pts.injective
  rw [show pts ((AddMonoidHom.mk' e₀ hadd') y) = pts (e₀ y) from rfl, hread]
  exact Subtype.ext (he' y)
