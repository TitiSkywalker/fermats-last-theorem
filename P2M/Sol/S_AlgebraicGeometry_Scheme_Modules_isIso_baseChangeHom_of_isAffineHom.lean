module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_TwoChartCechSectionsOf
public import Definitions.Def_AlgebraicGeometry_ModulesBaseChangeHom
public import Definitions.Def_AlgebraicGeometry_ModulesTildePullback
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_isIso_fromTildeGamma_pushforward_of_locallyTrivial
public import Theorems.Thm_TwoChartCech_Mumford_projective_ker_of_fibre_surjective
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_projective_sections_of_locallyTrivial
public import Theorems.Thm_AlgebraicGeometry_Scheme_TwoAffineOpenCover_flat_sections_of_flat
public import Theorems.Thm_AlgebraicGeometry_Scheme_TwoAffineOpenCover_exists_linearEquiv_sectionsOf_H0
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_exists_linearEquiv_sections_baseChange_of_locallyTrivial
public import Theorems.Thm_AlgebraicGeometry_tilde_pullbackSpecIso_hom_app_top_unit_toOpen
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_iff_of_isPullback
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_forall_exists_isPullback
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isAffineHom
attribute [-simp] TwoChartCech.Mumford.dK_apply TwoChartCech.Mumford.ι0_apply TwoChartCech.Mumford.ι1_apply TwoChartCech.KerCoprod.dK_apply TwoChartCech.KerCoprod.ι1_apply TwoChartCech.KerCoprod.ι0_apply

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isAffineHom.AlgebraicGeometry Opposite TopologicalSpace TensorProduct"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Surjective Scheme.Modules.pushforward Scheme.Modules.pullback tilde.adjunction Scheme.Hom IsAffineOpen.isoSpec_inv_ι isAffine_of_isAffineHom IsAffine moduleSpecΓFunctor IsAffineOpen.SpecMap_appLE_fromSpec Spec Spec.map isIso_fromTildeΓ_iff Scheme.Modules.mapPresheaf_app Scheme pullbackSpecIso Scheme.Modules.fromTildeΓ Flat modulesSpecToSheaf isAffineOpen_top Scheme.Modules.pullbackPushforwardAdjunction tilde.functor Scheme.Opens.ι IsAffineOpen Scheme.Modules Scheme.Opens tilde IsAffineHom Scheme.ΓSpecIso Scheme.Hom.appLE_eq_app Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.specMap Scheme.Modules.baseChangeHom tilde.pullbackSpecIso Scheme.Modules.IsInvertible Scheme.Modules.isIso_baseChangeHom_of_forall_exists_isPullback"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "ringCatSheaf Modules.pushforward Modules.pullback Hom Γ Modules.mapPresheaf_app Modules.fromTildeΓ isoSpec Modules.pullbackPushforwardAdjunction Opens.ι isBasis_affineOpens Modules Opens ΓSpecIso Hom.appLE_eq_app TwoAffineOpenCover TwoAffineOpenCover.specMap Modules.baseChangeHom Modules.IsInvertible Modules.isIso_baseChangeHom_of_forall_exists_isPullback"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "pushforward pullback presheaf Hom mapPresheaf_app fromTildeΓ pullbackPushforwardAdjunction map_smul baseChangeHom unit_app_app_comp_baseChangeHom_app IsInvertible isIso_fromTildeGamma_pushforward_of_locallyTrivial exists_linearEquiv_sections_baseChange_of_locallyTrivial isIso_baseChange_sections_of_isIso_fromTildeGamma isIso_baseChangeHom_of_forall_exists_isPullback"
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"

theorem isIso_of_isIso_moduleSpecΓFunctor_map {A : Type u} [CommRing A]
    {M N : (Spec (CommRingCat.of A)).Modules}
    (hM : IsIso (Scheme.Modules.fromTildeΓ (R := .of A) M)) (hN : IsIso (Scheme.Modules.fromTildeΓ (R := .of A) N))
    (f : M ⟶ N) (hf : IsIso ((moduleSpecΓFunctor (R := .of A)).map f)) : IsIso f := by

  have hnat : (tilde.functor (.of A)).map ((moduleSpecΓFunctor (R := .of A)).map f) ≫
      Scheme.Modules.fromTildeΓ (R := .of A) N = Scheme.Modules.fromTildeΓ (R := .of A) M ≫ f :=
    (tilde.adjunction (R := .of A)).counit.naturality f
  let e : M ≅ N := (@asIso _ _ _ _ _ hM).symm ≪≫ (tilde.functor (.of A)).mapIso (@asIso _ _ _ _ _ hf) ≪≫
    @asIso _ _ _ _ _ hN
  have he : e.hom = f := by
    simp only [e, Iso.trans_hom, Iso.symm_hom, Functor.mapIso_hom, asIso_inv]
    exact (@IsIso.inv_comp_eq _ _ _ _ _ _ hM _ _).mpr hnat
  rw [← he]
  infer_instance

namespace Hom p2m_export "AlgebraicGeometry.Scheme.Modules.Hom" "mapPresheaf app" end Hom
section resM
variable {X : Scheme.{u}} (M : X.Modules)

noncomputable abbrev resM {W W' : X.Opens} (h : W' ≤ W) : Γ(M, W) → Γ(M, W') :=
  fun s => M.presheaf.map (homOfLE h).op s

variable {M}

lemma map_eq_resM {W W' : X.Opens} (i : W' ⟶ W) (s : Γ(M, W)) : M.presheaf.map i.op s = resM M i.le s := by
  rw [Subsingleton.elim i (homOfLE i.le)]

lemma resM_refl {W : X.Opens} (h : W ≤ W) (s : Γ(M, W)) : resM M h s = s := by
  change M.presheaf.map (homOfLE h).op s = s
  rw [Subsingleton.elim (homOfLE h) (𝟙 W), op_id, CategoryTheory.Functor.map_id]
  rfl

end resM

private theorem _root_.Module.Flat.prod_of_flat {R : Type u} [CommRing R] (M N : Type u) [AddCommGroup M] [Module R M]
    [AddCommGroup N] [Module R N] [Module.Flat R M] [Module.Flat R N] : Module.Flat R (M × N) := by
  rw [Module.Flat.iff_rTensor_preserves_injective_linearMap]
  intro P Q _ _ _ _ f hf
  have h1 := Module.Flat.rTensor_preserves_injective_linearMap (M := M) f hf
  have h2 := Module.Flat.rTensor_preserves_injective_linearMap (M := N) f hf
  have hsq : ∀ x, TensorProduct.prodRight R R Q M N (f.rTensor (M × N) x) =
      ((f.rTensor M).prodMap (f.rTensor N)) (TensorProduct.prodRight R R P M N x) := by
    intro x
    induction x using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul p mn => simp [LinearMap.rTensor_tmul, TensorProduct.prodRight_tmul]
    | add x y hx hy => simp only [map_add, hx, hy]
  intro x y hxy
  have h := congrArg (TensorProduct.prodRight R R Q M N) hxy
  rw [hsq, hsq] at h
  have hinj : Function.Injective ((f.rTensor M).prodMap (f.rTensor N)) := h1.prodMap h2
  exact (TensorProduct.prodRight R R P M N).injective (hinj h)

p2m_alias "P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isAffineHom.Module.Flat.prod_of_flat" "Module.Flat.prod_of_flat"

section bridge
variable {A : Type u} [CommRing A] (A' : Type u) [CommRing A'] [Algebra A A']

noncomputable def restrictScalarsSelfEquiv :
    A' ≃ₗ[A'] ((ModuleCat.restrictScalars (CommRingCat.ofHom (algebraMap A A')).hom).obj (ModuleCat.of A' A')) :=
  LinearEquiv.refl A' A'

scoped instance : IsScalarTower A A'
    ((ModuleCat.restrictScalars (CommRingCat.ofHom (algebraMap A A')).hom).obj (ModuleCat.of A' A')) :=
  ⟨fun a a' x => by
    change (a • a') • x = ((algebraMap A A') a) • (a' • x)
    rw [Algebra.smul_def, mul_smul]⟩

noncomputable def extendScalarsAlgebraMapEquiv (N : ModuleCat.{u} A) :
    (A' ⊗[A] N) ≃ₗ[A'] (ModuleCat.extendScalars (CommRingCat.ofHom (algebraMap A A')).hom).obj N :=
  TensorProduct.AlgebraTensorModule.congr (restrictScalarsSelfEquiv (A := A) A') (LinearEquiv.refl A N)

theorem extendScalarsAlgebraMapEquiv_tmul (N : ModuleCat.{u} A) (a' : A') (n : N) :
    extendScalarsAlgebraMapEquiv (A := A) A' N (a' ⊗ₜ n) =
      ((a' : ((ModuleCat.restrictScalars (CommRingCat.ofHom (algebraMap A A')).hom).obj (ModuleCat.of A' A'))) ⊗ₜ[A] n :
        (ModuleCat.extendScalars (CommRingCat.ofHom (algebraMap A A')).hom).obj N) := by
  rfl

end bridge

section main

p2m_open "AlgebraicGeometry.Scheme.TwoAffineOpenCover"

variable {A : Type u} [CommRing A] {X : Scheme.{u}} (π : X ⟶ Spec (.of A))

noncomputable abbrev globalSectionsModule (F : X.Modules) : ModuleCat A :=
  ((modulesSpecToSheaf (R := .of A)).obj ((Scheme.Modules.pushforward π).obj F)).presheaf.obj (op ⊤)

noncomputable def globalSectionsEquiv (F : X.Modules) :
    letI := moduleSectionsOfHom π F ⊤
    globalSectionsModule π F ≃ₗ[A] Γ(F, ⊤) :=
  letI := moduleSectionsOfHom π F ⊤
  { toFun := fun s => (show Γ(F, ⊤) from s)
    invFun := fun s => (show globalSectionsModule π F from s)
    map_add' := fun _ _ => rfl
    map_smul' := fun a s => by
      show (show Γ(X, ⊤) from ((π.app ⊤).hom ((((Spec (CommRingCat.of A)).presheaf.map
          (homOfLE (le_top (a := ⊤))).op).hom) ((Scheme.ΓSpecIso (.of A)).inv.hom a)))) • (show Γ(F, ⊤) from s) =
        ((π.appLE ⊤ ⊤ le_top).hom ((Scheme.ΓSpecIso (.of A)).inv.hom a)) • (show Γ(F, ⊤) from s)
      congr 1
      have h1 : (homOfLE (le_top : (⊤ : (Spec (CommRingCat.of A)).Opens) ≤ ⊤)) = 𝟙 _ :=
        Subsingleton.elim _ _
      have e1 : (Spec (CommRingCat.of A)).presheaf.map (homOfLE (le_top (a := (⊤ : (Spec (CommRingCat.of A)).Opens)))).op = 𝟙 _ := by
        rw [h1, op_id, CategoryTheory.Functor.map_id]
      have e2 : π.appLE ⊤ ⊤ le_top = π.app ⊤ := Scheme.Hom.appLE_eq_app _
      rw [e2, e1]
      rfl
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }

noncomputable abbrev ΓMod (N : (Spec (CommRingCat.of A)).Modules) : ModuleCat A :=
  (moduleSpecΓFunctor (R := .of A)).obj N

variable (A' : Type u) [CommRing A'] [Algebra A A']

noncomputable abbrev φA : CommRingCat.of A ⟶ CommRingCat.of A' := CommRingCat.ofHom (algebraMap A A')

theorem exists_linearEquiv_tensor_ΓMod_pullback (N : (Spec (CommRingCat.of A)).Modules)
    (hN : IsIso (Scheme.Modules.fromTildeΓ (R := .of A) N)) :
    ∃ σ : A' ⊗[A] (ΓMod N) ≃ₗ[A']
        ((moduleSpecΓFunctor (R := .of A')).obj ((pullback (Spec.map (φA (A := A) A'))).obj N)),
      ∀ m : ΓMod N, σ ((1 : A') ⊗ₜ[A] m) =
        ((((pullbackPushforwardAdjunction (Spec.map (φA (A := A) A'))).unit.app N).app ⊤).hom m :) := by
  have hiso := isIso_baseChange_sections_of_isIso_fromTildeGamma (φA (A := A) A') N hN
  let τ := @asIso _ _ _ _ _ hiso
  refine ⟨(extendScalarsAlgebraMapEquiv (A := A) A' (ΓMod N)).trans τ.toLinearEquiv, fun m => ?_⟩
  rw [LinearEquiv.trans_apply, extendScalarsAlgebraMapEquiv_tmul]
  refine Eq.trans (ModuleCat.extendRestrictScalarsAdj_homEquiv_apply τ.hom m).symm ?_
  simp only [τ, asIso_hom, Equiv.apply_symm_apply]
  rfl

set_option maxHeartbeats 3200000 in

theorem isIso_fromTildeΓ_pullback_pushforward (F : X.Modules)
    (hF : IsIso (Scheme.Modules.fromTildeΓ (R := .of A) ((pushforward π).obj F))) :
    IsIso (Scheme.Modules.fromTildeΓ (R := .of A')
      ((pullback (Spec.map (φA (A := A) A'))).obj ((pushforward π).obj F))) := by
  rw [isIso_fromTildeΓ_iff]
  let H : ModuleCat A := ΓMod ((pushforward π).obj F)
  let e1 : tilde H ≅ (pushforward π).obj F := @asIso _ _ _ _ _ hF
  let e2 : (pullback (Spec.map (φA (A := A) A'))).obj (tilde H) ≅
      tilde ((ModuleCat.extendScalars (φA (A := A) A').hom).obj H) := tilde.pullbackSpecIso (φA (A := A) A') H
  refine ⟨(ModuleCat.extendScalars (φA (A := A) A').hom).obj H, ⟨?_⟩⟩
  exact e2.symm ≪≫ (pullback (Spec.map (φA (A := A) A'))).mapIso e1

set_option maxHeartbeats 6400000 in

theorem affine_core [IsAffine X] (F : X.Modules)
    (htriv : ∀ x : X, ∃ (V : X.Opens), x ∈ V ∧
      Nonempty ((Scheme.Modules.pullback V.ι).obj F ≅ SheafOfModules.unit V.toScheme.ringCatSheaf)) :
    IsIso (Scheme.Modules.baseChangeHom
      (Limits.pullback.condition (f := π) (g := Scheme.TwoAffineOpenCover.specMap A A')) F) := by
  set ψ := Scheme.TwoAffineOpenCover.specMap A A' with hψ
  set fA := Limits.pullback.fst π ψ
  set sA := Limits.pullback.snd π ψ
  set FA := (Scheme.Modules.pullback fA).obj F

  let 𝒱 : X.TwoAffineOpenCover :=
    { U0 := ⊤, U1 := ⊤, isAffineOpen_U0 := isAffineOpen_top X, isAffineOpen_U1 := isAffineOpen_top X,
      sup_eq_top := sup_idem _, isAffineOpen_inf := by rw [inf_idem]; exact isAffineOpen_top X }

  have hsrc : IsIso (Scheme.Modules.fromTildeΓ (R := .of A') ((pullback ψ).obj ((pushforward π).obj F))) :=
    isIso_fromTildeΓ_pullback_pushforward π A' F
      (isIso_fromTildeGamma_pushforward_of_locallyTrivial π 𝒱 F htriv)

  have htrivA : ∀ x : (Limits.pullback π ψ : Scheme.{u}), ∃ (V : (Limits.pullback π ψ).Opens), x ∈ V ∧
      Nonempty ((Scheme.Modules.pullback V.ι).obj FA ≅ SheafOfModules.unit V.toScheme.ringCatSheaf) :=
    ((⟨htriv⟩ : Scheme.Modules.IsInvertible F).pullback fA).exists_trivialization
  have htgt : IsIso (Scheme.Modules.fromTildeΓ (R := .of A') ((pushforward sA).obj FA)) :=
    isIso_fromTildeGamma_pushforward_of_locallyTrivial sA (𝒱.pullback π A') FA htrivA

  have key : IsIso ((moduleSpecΓFunctor (R := .of A')).map
      (Scheme.Modules.baseChangeHom (Limits.pullback.condition (f := π) (g := ψ)) F)) := by
    classical
    set β := Scheme.Modules.baseChangeHom (Limits.pullback.condition (f := π) (g := ψ)) F with hβ
    obtain ⟨σ, hσ⟩ := exists_linearEquiv_tensor_ΓMod_pullback A' ((pushforward π).obj F)
      (isIso_fromTildeGamma_pushforward_of_locallyTrivial π 𝒱 F htriv)
    letI := moduleSectionsOfHom π F ⊤
    letI := moduleSectionsOfHom sA FA ⊤
    letI := moduleSectionsOfHom sA FA (fA ⁻¹ᵁ ⊤)

    obtain ⟨e, he⟩ := exists_linearEquiv_sections_baseChange_of_locallyTrivial π F htriv ⊤ (isAffineOpen_top X) A'
    let gX := globalSectionsEquiv π F
    let gP := globalSectionsEquiv sA FA

    let Γβ : ΓMod ((pullback ψ).obj ((pushforward π).obj F)) →ₗ[A'] ΓMod ((pushforward sA).obj FA) :=
      ((moduleSpecΓFunctor (R := .of A')).map β).hom
    let L₁ : A' ⊗[A] (ΓMod ((pushforward π).obj F)) →ₗ[A'] Γ(FA, ⊤) :=
      gP.toLinearMap ∘ₗ Γβ ∘ₗ σ.toLinearMap
    let L₂ : A' ⊗[A] (ΓMod ((pushforward π).obj F)) →ₗ[A'] Γ(FA, fA ⁻¹ᵁ ⊤) :=
      e.toLinearMap ∘ₗ (LinearEquiv.baseChange A A' _ _ gX).toLinearMap
    have hL : ∀ x, (L₁ x : Γ(FA, ⊤)) = (L₂ x : Γ(FA, fA ⁻¹ᵁ ⊤)) := by
      intro x
      induction x using TensorProduct.induction_on with
      | zero => simp only [map_zero]; rfl
      | add x y hx hy => simp only [map_add]; rw [hx, hy]; rfl
      | tmul a' m => ?_
      have hk : (a' ⊗ₜ[A] m : A' ⊗[A] (ΓMod ((pushforward π).obj F))) = a' • ((1 : A') ⊗ₜ[A] m) := by
        rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
      rw [hk, _root_.map_smul, _root_.map_smul]
      congr 1

      have hR : (L₂ ((1 : A') ⊗ₜ[A] m) : Γ(FA, fA ⁻¹ᵁ ⊤)) =
          (((pullbackPushforwardAdjunction fA).unit.app F).app ⊤).hom m := by
        simp only [L₂, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply]
        erw [LinearEquiv.baseChange_tmul]
        rw [he]
        rfl
      have hLft : (L₁ ((1 : A') ⊗ₜ[A] m) : Γ(FA, ⊤)) =
          (((pullbackPushforwardAdjunction fA).unit.app F).app ⊤).hom m := by
        simp only [L₁, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply]
        rw [hσ m]
        have h4 := unit_app_app_comp_baseChangeHom_app π ψ sA fA
          (Limits.pullback.condition (f := π) (g := ψ)) F ⊤
        have h4m := ConcreteCategory.congr_hom h4 m
        simp only [CategoryTheory.comp_apply] at h4m
        have hΓβ : ∀ z, Γβ z = ((β.app ⊤).hom z :) := fun _ => rfl
        change Γβ _ = _
        rw [hΓβ]
        erw [h4m]

        erw [CategoryTheory.comp_apply]
        erw [map_eq_resM]
        change resM FA (le_refl (⊤ : (Limits.pullback π ψ).Opens))
          ((((pullbackPushforwardAdjunction fA).unit.app F).app ⊤).hom m) = _
        rw [resM_refl]
      exact hLft.trans hR.symm

    have h2 : Function.Bijective L₂ := e.bijective.comp (LinearEquiv.baseChange A A' _ _ gX).bijective
    have hΓβ' : ∀ x, Γβ x = gP.symm (L₂ (σ.symm x)) := fun x => by
      have hx := hL (σ.symm x)
      simp only [L₁, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply,
        LinearEquiv.apply_symm_apply] at hx
      rw [← hx, LinearEquiv.symm_apply_apply]
      rfl
    have hbij : Function.Bijective Γβ := by
      have hfun : (Γβ : _ → _) = gP.symm ∘ L₂ ∘ σ.symm := funext hΓβ'
      rw [hfun]
      exact gP.symm.bijective.comp (h2.comp σ.symm.bijective)
    exact (ConcreteCategory.isIso_iff_bijective _).mpr hbij
  exact isIso_of_isIso_moduleSpecΓFunctor_map hsrc htgt _ key

end main

end AlgebraicGeometry.Scheme.Modules
p2m_reactivate "P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isAffineHom.AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isAffineHom.AlgebraicGeometry.Scheme P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isAffineHom.AlgebraicGeometry.Scheme.Modules"
p2m_reactivate "P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isAffineHom.AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isAffineHom.AlgebraicGeometry.Scheme"
p2m_reactivate "P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isAffineHom.AlgebraicGeometry"

open _root_.AlgebraicGeometry.Scheme.Modules _root_.P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isAffineHom.AlgebraicGeometry.Scheme.Modules in
set_option maxHeartbeats 3200000 in
theorem solution
    {X T X' T' : Scheme.{u}} {π : X ⟶ T} {ψ : T' ⟶ T} {π' : X' ⟶ T'} {g' : X' ⟶ X}
    (hcart : IsPullback g' π' π ψ) [IsAffineHom π] (F : X.Modules)
    (htriv : ∀ x : X, ∃ (V : X.Opens), x ∈ V ∧
      Nonempty ((Scheme.Modules.pullback V.ι).obj F ≅ SheafOfModules.unit V.toScheme.ringCatSheaf)) :
    IsIso (Scheme.Modules.baseChangeHom hcart.w F) := by
  refine Scheme.Modules.isIso_baseChangeHom_of_forall_exists_isPullback hcart F ?_
  intro y

  obtain ⟨W, hW, hyW, -⟩ := TopologicalSpace.Opens.isBasis_iff_nbhd.mp T.isBasis_affineOpens
    (show ψ.base y ∈ (⊤ : T.Opens) from trivial)
  obtain ⟨W', hW', hyW', hle⟩ := TopologicalSpace.Opens.isBasis_iff_nbhd.mp T'.isBasis_affineOpens
    (show y ∈ ψ ⁻¹ᵁ W from hyW)
  letI algW : Algebra Γ(T, W) Γ(T', W') := (ψ.appLE W W' hle).hom.toAlgebra
  have hφ : (hW'.isoSpec.symm.hom ≫ Scheme.Opens.ι W') ≫ ψ =
      Scheme.TwoAffineOpenCover.specMap Γ(T, W) Γ(T', W') ≫ hW.isoSpec.symm.hom ≫ Scheme.Opens.ι W := by
    rw [Iso.symm_hom, Iso.symm_hom, IsAffineOpen.isoSpec_inv_ι, IsAffineOpen.isoSpec_inv_ι]
    change _ = Spec.map (CommRingCat.ofHom (ψ.appLE W W' hle).hom) ≫ hW.fromSpec
    rw [CommRingCat.ofHom_hom]
    exact (IsAffineOpen.SpecMap_appLE_fromSpec ψ hW hW' hle).symm

  have hu : IsPullback (Limits.pullback.fst π hW.fromSpec) (Limits.pullback.snd π hW.fromSpec) π
      (hW.isoSpec.symm.hom ≫ Scheme.Opens.ι W) := by
    rw [Iso.symm_hom, IsAffineOpen.isoSpec_inv_ι]
    exact IsPullback.of_hasPullback _ _
  haveI : IsAffineHom (Limits.pullback.snd π hW.fromSpec) := inferInstance
  haveI : IsAffine (Limits.pullback π hW.fromSpec) := isAffine_of_isAffineHom (Limits.pullback.snd π hW.fromSpec)
  refine ⟨W, W', hyW', Spec (CommRingCat.of Γ(T, W)), Spec (CommRingCat.of Γ(T', W')),
    Limits.pullback π hW.fromSpec,
    Limits.pullback (Limits.pullback.snd π hW.fromSpec) (Scheme.TwoAffineOpenCover.specMap Γ(T, W) Γ(T', W')),
    hW.isoSpec.symm, hW'.isoSpec.symm, Scheme.TwoAffineOpenCover.specMap Γ(T, W) Γ(T', W'), hφ,
    Limits.pullback.snd π hW.fromSpec, Limits.pullback.fst π hW.fromSpec, hu,
    Limits.pullback.snd _ _, Limits.pullback.fst _ _, IsPullback.of_hasPullback _ _, ?_⟩
  exact affine_core (Limits.pullback.snd π hW.fromSpec) Γ(T', W')
    ((Scheme.Modules.pullback (Limits.pullback.fst π hW.fromSpec)).obj F)
    (((⟨htriv⟩ : Scheme.Modules.IsInvertible F).pullback (Limits.pullback.fst π hW.fromSpec)).exists_trivialization)
