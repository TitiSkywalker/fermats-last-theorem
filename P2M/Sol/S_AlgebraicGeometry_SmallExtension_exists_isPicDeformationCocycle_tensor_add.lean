module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverComap
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_CechPicardObstruction
public import Definitions.Def_AlgebraicGeometry_ModulesPullbackLocalSection
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_pullbackComp_hom_app_comp_pullbackUnitIso_hom
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_pullbackUnitIso_conj_app_top_one_eq_appTop
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCochainPullback
public import Definitions.Def_SheafOfModules_MonoidalV2
public import Definitions.Def_AlgebraicGeometry_ModulesPullbackMonoidalV2
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_pullbackComp_app_tensorObj
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_pullbackTensorUnitObjIso_eq_pullbackUnitIso
public import Theorems.Thm_AlgebraicGeometry_SmallExtension_isFibreReading_zero_add_mul_neg_restrict_and_exists_isFibreReading
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add
attribute [-simp] AlgebraicGeometry.Scheme.Modules.tensorPow_zero AlgebraicGeometry.Scheme.Modules.tensorPow_succ AlgebraicGeometry.Scheme.Modules.tensorSections_zero_right AlgebraicGeometry.Scheme.Modules.map_unitSection AlgebraicGeometry.Scheme.Modules.tensorSectionsBilin_apply AlgebraicGeometry.Scheme.Modules.tensorPowSection_zero AlgebraicGeometry.Scheme.Modules.tensorSections_zero_left AlgebraicGeometry.RelEffCartierDiv.toRelEffDivisor_ofRelEffDivisor AlgebraicGeometry.RelEffCartierDiv.toRelEffDivisor_I AlgebraicGeometry.mapOnProdOver_fst_assoc AlgebraicGeometry.RelEffCartierDiv.mk.sizeOf_spec AlgebraicGeometry.RelEffCartierDiv.mk.injEq AlgebraicGeometry.mapOnProdOver_snd AlgebraicGeometry.mapOnProdOver_fst AlgebraicGeometry.mapOnProdOver_snd_assoc AlgebraicGeometry.mapOnProdOver_id AlgebraicCurve.RelEffDivisor.mk.sizeOf_spec AlgebraicCurve.mapOnProd_fst AlgebraicCurve.mapOnProd_fst_assoc AlgebraicCurve.mapOnProd_snd AlgebraicCurve.UnivDivisorPack.mk.injEq AlgebraicCurve.RelEffDivisor.mk.injEq AlgebraicCurve.UnivDivisorPack.mk.sizeOf_spec AlgebraicCurve.mapOnProd_snd_assoc AlgebraicGeometry.Scheme.Modules.toUnitSection_ofUnitSection AlgebraicGeometry.Scheme.Modules.pullbackSection_def AlgebraicGeometry.Scheme.Modules.ofUnitSection_toUnitSection

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry Opposite TopologicalSpace"

universe u

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "morphismRestrict_ι Scheme.Modules.pullback Scheme.Hom Scheme.Modules.Hom.comp_app Scheme.Modules.Hom Spec Scheme Scheme.Modules.Hom.id_app Scheme.Modules.Hom.app Scheme.Hom.appTop Scheme.Opens.topIso_hom Scheme.homOfLE_homOfLE Scheme.homOfLE_app Scheme.Modules Scheme.Opens IsAffineHom OModulePresheaf OModulePresheaf.unit Scheme.TwoAffineOpenCover Scheme.Modules.homEquiv_symm_app_pullbackLocalSection Scheme.Modules.pullbackComp_hom_app_comp_pullbackUnitIso_hom Scheme.Modules.tensorUnit_eq SmallExtension.isFibreReading_zero_add_mul_neg_restrict_and_exists_isFibreReading"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "ringCatSheaf Modules.pullback Hom.id_app Hom Γ Modules.Hom.comp_app Hom.app topIso_hom Modules.Hom topIso Modules.Hom.id_app Modules.Hom.app Hom.appTop Opens.topIso_hom homOfLE_homOfLE Hom.comp_app homOfLE_app Modules Opens homOfLE_ι restrict PresheafOfModules OrderedAffineCover TwoAffineOpenCover Modules.homEquiv_symm_app_pullbackLocalSection Modules.pullbackComp_hom_app_comp_pullbackUnitIso_hom Modules.tensorUnit_eq"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "pullback presheaf Hom.comp_app Hom pseudofunctor_associativity Hom.id_app Hom.app pullbackCongr pullbackPushforwardAdjunction restrict map_smul pullbackComp pullbackUnitIso unitAutSection CechTrivialisation CechTrivialisation.restrict CechTrivialisation.comap pullbackLocalSection pullbackLocalSection_app homEquiv_symm_app_pullbackLocalSection pullbackComp_hom_app_comp_pullbackUnitIso_hom tensor tensorUnit_eq pullbackTensorObjIso pullbackTensorUnitObjIso pullbackComp_app_tensorObj pullbackTensorUnitObjIso_eq_pullbackUnitIso"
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
  simp only [uapp, Iso.trans_hom, SheafOfModules.comp_val, PresheafOfModules.comp_app]
  rfl

private theorem _root_.AlgebraicGeometry.Scheme.Modules.unitAutSection_trans (W : Y.Opens)
    (e e' : SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf) :
    unitAutSection W (e ≪≫ e') = unitAutSection W e * unitAutSection W e' := by
  rw [unitAutSection_eq, unitAutSection_eq, unitAutSection_eq, ← map_mul, uapp_trans, ← uapp_mul, mul_one]

p2m_export "AlgebraicGeometry.Scheme.Modules" "unitAutSection_trans"
end AlgebraicGeometry.Scheme.Modules

namespace PV1TL

section coh

p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry.Scheme.Modules"

variable {T' T A' : Scheme.{u}}

lemma pullbackCongr_hom_app_eq {q q' : T ⟶ A'} (H : q = q') (N : A'.Modules) :
    (pullbackCongr H).hom.app N = eqToHom (by rw [H]) := by
  subst H; simp [pullbackCongr]

lemma pullbackCongr_inv_app_eq {q q' : T ⟶ A'} (H : q = q') (N : A'.Modules) :
    (pullbackCongr H).inv.app N = eqToHom (by rw [H]) := by
  subst H; simp [pullbackCongr]

end coh

end PV1TL

namespace PV1TL
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry.Scheme.Modules"

section conj
variable {X Z : Scheme.{u}} (φ : X ⟶ Z)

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

end uasMod

end PV1TL

namespace PV1TL
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry.Scheme.Modules"

section G
variable {Y V B : Scheme.{u}} (𝓜 : Y.Modules)

noncomputable def genRestrict (ι : V ⟶ Y) (j : B ⟶ Y) (k : B ⟶ V) (e : k ≫ ι = j)
    (τ : (Scheme.Modules.pullback ι).obj 𝓜 ≅ SheafOfModules.unit V.ringCatSheaf) :
    (Scheme.Modules.pullback j).obj 𝓜 ≅ SheafOfModules.unit B.ringCatSheaf :=
  ((pullbackCongr e).app 𝓜).symm ≪≫ ((pullbackComp k ι).app 𝓜).symm ≪≫
    (Scheme.Modules.pullback k).mapIso τ ≪≫ pullbackUnitIso k

end G

end PV1TL

namespace PV1TL
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry.Scheme.Modules"

section isoAlgebra
variable {C D : Type*} [Category C] [Category D] (F : C ⥤ D)

end isoAlgebra

variable {Y : Scheme.{u}}

variable {𝒱 : Y.OrderedAffineCover} {𝓜 : Y.Modules} (τ : CechTrivialisation 𝒱 𝓜)

noncomputable def θ (W : Y.Opens) (a b : 𝒱.ι) (ha : W ≤ 𝒱.U a) (hb : W ≤ 𝒱.U b) : Γ(Y, W) :=
  uASm W ((τ.restrict ha).symm ≪≫ τ.restrict hb)

end PV1TL

namespace PV1TLC4
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.PV1TL"

section generic
variable {Y Y' : Scheme.{u}} (𝓜 : Y.Modules) (h : Y' ⟶ Y)

end generic

end PV1TLC4

p2m_open "CategoryTheory.MonoidalCategory"

set_option backward.isDefEq.respectTransparency false

namespace TT

p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry.Scheme.Modules"

theorem leftUnitor_conj_tensorIso {C : Type*} [Category C] [MonoidalCategory C] (e e' : 𝟙_ C ≅ 𝟙_ C) :
    (λ_ (𝟙_ C)).symm ≪≫ (e ⊗ᵢ e') ≪≫ λ_ (𝟙_ C) = e ≪≫ e' := by
  ext
  simp only [Iso.trans_hom, Iso.symm_hom, tensorIso_hom, MonoidalCategory.tensorHom_def, MonoidalCategory.whiskerRight_id,
    MonoidalCategory.id_whiskerLeft, unitors_equal, unitors_inv_equal, Category.assoc, Iso.inv_hom_id,
    Iso.inv_hom_id_assoc, Category.comp_id, Category.id_comp]

variable {Y : Scheme.{u}}

theorem unitAutSection_trans (W : Y.Opens)
    (e e' : SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf) :
    unitAutSection W (e ≪≫ e') = unitAutSection W e * unitAutSection W e' := by
  simp only [unitAutSection, ← map_mul]
  congr 1
  have key : ∀ (f g : ((W : Scheme.{u}).ringCatSheaf.val.obj (Opposite.op ⊤)) →ₗ[(W : Scheme.{u}).ringCatSheaf.val.obj (Opposite.op ⊤)]
      ((W : Scheme.{u}).ringCatSheaf.val.obj (Opposite.op ⊤))), g (f 1) = f 1 * g 1 := fun f g => by
    conv_lhs => rw [← mul_one (f 1), ← smul_eq_mul, LinearMap.map_smul, smul_eq_mul]
  exact key (e.hom.val.app (Opposite.op ⊤)).hom (e'.hom.val.app (Opposite.op ⊤)).hom

theorem pullbackCongr_app_tensorObj {X : Scheme.{u}} {f g : X ⟶ Y} (p : f = g) (L M : Y.Modules) :
    (pullbackCongr p).app (L ⊗ M) =
      pullbackTensorObjIso f L M ≪≫ ((pullbackCongr p).app L ⊗ᵢ (pullbackCongr p).app M) ≪≫
        (pullbackTensorObjIso g L M).symm := by
  subst p
  ext
  simp [pullbackCongr]

theorem restrict_tensor (𝒱 : Y.OrderedAffineCover) (𝓛 𝓜 : Y.Modules)
    (τ : CechTrivialisation 𝒱 𝓛) (τ' : CechTrivialisation 𝒱 𝓜) {a : 𝒱.ι} {W : Y.Opens} (h : W ≤ 𝒱.U a) :
    CechTrivialisation.restrict (𝓜 := 𝓛 ⊗ 𝓜)
        (fun a => pullbackTensorObjIso (𝒱.U a).ι 𝓛 𝓜 ≪≫ (τ a ⊗ᵢ τ' a) ≪≫ λ_ _) h =
      pullbackTensorObjIso W.ι 𝓛 𝓜 ≪≫ (τ.restrict h ⊗ᵢ τ'.restrict h) ≪≫ λ_ _ := by
  have hη : Functor.OplaxMonoidal.η (Scheme.Modules.pullback (Y.homOfLE h)) =
      (pullbackUnitIso (Y.homOfLE h)).hom := by
    rw [← pullbackTensorUnitObjIso_eq_pullbackUnitIso]; simp [pullbackTensorUnitObjIso]
  simp only [CechTrivialisation.restrict]
  rw [pullbackComp_app_tensorObj, pullbackCongr_app_tensorObj]
  simp only [Iso.trans_symm, Iso.symm_symm_eq, Functor.mapIso_trans, Iso.trans_assoc, Iso.symm_self_id_assoc]
  apply Iso.ext
  simp only [Iso.trans_hom, Iso.symm_hom, Functor.mapIso_hom, tensorIso_hom, tensorIso_inv, Iso.symm_inv,
    Category.assoc, pullbackTensorObjIso, Functor.Monoidal.μIso_hom]
  rw [← Functor.LaxMonoidal.μ_natural_assoc, Functor.Monoidal.map_leftUnitor]
  simp only [Category.assoc]
  rw [hη, ← leftUnitor_naturality, ← MonoidalCategory.tensorHom_def_assoc]
  erw [Functor.Monoidal.μ_δ_assoc]
  simp only [MonoidalCategory.tensorHom_comp_tensorHom_assoc, Category.assoc]

end TT

namespace PV1D1
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry.Scheme.Modules"

noncomputable def ΨW {Y : Scheme.{u}} {N : Y.Modules} (ψ : N ≅ SheafOfModules.unit Y.ringCatSheaf) (W : Y.Opens) :
    (Scheme.Modules.pullback W.ι).obj N ≅ SheafOfModules.unit (W : Scheme.{u}).ringCatSheaf :=
  (Scheme.Modules.pullback W.ι).mapIso ψ ≪≫ pullbackUnitIso W.ι
end PV1D1

namespace PV1DT
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.PV1TL P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.TT"

variable {Y : Scheme.{u}}

theorem conj_tensor {B V : Scheme.{u}} (k : B ⟶ V) {L' M' : V.Modules}
    (α : L' ≅ SheafOfModules.unit V.ringCatSheaf) (β : M' ≅ SheafOfModules.unit V.ringCatSheaf) :
    (Scheme.Modules.pullback k).mapIso (α ⊗ᵢ β) ≪≫
        (Scheme.Modules.pullback k).mapIso (λ_ _) ≪≫ pullbackUnitIso k =
      pullbackTensorObjIso k L' M' ≪≫
        (((Scheme.Modules.pullback k).mapIso α ≪≫ pullbackUnitIso k) ⊗ᵢ
          ((Scheme.Modules.pullback k).mapIso β ≪≫ pullbackUnitIso k)) ≪≫ λ_ _ := by
  have hη : Functor.OplaxMonoidal.η (Scheme.Modules.pullback k) = (pullbackUnitIso k).hom := by
    rw [← pullbackTensorUnitObjIso_eq_pullbackUnitIso]; simp [pullbackTensorUnitObjIso]
  apply Iso.ext
  simp only [Iso.trans_hom, Functor.mapIso_hom, tensorIso_hom, Functor.map_comp, pullbackTensorObjIso,
    Iso.symm_hom, Functor.Monoidal.μIso_inv]
  rw [Functor.Monoidal.map_leftUnitor]
  simp only [Category.assoc]
  first
  | rw [← reassoc_of% (Functor.OplaxMonoidal.δ_natural (Scheme.Modules.pullback k) α.hom β.hom)]
  | erw [← reassoc_of% (Functor.OplaxMonoidal.δ_natural (Scheme.Modules.pullback k) α.hom β.hom)]
  | (simp only [Scheme.Modules.tensorUnit_eq]; rw [← reassoc_of% (Functor.OplaxMonoidal.δ_natural (Scheme.Modules.pullback k) α.hom β.hom)])
  rw [hη, ← MonoidalCategory.tensorHom_comp_tensorHom]
  simp only [Category.assoc]
  congr 2
  simp only [MonoidalCategory.tensorHom_def, Category.assoc]
  congr 1
  exact (MonoidalCategory.leftUnitor_naturality (pullbackUnitIso k).hom).symm

theorem comap_eq_genRestrict' {Y' : Scheme.{u}} {𝒱 : Y.OrderedAffineCover} {𝓜 : Y.Modules}
    (τ : CechTrivialisation 𝒱 𝓜) (h : Y' ⟶ Y) [IsAffineHom h] (c : 𝒱.ι) :
    τ.comap h c = (pullbackComp (h ⁻¹ᵁ 𝒱.U c).ι h).app 𝓜 ≪≫
      genRestrict 𝓜 (𝒱.U c).ι ((h ⁻¹ᵁ 𝒱.U c).ι ≫ h) (h ∣_ 𝒱.U c) (morphismRestrict_ι h (𝒱.U c)) (τ c) := by
  apply Iso.ext
  simp only [CechTrivialisation.comap, genRestrict, Iso.trans_hom, Iso.symm_hom, Iso.app_hom, Iso.app_inv,
    pullbackCongr_hom_app_eq, pullbackCongr_inv_app_eq]
  try rfl

noncomputable def tens {𝒱 : Y.OrderedAffineCover} {L M : Y.Modules} (τ : CechTrivialisation 𝒱 L)
    (τ' : CechTrivialisation 𝒱 M) : CechTrivialisation 𝒱 (L ⊗ M) := fun a =>
  pullbackTensorObjIso (𝒱.U a).ι L M ≪≫ (τ a ⊗ᵢ τ' a) ≪≫ λ_ _

theorem genRestrict_tensor {V B : Scheme.{u}} (L M : Y.Modules) (ι : V ⟶ Y) (j : B ⟶ Y) (k : B ⟶ V) (e : k ≫ ι = j)
    (τc : (Scheme.Modules.pullback ι).obj L ≅ SheafOfModules.unit V.ringCatSheaf)
    (τc' : (Scheme.Modules.pullback ι).obj M ≅ SheafOfModules.unit V.ringCatSheaf) :
    genRestrict (L ⊗ M) ι j k e (pullbackTensorObjIso ι L M ≪≫ (τc ⊗ᵢ τc') ≪≫ λ_ _) =
      pullbackTensorObjIso j L M ≪≫ (genRestrict L ι j k e τc ⊗ᵢ genRestrict M ι j k e τc') ≪≫ λ_ _ := by
  simp only [genRestrict, Functor.mapIso_trans, Iso.trans_assoc]
  rw [conj_tensor k τc τc', pullbackComp_app_tensorObj k ι L M, pullbackCongr_app_tensorObj e L M]
  apply Iso.ext
  simp only [Iso.trans_hom, Iso.symm_hom, Iso.trans_inv, Iso.symm_inv, Functor.mapIso_hom, Functor.mapIso_inv,
    tensorIso_hom, tensorIso_inv, Category.assoc, Iso.inv_hom_id_assoc, Iso.hom_inv_id_assoc,
    Iso.map_inv_hom_id_assoc, Iso.map_hom_inv_id_assoc,
    MonoidalCategory.tensorHom_comp_tensorHom_assoc]
  try rfl

section cmp
variable {Y' : Scheme.{u}} (h : Y' ⟶ Y) [IsAffineHom h] {𝒱 : Y.OrderedAffineCover} {L M : Y.Modules}
  (τ : CechTrivialisation 𝒱 L) (τ' : CechTrivialisation 𝒱 M)

theorem comap_tens (a : 𝒱.ι) :
    (tens τ τ').comap h a =
      (Scheme.Modules.pullback ((𝒱.comap h).U a).ι).mapIso (pullbackTensorObjIso h L M) ≪≫
        pullbackTensorObjIso ((𝒱.comap h).U a).ι _ _ ≪≫ ((τ.comap h a) ⊗ᵢ (τ'.comap h a)) ≪≫ λ_ _ := by
  rw [comap_eq_genRestrict' (tens τ τ') h a, comap_eq_genRestrict' τ h a, comap_eq_genRestrict' τ' h a]
  simp only [tens]
  rw [genRestrict_tensor, pullbackComp_app_tensorObj]
  apply Iso.ext
  simp only [Iso.trans_hom, Iso.symm_hom, Iso.trans_inv, Iso.symm_inv, Functor.mapIso_hom, Functor.mapIso_inv,
    tensorIso_hom, tensorIso_inv, Category.assoc, Iso.inv_hom_id_assoc, Iso.hom_inv_id_assoc,
    MonoidalCategory.tensorHom_comp_tensorHom_assoc, MonoidalCategory.tensorHom_comp_tensorHom, Iso.app_inv]
  try rfl

end cmp

theorem ΨW_tens {Z : Scheme.{u}} (g : Y ⟶ Z) (M M' : Z.Modules)
    (φ₀ : (Scheme.Modules.pullback g).obj M ≅ SheafOfModules.unit Y.ringCatSheaf)
    (φ₀' : (Scheme.Modules.pullback g).obj M' ≅ SheafOfModules.unit Y.ringCatSheaf) (W : Y.Opens) :
    PV1D1.ΨW (pullbackTensorObjIso g M M' ≪≫ (φ₀ ⊗ᵢ φ₀') ≪≫ λ_ _) W =
      (Scheme.Modules.pullback W.ι).mapIso (pullbackTensorObjIso g M M') ≪≫ pullbackTensorObjIso W.ι _ _ ≪≫
        (PV1D1.ΨW φ₀ W ⊗ᵢ PV1D1.ΨW φ₀' W) ≪≫ λ_ _ := by
  simp only [PV1D1.ΨW, Functor.mapIso_trans, Iso.trans_assoc]
  rw [conj_tensor]

end PV1DT

namespace PV1DT
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.PV1TL P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.TT"

variable {Y : Scheme.{u}}

noncomputable def disc' {𝒱 : Y.OrderedAffineCover} {N : Y.Modules} (σ : CechTrivialisation 𝒱 N)
    (ψ : N ≅ SheafOfModules.unit Y.ringCatSheaf) (a : 𝒱.ι) : Γ(Y, 𝒱.U a) :=
  uASm (𝒱.U a) ((σ a).symm ≪≫ PV1D1.ΨW ψ (𝒱.U a))

theorem transition_tens {𝒱 : Y.OrderedAffineCover} {L M : Y.Modules} (τ : CechTrivialisation 𝒱 L)
    (τ' : CechTrivialisation 𝒱 M) (s : 𝒱.Idx 1) :
    (tens τ τ').transition s = τ.transition s * τ'.transition s := by
  show unitAutSection _ (((tens τ τ').restrict (𝒱.inter_le s 0)).symm ≪≫ (tens τ τ').restrict (𝒱.inter_le s 1)) =
    unitAutSection _ _ * unitAutSection _ _
  rw [show (tens τ τ').restrict (𝒱.inter_le s 0) = _ from TT.restrict_tensor 𝒱 L M τ τ' (𝒱.inter_le s 0),
    show (tens τ τ').restrict (𝒱.inter_le s 1) = _ from TT.restrict_tensor 𝒱 L M τ τ' (𝒱.inter_le s 1)]
  have E := TT.leftUnitor_conj_tensorIso (C := ((𝒱.inter s : Y.Opens) : Scheme.{u}).Modules)
    ((τ.restrict (𝒱.inter_le s 0)).symm ≪≫ τ.restrict (𝒱.inter_le s 1))
    ((τ'.restrict (𝒱.inter_le s 0)).symm ≪≫ τ'.restrict (𝒱.inter_le s 1))
  rw [← TT.unitAutSection_trans, ← E]
  congr 1
  apply Iso.ext
  simp only [Iso.trans_hom, Iso.symm_hom, Iso.trans_inv, tensorIso_hom, tensorIso_inv, Category.assoc,
    Iso.hom_inv_id_assoc, Iso.inv_hom_id_assoc, MonoidalCategory.tensorHom_comp_tensorHom_assoc,
    MonoidalCategory.tensorHom_comp_tensorHom]
  rfl

theorem disc_tens {X X₀ : Scheme.{u}} (g : X₀ ⟶ X) [IsAffineHom g] {𝒰 : X.OrderedAffineCover} {M M' : X.Modules}
    (τ : CechTrivialisation 𝒰 M) (τ' : CechTrivialisation 𝒰 M')
    (φ₀ : (Scheme.Modules.pullback g).obj M ≅ SheafOfModules.unit X₀.ringCatSheaf)
    (φ₀' : (Scheme.Modules.pullback g).obj M' ≅ SheafOfModules.unit X₀.ringCatSheaf) (a : 𝒰.ι) :
    disc' ((tens τ τ').comap g) (pullbackTensorObjIso g M M' ≪≫ (φ₀ ⊗ᵢ φ₀') ≪≫ λ_ _) a =
      disc' (τ.comap g) φ₀ a * disc' (τ'.comap g) φ₀' a := by
  simp only [disc']
  rw [comap_tens g τ τ' a, ΨW_tens]
  have E := TT.leftUnitor_conj_tensorIso (C := (((𝒰.comap g).U a : X₀.Opens) : Scheme.{u}).Modules)
    ((τ.comap g a).symm ≪≫ PV1D1.ΨW φ₀ ((𝒰.comap g).U a))
    ((τ'.comap g a).symm ≪≫ PV1D1.ΨW φ₀' ((𝒰.comap g).U a))
  rw [← uASm_trans, ← E]
  congr 1
  apply Iso.ext
  simp only [Iso.trans_hom, Iso.symm_hom, Iso.trans_inv, Iso.symm_inv, tensorIso_hom, tensorIso_inv, Category.assoc,
    Functor.mapIso_hom, Functor.mapIso_inv, Iso.map_inv_hom_id_assoc, Iso.map_hom_inv_id_assoc,
    Iso.inv_hom_id_assoc, MonoidalCategory.tensorHom_comp_tensorHom_assoc,
    MonoidalCategory.tensorHom_comp_tensorHom]
  rfl

end PV1DT

namespace PV1DT
p2m_open "AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.AlgebraicGeometry.Scheme.Modules P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.PV1TL P2MW.S_AlgebraicGeometry_SmallExtension_exists_isPicDeformationCocycle_tensor_add.TT IsLocalRing AlgebraicGeometry.SmallExtension AlgebraicGeometry.Scheme.TwoAffineOpenCover"

theorem main
    {B₁ : Type u} [CommRing B₁] {k : Type u} [Field k]
    (V : Type u) [AddCommGroup V] [Module k V] [Module B₁ V] (ι : V →ₗ[B₁] B₁)
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of B₁))
    {X₀ : Scheme.{u}} (g : X₀ ⟶ X) [IsAffineHom g]
    {Xk : Scheme.{u}} (fk : Xk ⟶ Spec (CommRingCat.of k)) (i : Xk ⟶ X) [IsAffineHom i]
    (𝒰 : X.OrderedAffineCover)
    (hJ : ∀ v w : V, ι v * ι w = 0)
    (M M' : X.Modules)
    (φ₀ : (Scheme.Modules.pullback g).obj M ≅ SheafOfModules.unit X₀.ringCatSheaf)
    (φ₀' : (Scheme.Modules.pullback g).obj M' ≅ SheafOfModules.unit X₀.ringCatSheaf)
    (w w' : Module.Dual k V →ₗ[k] (OModulePresheaf.unit fk).cochain (𝒰.comap i) 1)
    (hw : IsPicDeformationCocycle V ι f fk i g 𝒰 M φ₀ w) (hw' : IsPicDeformationCocycle V ι f fk i g 𝒰 M' φ₀' w') :
    ∃ Φ : (Scheme.Modules.pullback g).obj (M ⊗ M') ≅ SheafOfModules.unit X₀.ringCatSheaf,
      IsPicDeformationCocycle V ι f fk i g 𝒰 (M ⊗ M') Φ (w + w') := by
  classical
  obtain ⟨τ, e, e', hee', hge, hrd⟩ := hw
  obtain ⟨τ', ε, ε', hεε', hgε, hrd'⟩ := hw'
  refine ⟨pullbackTensorObjIso g M M' ≪≫ (φ₀ ⊗ᵢ φ₀') ≪≫ λ_ _, tens τ τ', fun a => e a * ε a,
    fun a => e' a * ε' a, ?_, ?_, ?_⟩
  · intro a
    calc e a * ε a * (e' a * ε' a) = (e a * e' a) * (ε a * ε' a) := by ring
      _ = 1 := by rw [hee', hεε', one_mul]
  · intro a
    rw [map_mul, hge, hgε]
    exact (disc_tens g τ τ' φ₀ φ₀' a).symm
  · intro s
    have H3 := AlgebraicGeometry.SmallExtension.isFibreReading_zero_add_mul_neg_restrict_and_exists_isFibreReading
      V ι f fk i (𝒰.inter s) ((𝒰.comap i).inter s) (𝒰.comap_inter_le i s)

    have hprod : (τ.transition s * (X.presheaf.map (homOfLE (𝒰.inter_le s 0)).op).hom (e' (s.1 0)) *
          (X.presheaf.map (homOfLE (𝒰.inter_le s 1)).op).hom (e (s.1 1)) - 1) *
        (τ'.transition s * (X.presheaf.map (homOfLE (𝒰.inter_le s 0)).op).hom (ε' (s.1 0)) *
          (X.presheaf.map (homOfLE (𝒰.inter_le s 1)).op).hom (ε (s.1 1)) - 1) = 0 := by
      obtain ⟨n, v, sc, hsum, -⟩ := hrd s
      obtain ⟨n', v', sc', hsum', -⟩ := hrd' s
      letI := algebraOfHom f (𝒰.inter s)
      rw [← hsum, ← hsum', Finset.sum_mul_sum]
      refine Finset.sum_eq_zero fun j _ => Finset.sum_eq_zero fun l _ => ?_
      rw [mul_mul_mul_comm, ← map_mul, hJ, map_zero, zero_mul]
    have key : (tens τ τ').transition s *
          (X.presheaf.map (homOfLE (𝒰.inter_le s 0)).op).hom (e' (s.1 0) * ε' (s.1 0)) *
          (X.presheaf.map (homOfLE (𝒰.inter_le s 1)).op).hom (e (s.1 1) * ε (s.1 1)) - 1 =
        (τ.transition s * (X.presheaf.map (homOfLE (𝒰.inter_le s 0)).op).hom (e' (s.1 0)) *
          (X.presheaf.map (homOfLE (𝒰.inter_le s 1)).op).hom (e (s.1 1)) - 1) +
        (τ'.transition s * (X.presheaf.map (homOfLE (𝒰.inter_le s 0)).op).hom (ε' (s.1 0)) *
          (X.presheaf.map (homOfLE (𝒰.inter_le s 1)).op).hom (ε (s.1 1)) - 1) := by
      rw [transition_tens, map_mul, map_mul]
      linear_combination hprod
    rw [key, LinearMap.comp_add]
    exact H3.2.1 _ _ _ _ (hrd s) (hrd' s)

end PV1DT

open IsLocalRing AlgebraicGeometry.SmallExtension _root_.AlgebraicGeometry.Scheme.TwoAffineOpenCover in
theorem solution
    {B₁ : Type u} [CommRing B₁] {k : Type u} [Field k]
    (V : Type u) [AddCommGroup V] [Module k V] [Module B₁ V] (ι : V →ₗ[B₁] B₁)
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of B₁))
    {X₀ : Scheme.{u}} (g : X₀ ⟶ X) [IsAffineHom g]
    {Xk : Scheme.{u}} (fk : Xk ⟶ Spec (CommRingCat.of k)) (i : Xk ⟶ X) [IsAffineHom i]
    (𝒰 : X.OrderedAffineCover)
    (hJ : ∀ v w : V, ι v * ι w = 0)
    (M M' : X.Modules)
    (φ₀ : (Scheme.Modules.pullback g).obj M ≅ SheafOfModules.unit X₀.ringCatSheaf)
    (φ₀' : (Scheme.Modules.pullback g).obj M' ≅ SheafOfModules.unit X₀.ringCatSheaf)
    (w w' : Module.Dual k V →ₗ[k] (OModulePresheaf.unit fk).cochain (𝒰.comap i) 1)
    (hw : IsPicDeformationCocycle V ι f fk i g 𝒰 M φ₀ w) (hw' : IsPicDeformationCocycle V ι f fk i g 𝒰 M' φ₀' w') :
    ∃ Φ : (Scheme.Modules.pullback g).obj (M ⊗ M') ≅ SheafOfModules.unit X₀.ringCatSheaf,
      IsPicDeformationCocycle V ι f fk i g 𝒰 (M ⊗ M') Φ (w + w') :=
  PV1DT.main V ι f g fk i 𝒰 hJ M M' φ₀ φ₀' w w' hw hw'
