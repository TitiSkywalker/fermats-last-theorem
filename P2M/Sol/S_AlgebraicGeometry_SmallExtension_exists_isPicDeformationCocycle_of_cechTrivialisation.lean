module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverComap
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCochainPullback
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_CechPicardObstruction
public import Definitions.Def_AlgebraicGeometry_ModulesPullbackLocalSection
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_pullbackComp_hom_app_comp_pullbackUnitIso_hom
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_pullbackUnitIso_conj_app_top_one_eq_appTop
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_CechTrivialisation_isUnit_transition_and_transition_face_mul_eq
public import Theorems.Thm_AlgebraicGeometry_IsPullback_surjective_app_and_ker_app_eq_map_ker_of_isAffineOpen
public import Theorems.Thm_AlgebraicGeometry_SmallExtension_IsFibreReading_eq_of_isFibreReading_of_flat
public import Theorems.Thm_AlgebraicGeometry_SmallExtension_isFibreReading_zero_add_mul_neg_restrict_and_exists_isFibreReading
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_CechTrivialisation_comap_transition
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.AlgebraicGeometry Opposite TopologicalSpace"

universe u

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Surjective Scheme.Modules.pullback Scheme.Hom Scheme.Modules.Hom.comp_app Scheme.Modules.Hom Spec Spec.map Scheme IsAffineOpen.iInf Scheme.Modules.Hom.id_app Scheme.Modules.Hom.app Scheme.Hom.appTop Scheme.Opens.topIso_hom Scheme.Hom.naturality Flat Scheme.homOfLE_homOfLE IsSeparated Scheme.homOfLE_app IsAffineOpen Scheme.Modules Scheme.Opens Scheme.Hom.appLE_map IsAffineHom Scheme.ΓSpecIso OModulePresheaf OModulePresheaf.d_apply OModulePresheaf.unit Scheme.TwoAffineOpenCover Scheme.Modules.CechTrivialisation SmallExtension.IsFibreReading Scheme.Modules.homEquiv_symm_app_pullbackLocalSection Scheme.Modules.pullbackComp_hom_app_comp_pullbackUnitIso_hom Scheme.Modules.CechTrivialisation.isUnit_transition_and_transition_face_mul_eq IsPullback.surjective_app_and_ker_app_eq_map_ker_of_isAffineOpen SmallExtension.IsFibreReading.eq_of_isFibreReading_of_flat SmallExtension.isFibreReading_zero_add_mul_neg_restrict_and_exists_isFibreReading Scheme.Modules.CechTrivialisation.comap_transition"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "ringCatSheaf Modules.pullback Hom.id_app Hom Γ Modules.Hom.comp_app Hom.app topIso_hom Modules.Hom topIso Modules.Hom.id_app Modules.Hom.app Hom.appTop Opens.topIso_hom Hom.naturality homOfLE_homOfLE Hom.comp_app homOfLE_app Modules Opens residue homOfLE_ι Hom.appLE_map restrict PresheafOfModules ΓSpecIso OrderedAffineCover TwoAffineOpenCover Modules.CechTrivialisation Modules.homEquiv_symm_app_pullbackLocalSection Modules.pullbackComp_hom_app_comp_pullbackUnitIso_hom Modules.CechTrivialisation.isUnit_transition_and_transition_face_mul_eq Modules.CechTrivialisation.comap_transition"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "hom_ext pullback presheaf Hom.comp_app Hom pseudofunctor_associativity Hom.id_app Hom.app pullbackCongr pullbackPushforwardAdjunction restrict map_smul pullbackComp pullbackUnitIso unitAutSection CechTrivialisation CechTrivialisation.restrict pullbackLocalSection pullbackLocalSection_app homEquiv_symm_app_pullbackLocalSection pullbackComp_hom_app_comp_pullbackUnitIso_hom CechTrivialisation.isUnit_transition_and_transition_face_mul_eq CechTrivialisation.comap_transition"
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"

variable {Y : Scheme.{u}}

noncomputable def uapp (W : Y.Opens)
    (e : SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf)
    (x : (W : Scheme.{u}).presheaf.obj (op ⊤)) : (W : Scheme.{u}).presheaf.obj (op ⊤) :=
  (e.hom.val.app (op ⊤)).hom x

theorem unitAutSection_eq (W : Y.Opens)
    (e : SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf) :
    unitAutSection W e = W.topIso.hom.hom (uapp W e 1) := rfl

theorem uapp_mul (W : Y.Opens)
    (e : SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf)
    (x y : (W : Scheme.{u}).presheaf.obj (op ⊤)) : uapp W e (x * y) = x * uapp W e y :=
  ((e.hom.val.app (op ⊤)).hom).map_smul (show ((W : Scheme.{u}).ringCatSheaf.val.obj (op ⊤)) from x) y

theorem uapp_trans (W : Y.Opens)
    (e e' : SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf)
    (x : (W : Scheme.{u}).presheaf.obj (op ⊤)) : uapp W (e ≪≫ e') x = uapp W e' (uapp W e x) := by
  simp only [uapp, Iso.trans_hom, SheafOfModules.comp_val]
  rfl

theorem uapp_refl (W : Y.Opens) (x : (W : Scheme.{u}).presheaf.obj (op ⊤)) : uapp W (Iso.refl _) x = x := by
  simp only [uapp, Iso.refl_hom, SheafOfModules.id_val, PresheafOfModules.id_app]
  rfl

theorem unitAutSection_trans (W : Y.Opens)
    (e e' : SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf) :
    unitAutSection W (e ≪≫ e') = unitAutSection W e * unitAutSection W e' := by
  rw [unitAutSection_eq, unitAutSection_eq, unitAutSection_eq, ← map_mul, uapp_trans, ← uapp_mul, mul_one]

theorem unitAutSection_refl (W : Y.Opens) :
    unitAutSection W (Iso.refl _) = 1 := by
  rw [unitAutSection_eq, uapp_refl, map_one]

theorem unitAutSection_symm_mul (W : Y.Opens)
    (e : SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf) :
    unitAutSection W e.symm * unitAutSection W e = 1 := by
  rw [← unitAutSection_trans, Iso.symm_self_id, unitAutSection_refl]

theorem unitAutSection_mul_symm (W : Y.Opens)
    (e : SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf) :
    unitAutSection W e * unitAutSection W e.symm = 1 := by
  rw [← unitAutSection_trans, Iso.self_symm_id, unitAutSection_refl]

theorem isUnit_unitAutSection (W : Y.Opens)
    (e : SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf) :
    IsUnit (unitAutSection W e) :=
  ⟨⟨_, _, unitAutSection_mul_symm W e, unitAutSection_symm_mul W e⟩, rfl⟩

end AlgebraicGeometry.Scheme.Modules

namespace PV1TL

section coh

p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.AlgebraicGeometry.Scheme.Modules"

variable {T' T A' : Scheme.{u}}

lemma congr_unit {f f' : T' ⟶ T} (H : f = f') :
    (pullbackCongr H).hom.app (SheafOfModules.unit T.ringCatSheaf) ≫ (pullbackUnitIso f').hom =
      (pullbackUnitIso f).hom := by
  subst H; simp [pullbackCongr]

lemma congr_nat {f f' : T' ⟶ T} (H : f = f') {M N : T.Modules} (φ : M ⟶ N) :
    (pullbackCongr H).hom.app M ≫ (Scheme.Modules.pullback f').map φ =
      (Scheme.Modules.pullback f).map φ ≫ (pullbackCongr H).hom.app N := by
  subst H; simp

end coh

end PV1TL

namespace PV1TL
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.AlgebraicGeometry.Scheme.Modules"

section conj
variable {X Z : Scheme.{u}} (φ : X ⟶ Z)

def toU (U : Z.Opens) (g : Z.presheaf.obj (op U)) :
    Γ((SheafOfModules.unit Z.ringCatSheaf : Z.Modules), U) := g

theorem pullbackUnitIso_hom_app_pls (U : Z.Opens) (g : Z.presheaf.obj (op U)) :
    (pullbackUnitIso φ).hom.app (φ ⁻¹ᵁ U) (pullbackLocalSection φ (toU U g)) =
      toU (φ ⁻¹ᵁ U) ((φ.app U).hom g) := by
  have h1 : (pullbackUnitIso φ).hom =
      ((pullbackPushforwardAdjunction φ).homEquiv _ _).symm
        (SheafOfModules.unitToPushforwardObjUnit φ.toRingCatSheafHom) := rfl
  rw [h1, Scheme.Modules.homEquiv_symm_app_pullbackLocalSection]
  rfl

theorem pullbackUnitIso_inv_app_one (U : Z.Opens) :
    (pullbackUnitIso φ).inv.app (φ ⁻¹ᵁ U) (toU (φ ⁻¹ᵁ U) 1) = pullbackLocalSection φ (toU U 1) := by
  have h := pullbackUnitIso_hom_app_pls φ U 1
  rw [map_one] at h
  rw [← h, ← CategoryTheory.comp_apply, ← Scheme.Modules.Hom.comp_app, Iso.hom_inv_id, Scheme.Modules.Hom.id_app,
    CategoryTheory.id_apply]

end conj

variable {Y : Scheme.{u}}

noncomputable def uASm (W : Y.Opens)
    (E : @Iso ((W : Scheme.{u}).Modules) _ (SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf)
      (SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf)) : Γ(Y, W) :=
  unitAutSection W E

section uasMod
variable (W : Y.Opens)
  (E E' : @Iso ((W : Scheme.{u}).Modules) _ (SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf)
    (SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf))

theorem uASm_trans : uASm W (E ≪≫ E') = uASm W E * uASm W E' := unitAutSection_trans W E E'

theorem isUnit_uASm : IsUnit (uASm W E) := isUnit_unitAutSection W E

theorem uASm_eq : uASm W E = W.topIso.hom.hom (uapp W E 1) := rfl

end uasMod

lemma presheaf_comp_apply_eq {U V V' W : Y.Opens} (f : V ⟶ U) (g : W ⟶ V) (f' : V' ⟶ U) (g' : W ⟶ V')
    (x : Y.presheaf.obj (op U)) :
    (Y.presheaf.map f.op ≫ Y.presheaf.map g.op).hom x = (Y.presheaf.map f'.op ≫ Y.presheaf.map g'.op).hom x := by
  rw [← Functor.map_comp, ← Functor.map_comp, ← op_comp, ← op_comp, Subsingleton.elim (g ≫ f) (g' ≫ f')]

theorem unitAutSection_conj {W W' : Y.Opens} (h' : W' ≤ W)
    (E : @Iso ((W : Scheme.{u}).Modules) _ (SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf)
      (SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf)) :
    uASm W' ((pullbackUnitIso (Y.homOfLE h')).symm ≪≫
        (Scheme.Modules.pullback (Y.homOfLE h')).mapIso E ≪≫ pullbackUnitIso (Y.homOfLE h')) =
      (Y.presheaf.map (homOfLE h').op).hom (uASm W E) := by

  have step : uapp W' (show @Iso ((W' : Scheme.{u}).Modules) _ _ _ from
      (pullbackUnitIso (Y.homOfLE h')).symm ≪≫
      (Scheme.Modules.pullback (Y.homOfLE h')).mapIso E ≪≫ pullbackUnitIso (Y.homOfLE h')) 1 =
      ((Y.homOfLE h').appTop).hom (uapp W E 1) := by
    change ((pullbackUnitIso (Y.homOfLE h')).inv ≫ (Scheme.Modules.pullback (Y.homOfLE h')).map E.hom ≫
        (pullbackUnitIso (Y.homOfLE h')).hom).app ((Y.homOfLE h') ⁻¹ᵁ ⊤) (toU ((Y.homOfLE h') ⁻¹ᵁ ⊤) 1) =
      toU ((Y.homOfLE h') ⁻¹ᵁ ⊤) (((Y.homOfLE h').app ⊤).hom (Scheme.Modules.Hom.app E.hom ⊤ (toU ⊤ 1)))
    rw [Scheme.Modules.Hom.comp_app, Scheme.Modules.Hom.comp_app, CategoryTheory.comp_apply,
      CategoryTheory.comp_apply, pullbackUnitIso_inv_app_one, ← pullbackLocalSection_app]
    exact pullbackUnitIso_hom_app_pls (Y.homOfLE h') ⊤ _
  rw [uASm_eq, uASm_eq, step]

  simp only [Scheme.homOfLE_app, Scheme.Opens.topIso_hom, ← CategoryTheory.comp_apply]
  exact presheaf_comp_apply_eq _ _ _ _ _

end PV1TL

namespace PV1TL
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.AlgebraicGeometry.Scheme.Modules"

section G
variable {Y V B : Scheme.{u}} (𝓜 : Y.Modules)

end G

end PV1TL

namespace PV1TL
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.AlgebraicGeometry.Scheme.Modules"

section isoAlgebra
variable {C D : Type*} [Category C] [Category D] (F : C ⥤ D)

lemma symm_trans_trans_symm_trans {M I : C} (Ra Rb Rc : M ≅ I) :
    (Ra.symm ≪≫ Rb) ≪≫ (Rb.symm ≪≫ Rc) = Ra.symm ≪≫ Rc := by
  simp

end isoAlgebra

variable {Y : Scheme.{u}}

variable {𝒱 : Y.OrderedAffineCover} {𝓜 : Y.Modules} (τ : CechTrivialisation 𝒱 𝓜)

noncomputable def θ (W : Y.Opens) (a b : 𝒱.ι) (ha : W ≤ 𝒱.U a) (hb : W ≤ 𝒱.U b) : Γ(Y, W) :=
  uASm W ((τ.restrict ha).symm ≪≫ τ.restrict hb)

theorem transition_eq_θ (s : 𝒱.Idx 1) :
    τ.transition s = θ τ (𝒱.inter s) (s.1 0) (s.1 1) (𝒱.inter_le s 0) (𝒱.inter_le s 1) := rfl

end PV1TL

namespace PV1TLC4
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.PV1TL"

section generic
variable {Y Y' : Scheme.{u}} (𝓜 : Y.Modules) (h : Y' ⟶ Y)

end generic

end PV1TLC4

namespace PV1D1
p2m_open "AlgebraicGeometry.Scheme.TwoAffineOpenCover"

lemma presheaf_map_op_apply_eq {Y : Scheme.{u}} {U V : Y.Opens} (f g : U ⟶ V) (x : Y.presheaf.obj (op V)) :
    (Y.presheaf.map f.op).hom x = (Y.presheaf.map g.op).hom x := by
  rw [Subsingleton.elim f g]

lemma presheaf_map_map {Y : Scheme.{u}} {U V W : Y.Opens} (h₁ : W ≤ V) (h₂ : V ≤ U) (x : Y.presheaf.obj (op U)) :
    (Y.presheaf.map (homOfLE h₁).op).hom ((Y.presheaf.map (homOfLE h₂).op).hom x) =
      (Y.presheaf.map (homOfLE (h₁.trans h₂)).op).hom x := by
  rw [← CategoryTheory.comp_apply, ← Functor.map_comp, ← op_comp]
  exact presheaf_map_op_apply_eq _ _ _

lemma presheaf_map_map_self {Y : Scheme.{u}} {U V : Y.Opens} (h₁ : U ≤ V) (h₂ : V ≤ U) (x : Y.presheaf.obj (op U)) :
    (Y.presheaf.map (homOfLE h₁).op).hom ((Y.presheaf.map (homOfLE h₂).op).hom x) = x := by
  rw [← CategoryTheory.comp_apply, ← Functor.map_comp, ← op_comp, Subsingleton.elim (homOfLE h₁ ≫ homOfLE h₂) (𝟙 _),
    op_id, CategoryTheory.Functor.map_id]
  rfl

lemma app_res {X Y : Scheme.{u}} (g : X ⟶ Y) {U V : Y.Opens} (h : V ≤ U) (x : Y.presheaf.obj (op U)) :
    (g.app V).hom ((Y.presheaf.map (homOfLE h).op).hom x) =
      (X.presheaf.map (homOfLE (g.preimage_mono h : g ⁻¹ᵁ V ≤ g ⁻¹ᵁ U)).op).hom ((g.app U).hom x) := by
  have e := congrArg (fun φ => φ.hom x) (Scheme.Hom.naturality g (U := V) (U' := U) (homOfLE h).op)
  simp only at e
  exact e.trans (presheaf_map_op_apply_eq _ _ _)

lemma res_congr {X : Scheme.{u}} {I : Type*} (O : I → X.Opens) (u : ∀ s, X.presheaf.obj (op (O s))) {s s' : I}
    (e : s = s') {W : X.Opens} (h : W ≤ O s) (h' : W ≤ O s') :
    (X.presheaf.map (homOfLE h).op).hom (u s) = (X.presheaf.map (homOfLE h').op).hom (u s') := by
  subst e; rfl

end PV1D1

namespace PV1D1
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.PV1TL"

section disc
variable {Y : Scheme.{u}} {𝒱 : Y.OrderedAffineCover} {N : Y.Modules} (σ : CechTrivialisation 𝒱 N)
  (ψ : N ≅ SheafOfModules.unit Y.ringCatSheaf)

noncomputable def ΨW (W : Y.Opens) :
    (Scheme.Modules.pullback W.ι).obj N ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf :=
  (Scheme.Modules.pullback W.ι).mapIso ψ ≪≫ pullbackUnitIso W.ι

noncomputable def disc (a : 𝒱.ι) : Γ(Y, 𝒱.U a) := uASm (𝒱.U a) ((σ a).symm ≪≫ ΨW ψ (𝒱.U a))

theorem isUnit_disc (a : 𝒱.ι) : IsUnit (disc σ ψ a) := isUnit_uASm _ _

theorem disc_res_iso {a : 𝒱.ι} {W : Y.Opens} (hW : W ≤ 𝒱.U a) :
    (pullbackUnitIso (Y.homOfLE hW)).symm ≪≫
        (Scheme.Modules.pullback (Y.homOfLE hW)).mapIso ((σ a).symm ≪≫ ΨW ψ (𝒱.U a)) ≪≫
          pullbackUnitIso (Y.homOfLE hW) =
      (σ.restrict hW).symm ≪≫ ΨW ψ W := by
  have nat := (pullbackComp (Y.homOfLE hW) (𝒱.U a).ι).hom.naturality ψ.hom
  simp only [Functor.comp_map] at nat
  have u57 := Scheme.Modules.pullbackComp_hom_app_comp_pullbackUnitIso_hom (Y.homOfLE hW) (𝒱.U a).ι
  have cn := congr_nat (Y.homOfLE_ι hW) ψ.hom
  have cu := congr_unit (Y.homOfLE_ι hW)
  apply Iso.ext
  simp only [Iso.trans_hom, Iso.symm_hom, Iso.trans_inv, Iso.symm_inv, Functor.mapIso_hom, Functor.mapIso_inv,
    Functor.map_comp, ΨW, CechTrivialisation.restrict, Iso.app_hom, Category.assoc]
  erw [← u57]
  erw [reassoc_of% nat]
  congr 3
  rw [← cu, ← Category.assoc, ← cn, Category.assoc]

theorem disc_res {a : 𝒱.ι} {W : Y.Opens} (hW : W ≤ 𝒱.U a) :
    (Y.presheaf.map (homOfLE hW).op).hom (disc σ ψ a) = uASm W ((σ.restrict hW).symm ≪≫ ΨW ψ W) := by
  rw [disc, ← unitAutSection_conj hW, disc_res_iso]

theorem transition_mul_disc_res (s : 𝒱.Idx 1) :
    σ.transition s * (Y.presheaf.map (homOfLE (𝒱.inter_le s 1)).op).hom (disc σ ψ (s.1 1)) =
      (Y.presheaf.map (homOfLE (𝒱.inter_le s 0)).op).hom (disc σ ψ (s.1 0)) := by
  rw [disc_res, disc_res, transition_eq_θ, θ, ← uASm_trans, symm_trans_trans_symm_trans]

end disc

lemma tri {R : Type*} [CommRing R] (Uab Ubc Uac Ea' Eb Eb' Ec : R)
    (hcoc : Uab * Ubc = Uac) (hb : Eb * Eb' = 1)
    (h02 : (Uab * Ea' * Eb - 1) * (Ubc * Eb' * Ec - 1) = 0) :
    (Ubc * Eb' * Ec - 1) - (Uac * Ea' * Ec - 1) + (Uab * Ea' * Eb - 1) = 0 := by
  linear_combination (-1 : R) * h02 + (Uab * Ubc * Ea' * Ec) * hb + (Ea' * Ec) * hcoc

lemma exists_lift_unit {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) (hφ : Function.Surjective φ)
    (hker : ∀ x y : A, φ x = 0 → φ y = 0 → x * y = 0) (t : B) (ht : IsUnit t) :
    ∃ ab : A × A, φ ab.1 = t ∧ ab.1 * ab.2 = 1 := by
  obtain ⟨a, ha⟩ := hφ t
  obtain ⟨b, hb⟩ := hφ (↑ht.unit⁻¹ : B)
  have he : φ (a * b - 1) = 0 := by
    rw [map_sub, map_mul, map_one, ha, hb, IsUnit.mul_val_inv, sub_self]
  refine ⟨⟨a, b * (2 - a * b)⟩, ha, ?_⟩
  have h2 := hker _ _ he he
  linear_combination (-1 : A) * h2

end PV1D1

namespace PV1D1
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_of_cechTrivialisation.PV1TL IsLocalRing AlgebraicGeometry.SmallExtension AlgebraicGeometry.Scheme.TwoAffineOpenCover"

theorem main
    {B₁ B₀ : Type u} [CommRing B₁] [IsLocalRing B₁] [CommRing B₀]
    (π : B₁ →+* B₀) (hπ : Function.Surjective π)
    (hsmall : RingHom.ker π * maximalIdeal B₁ = ⊥) (hI : RingHom.ker π ≤ maximalIdeal B₁)
    (V : Type u) [AddCommGroup V] [Module (ResidueField B₁) V] [Module.Finite (ResidueField B₁) V]
    [Module B₁ V] [IsScalarTower B₁ (ResidueField B₁) V]
    (ι : V →ₗ[B₁] B₁) (hι : Function.Injective ι)
    (hιI : LinearMap.range ι = Submodule.restrictScalars B₁ (RingHom.ker π))
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of B₁)) [IsSeparated f] [Flat f]
    {X₀ : Scheme.{u}} (f₀ : X₀ ⟶ Spec (CommRingCat.of B₀)) (g : X₀ ⟶ X) [IsAffineHom g]
    (hg : IsPullback g f₀ f (Spec.map (CommRingCat.ofHom π)))
    {Xk : Scheme.{u}} (fk : Xk ⟶ Spec (CommRingCat.of (ResidueField B₁))) (i : Xk ⟶ X) [IsAffineHom i]
    (hi : IsPullback i fk f (Spec.map (CommRingCat.ofHom (residue B₁))))
    (𝒰 : X.OrderedAffineCover)
    (M : X.Modules) (τ : Scheme.Modules.CechTrivialisation 𝒰 M)
    (φ₀ : (Scheme.Modules.pullback g).obj M ≅ SheafOfModules.unit X₀.ringCatSheaf) :
    ∃ w : Module.Dual (ResidueField B₁) V →ₗ[ResidueField B₁] (OModulePresheaf.unit fk).cochain (𝒰.comap i) 1,
      IsPicDeformationCocycle V ι f fk i g 𝒰 M φ₀ w ∧
      ∀ ξ : Module.Dual (ResidueField B₁) V, (OModulePresheaf.unit fk).d (𝒰.comap i) 1 (w ξ) = 0 := by
  classical
  obtain ⟨-, hcoc⟩ :=
    AlgebraicGeometry.Scheme.Modules.CechTrivialisation.isUnit_transition_and_transition_face_mul_eq 𝒰 M τ

  haveI hdiag : IsAffineHom (pullback.diagonal (terminal.from X)) := by
    have e : terminal.from X = f ≫ terminal.from _ := terminal.hom_ext _ _
    rw [e]; infer_instance
  have haff : ∀ {n : ℕ} (s : 𝒰.Idx n), IsAffineOpen (𝒰.inter s) := fun s =>
    IsAffineOpen.iInf fun j => 𝒰.isAffineOpen _

  have hJJ0 : RingHom.ker π * RingHom.ker π = ⊥ :=
    le_bot_iff.mp ((Ideal.mul_mono_right hI).trans hsmall.le)
  have hnil : IsNilpotent (RingHom.ker π) := ⟨2, by rw [pow_two]; exact hJJ0⟩

  have H2 := fun (U : X.Opens) (hU : IsAffineOpen U) =>
    AlgebraicGeometry.IsPullback.surjective_app_and_ker_app_eq_map_ker_of_isAffineOpen π hπ hnil f f₀ g hg U hU
  have hker0 : ∀ (U : X.Opens), IsAffineOpen U → ∀ x y : Γ(X, U),
      (g.app U).hom x = 0 → (g.app U).hom y = 0 → x * y = 0 := by
    intro U hU x y hx hy
    letI := algebraOfHom f U
    have hx' : x ∈ (RingHom.ker π).map (algebraMap B₁ Γ(X, U)) := by rw [← (H2 U hU).2]; exact hx
    have hy' : y ∈ (RingHom.ker π).map (algebraMap B₁ Γ(X, U)) := by rw [← (H2 U hU).2]; exact hy
    have hxy := Ideal.mul_mem_mul hx' hy'
    rwa [← Ideal.map_mul, hJJ0, Ideal.map_bot, Ideal.mem_bot] at hxy

  let d : ∀ a : 𝒰.ι, Γ(X₀, g ⁻¹ᵁ 𝒰.U a) := fun a => disc (τ.comap g) φ₀ a
  have hl : ∀ a : 𝒰.ι, ∃ ab : Γ(X, 𝒰.U a) × Γ(X, 𝒰.U a),
      (g.app (𝒰.U a)).hom ab.1 = d a ∧ ab.1 * ab.2 = 1 := fun a =>
    exists_lift_unit (g.app (𝒰.U a)).hom (H2 _ (𝒰.isAffineOpen a)).1 (hker0 _ (𝒰.isAffineOpen a)) (d a)
      (isUnit_disc (τ.comap g) φ₀ a)
  choose ee hee using hl
  have hd' : ∀ a : 𝒰.ι, d a * (g.app (𝒰.U a)).hom (ee a).2 = 1 := fun a => by
    rw [← (hee a).1, ← map_mul, (hee a).2, map_one]

  let δ : ∀ s : 𝒰.Idx 1, Γ(X, 𝒰.inter s) := fun s =>
    τ.transition s * (X.presheaf.map (homOfLE (𝒰.inter_le s 0)).op).hom (ee (s.1 0)).2 *
      (X.presheaf.map (homOfLE (𝒰.inter_le s 1)).op).hom (ee (s.1 1)).1 - 1
  have hgδ : ∀ s : 𝒰.Idx 1, (g.app (𝒰.inter s)).hom (δ s) = 0 := by
    intro s
    have KEY := transition_mul_disc_res (τ.comap g) φ₀ s
    have H8 := AlgebraicGeometry.Scheme.Modules.CechTrivialisation.comap_transition g 𝒰 M τ s

    have hρ : (X₀.presheaf.map (homOfLE (𝒰.comap_inter_le g s)).op).hom
        ((g.app (𝒰.inter s)).hom (τ.transition s) *
          (X₀.presheaf.map (homOfLE (g.preimage_mono (𝒰.inter_le s 0) : g ⁻¹ᵁ 𝒰.inter s ≤ g ⁻¹ᵁ 𝒰.U (s.1 0))).op).hom
            ((g.app (𝒰.U (s.1 0))).hom (ee (s.1 0)).2) *
          (X₀.presheaf.map (homOfLE (g.preimage_mono (𝒰.inter_le s 1) : g ⁻¹ᵁ 𝒰.inter s ≤ g ⁻¹ᵁ 𝒰.U (s.1 1))).op).hom
            (d (s.1 1))) = 1 := by
      rw [map_mul, map_mul, ← H8]
      erw [presheaf_map_map, presheaf_map_map]
      rw [mul_right_comm]
      erw [KEY]
      erw [← map_mul, hd', map_one]
    have hone : (g.app (𝒰.inter s)).hom
        (τ.transition s * (X.presheaf.map (homOfLE (𝒰.inter_le s 0)).op).hom (ee (s.1 0)).2 *
          (X.presheaf.map (homOfLE (𝒰.inter_le s 1)).op).hom (ee (s.1 1)).1) = 1 := by
      rw [map_mul, map_mul, app_res g (𝒰.inter_le s 0), app_res g (𝒰.inter_le s 1), (hee (s.1 1)).1]
      have e1 := congrArg (X₀.presheaf.map (homOfLE (𝒰.le_comap_inter g s)).op).hom hρ
      rwa [presheaf_map_map_self, map_one] at e1
    simp only [δ, map_sub, map_one]
    rw [hone, sub_self]

  have hfam : ∀ s : 𝒰.Idx 1, ∃ (n : ℕ) (v : Fin n → V) (sec : Fin n → Γ(X, 𝒰.inter s)),
      (letI := algebraOfHom f (𝒰.inter s)
       (∑ j, algebraMap B₁ (X.presheaf.obj (op (𝒰.inter s))) (ι (v j)) * sec j) = δ s) := by
    intro s
    letI := algebraOfHom f (𝒰.inter s)
    have hmem : δ s ∈ (RingHom.ker π).map (algebraMap B₁ Γ(X, 𝒰.inter s)) := by
      rw [← (H2 _ (haff s)).2]; exact hgδ s
    rw [Ideal.map, Submodule.mem_span_set'] at hmem
    obtain ⟨n, cf, gen, hsum⟩ := hmem
    have hgen : ∀ l : Fin n, ∃ v : V, algebraMap B₁ Γ(X, 𝒰.inter s) (ι v) = (gen l : Γ(X, 𝒰.inter s)) := by
      intro l
      obtain ⟨b, hb, hbe⟩ := (gen l).2
      have hb' : b ∈ LinearMap.range ι := by
        rw [hιI, Submodule.restrictScalars_mem]; exact hb
      obtain ⟨v, rfl⟩ := hb'
      exact ⟨v, hbe⟩
    choose v hv using hgen
    refine ⟨n, v, cf, ?_⟩
    rw [← hsum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [hv, smul_eq_mul, mul_comm]
  choose nn vv ss hsum using hfam

  let m : ∀ s : 𝒰.Idx 1, Fin (nn s) → (OModulePresheaf.unit fk).obj ((𝒰.comap i).inter s) := fun s j =>
    (OModulePresheaf.unit fk).res (𝒰.comap_inter_le i s)
      (show (OModulePresheaf.unit fk).obj (i ⁻¹ᵁ 𝒰.inter s) from (i.app (𝒰.inter s)).hom (ss s j))
  let w : Module.Dual (ResidueField B₁) V →ₗ[ResidueField B₁] (OModulePresheaf.unit fk).cochain (𝒰.comap i) 1 :=
    { toFun := fun ξ s => ∑ j, ξ (vv s j) • m s j
      map_add' := fun ξ ξ' => by
        funext s
        simp only [LinearMap.add_apply, add_smul, Finset.sum_add_distrib, Pi.add_apply]
      map_smul' := fun a ξ => by
        funext s
        simp only [LinearMap.smul_apply, RingHom.id_apply, Pi.smul_apply, Finset.smul_sum, smul_smul, smul_eq_mul] }
  have hread : ∀ s : 𝒰.Idx 1,
      IsFibreReading V ι f fk i (𝒰.inter s) ((𝒰.comap i).inter s) (𝒰.comap_inter_le i s) (δ s)
        ((LinearMap.proj s).comp w) := fun s =>
    ⟨nn s, vv s, ss s, hsum s, fun ξ => rfl⟩
  refine ⟨w, ⟨τ, fun a => (ee a).1, fun a => (ee a).2, fun a => (hee a).2, fun a => (hee a).1, fun s => hread s⟩, ?_⟩

  intro ξ
  funext t

  have hz : ∀ j : Fin 3, (g.app (𝒰.inter t)).hom
      ((X.presheaf.map (homOfLE (𝒰.inter_le_inter_face t j)).op).hom (δ (𝒰.face t j))) = 0 := by
    intro j; rw [app_res, hgδ, map_zero]
  have h02 := hker0 _ (haff t) _ _ (hz 2) (hz 0)

  have c20 : (X.presheaf.map (homOfLE ((𝒰.inter_le_inter_face t 2).trans (𝒰.inter_le (𝒰.face t 2) 0))).op).hom
        (ee ((𝒰.face t 2).1 0)).2 =
      (X.presheaf.map (homOfLE (𝒰.inter_le t 0)).op).hom (ee (t.1 0)).2 :=
    res_congr (fun a => 𝒰.U a) (fun a => (ee a).2) rfl _ _
  have c21 : (X.presheaf.map (homOfLE ((𝒰.inter_le_inter_face t 2).trans (𝒰.inter_le (𝒰.face t 2) 1))).op).hom
        (ee ((𝒰.face t 2).1 1)).1 =
      (X.presheaf.map (homOfLE (𝒰.inter_le t 1)).op).hom (ee (t.1 1)).1 :=
    res_congr (fun a => 𝒰.U a) (fun a => (ee a).1) rfl _ _
  have c00 : (X.presheaf.map (homOfLE ((𝒰.inter_le_inter_face t 0).trans (𝒰.inter_le (𝒰.face t 0) 0))).op).hom
        (ee ((𝒰.face t 0).1 0)).2 =
      (X.presheaf.map (homOfLE (𝒰.inter_le t 1)).op).hom (ee (t.1 1)).2 :=
    res_congr (fun a => 𝒰.U a) (fun a => (ee a).2) rfl _ _
  have c01 : (X.presheaf.map (homOfLE ((𝒰.inter_le_inter_face t 0).trans (𝒰.inter_le (𝒰.face t 0) 1))).op).hom
        (ee ((𝒰.face t 0).1 1)).1 =
      (X.presheaf.map (homOfLE (𝒰.inter_le t 2)).op).hom (ee (t.1 2)).1 :=
    res_congr (fun a => 𝒰.U a) (fun a => (ee a).1) rfl _ _
  have c10 : (X.presheaf.map (homOfLE ((𝒰.inter_le_inter_face t 1).trans (𝒰.inter_le (𝒰.face t 1) 0))).op).hom
        (ee ((𝒰.face t 1).1 0)).2 =
      (X.presheaf.map (homOfLE (𝒰.inter_le t 0)).op).hom (ee (t.1 0)).2 :=
    res_congr (fun a => 𝒰.U a) (fun a => (ee a).2) rfl _ _
  have c11 : (X.presheaf.map (homOfLE ((𝒰.inter_le_inter_face t 1).trans (𝒰.inter_le (𝒰.face t 1) 1))).op).hom
        (ee ((𝒰.face t 1).1 1)).1 =
      (X.presheaf.map (homOfLE (𝒰.inter_le t 2)).op).hom (ee (t.1 2)).1 :=
    res_congr (fun a => 𝒰.U a) (fun a => (ee a).1) rfl _ _
  have hb : (X.presheaf.map (homOfLE (𝒰.inter_le t 1)).op).hom (ee (t.1 1)).1 *
      (X.presheaf.map (homOfLE (𝒰.inter_le t 1)).op).hom (ee (t.1 1)).2 = 1 := by
    rw [← map_mul, (hee _).2, map_one]
  have hΔ : (X.presheaf.map (homOfLE (𝒰.inter_le_inter_face t 0)).op).hom (δ (𝒰.face t 0)) -
      (X.presheaf.map (homOfLE (𝒰.inter_le_inter_face t 1)).op).hom (δ (𝒰.face t 1)) +
      (X.presheaf.map (homOfLE (𝒰.inter_le_inter_face t 2)).op).hom (δ (𝒰.face t 2)) = 0 := by
    simp only [δ, map_sub, map_mul, map_one, presheaf_map_map] at h02 ⊢
    rw [c20, c21, c00, c01] at h02
    rw [c20, c21, c00, c01, c10, c11]
    linear_combination (tri _ _ _ _ _ _ _ (hcoc t) hb h02)

  have RC := fun (U : X.Opens) (W : Xk.Opens) (hW : W ≤ i ⁻¹ᵁ U) =>
    AlgebraicGeometry.SmallExtension.isFibreReading_zero_add_mul_neg_restrict_and_exists_isFibreReading
      V ι f fk i U W hW
  have R : ∀ j : Fin 3, IsFibreReading V ι f fk i (𝒰.inter t) ((𝒰.comap i).inter t) (𝒰.comap_inter_le i t)
      ((X.presheaf.map (homOfLE (𝒰.inter_le_inter_face t j)).op).hom (δ (𝒰.face t j)))
      (((OModulePresheaf.unit fk).res ((𝒰.comap i).inter_le_inter_face t j)).comp
        ((LinearMap.proj (𝒰.face t j)).comp w)) := fun j =>
    (RC _ _ (𝒰.comap_inter_le i (𝒰.face t j))).2.2.2.2.1 _ _ _ _ (𝒰.inter_le_inter_face t j)
      ((𝒰.comap i).inter_le_inter_face t j) (𝒰.comap_inter_le i t) (hread (𝒰.face t j))
  obtain ⟨hzero, hadd, -, hneg, -, -⟩ := RC (𝒰.inter t) ((𝒰.comap i).inter t) (𝒰.comap_inter_le i t)
  have Rsum := hadd _ _ _ _ (hadd _ _ _ _ (R 0) (hneg _ _ (R 1))) (R 2)
  rw [← sub_eq_add_neg, hΔ] at Rsum
  have key := AlgebraicGeometry.SmallExtension.IsFibreReading.eq_of_isFibreReading_of_flat V ι hι f fk i hi
    (𝒰.inter t) (haff t) ((𝒰.comap i).inter t) (𝒰.comap_inter_le i t) 0 _ _ Rsum hzero
  have key' := congrArg (fun φ => φ ξ) key
  simp only [LinearMap.neg_apply, LinearMap.comp_apply, LinearMap.zero_apply] at key'

  rw [OModulePresheaf.d_apply, Fin.sum_univ_three]
  have e0 : ((-1 : ℤ) ^ ((0 : Fin 3) : ℕ)) = 1 := by norm_num
  have e1 : ((-1 : ℤ) ^ ((1 : Fin 3) : ℕ)) = -1 := by norm_num
  have e2 : ((-1 : ℤ) ^ ((2 : Fin 3) : ℕ)) = 1 := by
    rw [show ((2 : Fin 3) : ℕ) = 2 from rfl]; norm_num
  rw [e0, e1, e2, one_zsmul, one_zsmul, neg_one_zsmul]
  exact key'

end PV1D1

open IsLocalRing AlgebraicGeometry.SmallExtension _root_.AlgebraicGeometry.Scheme.TwoAffineOpenCover in
theorem solution
    {B₁ B₀ : Type u} [CommRing B₁] [IsLocalRing B₁] [CommRing B₀]
    (π : B₁ →+* B₀) (hπ : Function.Surjective π)
    (hsmall : RingHom.ker π * maximalIdeal B₁ = ⊥) (hI : RingHom.ker π ≤ maximalIdeal B₁)

    (V : Type u) [AddCommGroup V] [Module (ResidueField B₁) V] [Module.Finite (ResidueField B₁) V]
    [Module B₁ V] [IsScalarTower B₁ (ResidueField B₁) V]
    (ι : V →ₗ[B₁] B₁) (hι : Function.Injective ι)
    (hιI : LinearMap.range ι = Submodule.restrictScalars B₁ (RingHom.ker π))

    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of B₁)) [IsSeparated f] [Flat f]
    {X₀ : Scheme.{u}} (f₀ : X₀ ⟶ Spec (CommRingCat.of B₀)) (g : X₀ ⟶ X) [IsAffineHom g]
    (hg : IsPullback g f₀ f (Spec.map (CommRingCat.ofHom π)))
    {Xk : Scheme.{u}} (fk : Xk ⟶ Spec (CommRingCat.of (ResidueField B₁))) (i : Xk ⟶ X) [IsAffineHom i]
    (hi : IsPullback i fk f (Spec.map (CommRingCat.ofHom (residue B₁))))
    (𝒰 : X.OrderedAffineCover)
    (M : X.Modules) (τ : Scheme.Modules.CechTrivialisation 𝒰 M)
    (φ₀ : (Scheme.Modules.pullback g).obj M ≅ SheafOfModules.unit X₀.ringCatSheaf) :
    ∃ w : Module.Dual (ResidueField B₁) V →ₗ[ResidueField B₁] (OModulePresheaf.unit fk).cochain (𝒰.comap i) 1,
      IsPicDeformationCocycle V ι f fk i g 𝒰 M φ₀ w ∧
      ∀ ξ : Module.Dual (ResidueField B₁) V, (OModulePresheaf.unit fk).d (𝒰.comap i) 1 (w ξ) = 0 :=
  PV1D1.main π hπ hsmall hI V ι hι hιI f f₀ g hg fk i hi 𝒰 M τ φ₀
