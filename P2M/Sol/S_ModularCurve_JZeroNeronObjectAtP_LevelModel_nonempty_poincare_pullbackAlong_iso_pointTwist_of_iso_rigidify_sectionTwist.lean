module
public import Mathlib
public import Definitions.Def_ModularCurve_JZeroNeronObjectAtP
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_ValuationSubring_ReduceAt
public import Definitions.Def_ModularCurve_CoeffSemilinearAut
public import Definitions.Def_ModularCurve_PlaceSpecialization
public import Definitions.Def_ModularCurve_GlueData
public import Definitions.Def_ModularCurve_ProlongationTuple
public import Definitions.Def_ModularCurve_DRModelPackageLevel
public import Definitions.Def_ModularCurve_JZeroNeronObjectAtP_LevelModel
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_exists_tensor_inverse
public import Definitions.Def_AlgebraicCurve_Pic0Congr
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Definitions.Def_AlgebraicGeometry_ModulesRigidify
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_AlgebraicCurve_RelCartier
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_nonempty_pullback_foldr_twist_iso
public import P2M.Sol.S_AlgebraicGeometry_Scheme_IdealSheafData_comap_mul
public import P2M.Sol.S_CategoryTheory_MonoidalCategory_nonempty_iso_of_tensor_iso_tensorUnit
public import Theorems.Thm_AlgebraicGeometry_Scheme_IdealSheafData_IsInvertible_pow
public import Theorems.Thm_AlgebraicGeometry_Scheme_IdealSheafData_range_moduleIota_app_and_injective
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_isIso_of_locallySurjective
public import Theorems.Thm_AlgebraicGeometry_RelEffCartierDiv_pullbackAlong_ofPoint
public import Theorems.Thm_AlgebraicGeometry_RelEffCartierDiv_isInvertible_I
public import Theorems.Thm_AlgebraicGeometry_Scheme_IdealSheafData_isInvertible_of_isInvertible_comap
public import Theorems.Thm_AlgebraicGeometry_Scheme_IdealSheafData_IsInvertible_nonempty_module_tensor_invModule_iso
public import Definitions.Def_AlgebraicGeometry_ModulesSectionZeroScheme
public import Theorems.Thm_AlgebraicGeometry_Scheme_IdealSheafData_IsInvertible_isInvertible_invModule
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_nonempty_iso_tensorUnit_of_isLocalRing
public import Definitions.Def_AlgebraicGeometry_ModulesTensorPow
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_isIso_of_isFrameOn_of_iSup_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_JZeroNeronObjectAtP_LevelModel_nonempty_poincare_pullbackAlong_iso_pointTwist_of_iso_rigidify_sectionTwist
attribute [-instance] SheafOfModules.isIso_ihomModelToIhom
attribute [-simp] AlgebraicGeometry.Scheme.Modules.toUnitSection_ofUnitSection AlgebraicGeometry.Scheme.Modules.pullbackSection_def AlgebraicGeometry.Scheme.Modules.ofUnitSection_toUnitSection PresheafOfModules.InternalHom.IsSheafAux.appAt_toPresheafHom SheafOfModules.ihomSectionsEquivFamily_unit AlgebraicGeometry.Scheme.Modules.restrictHomEquivFamily_apply SheafOfModules.ihomEval_unit_app AlgebraicGeometry.Scheme.Modules.ihomEval_zero_right AlgebraicGeometry.Scheme.Modules.ihomEval_zero_left AlgebraicGeometry.Scheme.Modules.homOfFamily_app_apply SheafOfModules.unit_ihomSectionsEquivFamily AlgebraicGeometry.Scheme.Modules.familyOfHom_app AlgebraicGeometry.Scheme.Modules.restrictUnitIso_hom_app_apply AlgebraicGeometry.Scheme.Modules.restrictUnitIso_inv_app_apply AlgebraicGeometry.Scheme.Modules.restrictHomOfFamily_app_apply AlgebraicGeometry.Scheme.Modules.restrictHomEquivFamily_symm_apply

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve AlgebraicCurve IsLocalRing ModularCurve ModularCurve.JZeroNeronObjectAtP ModularCurve.DRLevel"

noncomputable section

namespace TwistBC

section foldr
variable {X : Scheme.{u}} {ι : Type*}

abbrev twistStep (K : ι → X.IdealSheafData) (pos neg : ι → ℕ) (i : ι) (M : X.Modules) : X.Modules :=
  (K i ^ pos i).invModule ⊗ (K i ^ neg i).module ⊗ M

def foldrTwistCongr (K : ι → X.IdealSheafData) (pos neg : ι → ℕ) :
    ∀ (l : List ι) {M M' : X.Modules} (_ : M ≅ M'),
      l.foldr (twistStep K pos neg) M ≅ l.foldr (twistStep K pos neg) M'
  | [], _, _, e => e
  | (i :: l), _, _, e => whiskerLeftIso _ (whiskerLeftIso _ (foldrTwistCongr K pos neg l e))

theorem isInvertible_pow {I : X.IdealSheafData} (hI : I.IsInvertible) : ∀ n : ℕ, (I ^ n).IsInvertible
  | 0 => by
    rw [pow_zero, Scheme.IdealSheafData.one_eq_top]
    exact Scheme.IdealSheafData.isInvertible_top
  | (n + 1) => by
    rw [pow_succ]
    exact (isInvertible_pow hI n).mul hI

theorem isInvertible_foldrTwist (K : ι → X.IdealSheafData) (pos neg : ι → ℕ)
    (hK : ∀ i, (K i).IsInvertible) :
    ∀ (l : List ι) {M : X.Modules} (_ : Scheme.Modules.IsInvertible M),
      Scheme.Modules.IsInvertible (l.foldr (twistStep K pos neg) M)
  | [], _, hM => hM
  | (i :: l), _, hM =>
    (isInvertible_pow (hK i) (pos i)).isInvertible_invModule.tensor
      ((isInvertible_pow (hK i) (neg i)).isInvertible_module.tensor (isInvertible_foldrTwist K pos neg hK l hM))

end foldr

section core
variable {X Y : Scheme.{u}}

theorem nonempty_pullback_foldrTwist_iso (f : X ⟶ Y) {n : ℕ} (K : Fin n → Y.IdealSheafData)
    (K' : Fin n → X.IdealSheafData) (pos neg : Fin n → ℕ)
    (hK : ∀ i, (K i).IsInvertible) (hK' : ∀ i, (K' i).IsInvertible) (hcomap : ∀ i, (K i).comap f = K' i) :
    Nonempty ((Scheme.Modules.pullback f).obj ((List.finRange n).foldr (twistStep K pos neg) (𝟙_ Y.Modules)) ≅
      (List.finRange n).foldr (twistStep K' pos neg) (𝟙_ X.Modules)) := by
  have hKf : ∀ i, ((K i).comap f).IsInvertible := fun i => by rw [hcomap i]; exact hK' i
  have h1inv : ∀ (Z : Scheme.{u}), (1 : Z.IdealSheafData).IsInvertible := fun Z => by
    rw [Scheme.IdealSheafData.one_eq_top]; exact Scheme.IdealSheafData.isInvertible_top
  let C0 : Fin 0 → Y.IdealSheafData := fun _ => ⊤
  let a0 : Fin 0 → ℕ := fun _ => 0
  have hprod : (∏ F, C0 F ^ a0 F) = 1 := Fintype.prod_empty _
  have hprod' : (∏ F, (C0 F).comap f ^ a0 F) = 1 := Fintype.prod_empty _
  obtain ⟨eB⟩ : Nonempty ((∏ F, C0 F ^ a0 F).invModule ⊗ (∏ F, C0 F ^ a0 F).module ≅ 𝟙_ _) := by
    rw [hprod]; exact (h1inv _).nonempty_module_tensor_invModule_iso.2
  obtain ⟨eB'⟩ : Nonempty ((∏ F, (C0 F).comap f ^ a0 F).invModule ⊗ (∏ F, (C0 F).comap f ^ a0 F).module ≅ 𝟙_ _) := by
    rw [hprod']; exact (h1inv _).nonempty_module_tensor_invModule_iso.2
  obtain ⟨e4⟩ := Scheme.Modules.nonempty_pullback_foldr_twist_iso f K pos neg C0 a0 a0 hK
    (fun F => F.elim0) hKf (fun F => F.elim0)
  have hKK : (fun i => (K i).comap f) = K' := funext hcomap
  refine ⟨(Scheme.Modules.pullback f).mapIso (foldrTwistCongr K pos neg _ eB.symm) ≪≫ e4 ≪≫
    foldrTwistCongr _ pos neg _ eB' ≪≫ eqToIso ?_⟩
  rw [← hKK]

end core

section rigid
variable {A : Type u} [CommRing A] [IsLocalRing A] {P : Scheme.{u}}

theorem nonempty_rigidify_iso_self (σ : Spec (CommRingCat.of A) ⟶ P) (q : P ⟶ Spec (CommRingCat.of A))
    {L : P.Modules} (hL : Scheme.Modules.IsInvertible L) :
    Nonempty (Scheme.Modules.rigidify σ q L ≅ L) := by
  obtain ⟨eD⟩ := ((hL.pullback σ).dual).1.nonempty_iso_tensorUnit_of_isLocalRing
  exact ⟨whiskerLeftIso L ((Scheme.Modules.pullback q).mapIso eD ≪≫ Scheme.Modules.pullbackTensorUnitObjIso q) ≪≫ ρ_ L⟩

end rigid

section geom
variable {X₀ X T : Scheme.{u}}

end geom

end TwistBC

set_option maxHeartbeats 6400000 in
set_option synthInstance.maxHeartbeats 1600000 in
theorem solution
    (N₀ p : ℕ) [NeZero N₀] [Fact p.Prime] [NeZero p] (A : ValuationSubring (AlgebraicClosure ℚ))
    (M : JZeroNeronObjectAtP.LevelModel N₀ p A)

    [IsProper (toBase0 N₀ p)] [SmoothOfRelativeDimension 1 (toBase0 N₀ p)]

    {n : ℕ} (σ : Fin n → SchemeHomOver (Spec.map (CommRingCat.ofHom M.ρ)) (toBase0 N₀ p)) (pos neg : Fin n → ℕ)
    (b : SchemeHomOver (Spec.map (CommRingCat.ofHom M.ρ)) M.D₀.toBase)
    (hb : Nonempty ((M.rep.poincare.pullbackAlong b).L ≅
        Scheme.Modules.rigidify (rigSection (toBase0 N₀ p) (Spec.map (CommRingCat.ofHom M.ρ)) M.ε₀)
          (pullback.snd (toBase0 N₀ p) (Spec.map (CommRingCat.ofHom M.ρ)))
          ((List.finRange n).foldr
            (fun i N => ((RelEffCartierDiv.ofPoint (toBase0 N₀ p) (σ i).1 (σ i).2).I ^ (pos i)).invModule ⊗
              ((RelEffCartierDiv.ofPoint (toBase0 N₀ p) (σ i).1 (σ i).2).I ^ (neg i)).module ⊗ N)
            (𝟙_ (pullback (toBase0 N₀ p) (Spec.map (CommRingCat.ofHom M.ρ))).Modules))))

    (x : Fin n → SchemeHomOver (genPt p) (toBase0 N₀ p)) (hx : ∀ i, (x i).1 = barPt A ≫ (σ i).1)
    (bη : SchemeHomOver (genPt p) M.D₀.toBase) (hbη : bη.1 = barPt A ≫ b.1) :
    Nonempty ((M.rep.poincare.pullbackAlong bη).L ≅
      ((List.finRange n).foldr
          (fun i N => ((RelEffCartierDiv.ofPoint (toBase0 N₀ p) (x i).1 (x i).2).I ^ (pos i)).invModule ⊗
            ((RelEffCartierDiv.ofPoint (toBase0 N₀ p) (x i).1 (x i).2).I ^ (neg i)).module ⊗ N)
          (𝟙_ (pullback (toBase0 N₀ p) (genPt p)).Modules))) := by

  let ψ : SchemeHomOver (genPt p) (Spec.map (CommRingCat.ofHom M.ρ)) :=
    ⟨barPt A, by rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, M.hρ]⟩
  have hbψ : bη = postComp b ψ := Subtype.ext hbη

  have hK : ∀ i, (RelEffCartierDiv.ofPoint (toBase0 N₀ p) (σ i).1 (σ i).2).I.IsInvertible := fun i =>
    RelEffCartierDiv.isInvertible_I _
  have hK' : ∀ i, (RelEffCartierDiv.ofPoint (toBase0 N₀ p) (x i).1 (x i).2).I.IsInvertible := fun i =>
    RelEffCartierDiv.isInvertible_I _

  have hcomap : ∀ i, (RelEffCartierDiv.ofPoint (toBase0 N₀ p) (σ i).1 (σ i).2).I.comap (baseChangeSnd (toBase0 N₀ p) ψ) =
      (RelEffCartierDiv.ofPoint (toBase0 N₀ p) (x i).1 (x i).2).I := by
    intro i
    have hxi : x i = ⟨ψ.1 ≫ (σ i).1, by rw [Category.assoc, (σ i).2, ψ.2]⟩ := Subtype.ext (hx i)
    rw [hxi]
    exact congrArg RelEffCartierDiv.I (RelEffCartierDiv.pullbackAlong_ofPoint (toBase0 N₀ p) (σ i).1 (σ i).2 ψ.1 ψ.2)

  have hL := TwistBC.isInvertible_foldrTwist (fun i => (RelEffCartierDiv.ofPoint (toBase0 N₀ p) (σ i).1 (σ i).2).I) pos neg hK
    (List.finRange n) (Scheme.Modules.isInvertible_unit _)
  obtain ⟨erig⟩ := TwistBC.nonempty_rigidify_iso_self (rigSection (toBase0 N₀ p) (Spec.map (CommRingCat.ofHom M.ρ)) M.ε₀)
    (pullback.snd (toBase0 N₀ p) (Spec.map (CommRingCat.ofHom M.ρ))) hL
  obtain ⟨ecore⟩ := TwistBC.nonempty_pullback_foldrTwist_iso (baseChangeSnd (toBase0 N₀ p) ψ)
    (fun i => (RelEffCartierDiv.ofPoint (toBase0 N₀ p) (σ i).1 (σ i).2).I)
    (fun i => (RelEffCartierDiv.ofPoint (toBase0 N₀ p) (x i).1 (x i).2).I) pos neg hK hK' hcomap
  rw [hbψ]
  exact ⟨(M.rep.poincare.pullbackAlongPullbackAlongIso' b ψ).symm ≪≫
    (Scheme.Modules.pullback _).mapIso (hb.some ≪≫ erig) ≪≫ ecore⟩

end

