module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_existsUnique_app_eq_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_RelPicard_RigidifiedLineBundle_iso_eq_of_map_pullback_rigSection_comp_eq_of_surjective

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_RelPicard_RigidifiedLineBundle_iso_eq_of_map_pullback_rigSection_comp_eq_of_surjective.AlgebraicGeometry Opposite"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Surjective Scheme.Modules.pullback Scheme.Hom Scheme.Modules.Hom Spec Scheme Scheme.Modules.Hom.id_app Scheme.Modules.Hom.app Scheme.Hom.appTop Scheme.Hom.comp_appTop Scheme.Hom.naturality Scheme.Modules Scheme.Modules.IsInvertible Scheme.Modules.IsInvertible.existsUnique_app_eq_smul"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "ringCatSheaf Modules.pullback Hom.id_app Hom Γ Hom.app Modules.Hom Modules.Hom.id_app Modules.Hom.app Hom.appTop Hom.comp_appTop Hom.naturality Modules Opens Modules.map_smul PresheafOfModules Modules.IsInvertible Modules.IsInvertible.existsUnique_app_eq_smul"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "Hom.app_smul pushforward pullback presheaf Hom mapPresheaf_app Hom.id_app Hom.app pullbackPushforwardAdjunction map_smul IsInvertible IsInvertible.existsUnique_app_eq_smul"
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"

variable {X Y : Scheme.{u}}

noncomputable abbrev unitModule (X : Scheme.{u}) : X.Modules := SheafOfModules.unit X.ringCatSheaf

namespace Hom p2m_export "AlgebraicGeometry.Scheme.Modules.Hom" "app_smul mapPresheaf id_app app" end Hom
noncomputable abbrev resTop (s : Γ(X, ⊤)) (U : X.Opens) : Γ(X, U) :=
  X.presheaf.map (homOfLE le_top : U ⟶ ⊤).op s

@[scoped simp] lemma map_resTop (s : Γ(X, ⊤)) {U V : X.Opens} (i : U ⟶ V) :
    X.presheaf.map i.op (resTop s V) = resTop s U := by
  simp only [← CommRingCat.comp_apply, ← Functor.map_comp]
  rfl

@[scoped simp] lemma resTop_top (s : Γ(X, ⊤)) : resTop s ⊤ = s := by
  simp [resTop]

lemma smul_res_comm (s : Γ(X, ⊤)) (M : X.Modules) (U : X.Opens) (r : Γ(X, U)) (m : Γ(M, U)) :
    resTop s U • r • m = r • resTop s U • m := by
  rw [smul_smul, smul_smul, mul_comm]

lemma map_resTop_smul (s : Γ(X, ⊤)) (M : X.Modules) {U V : X.Opens} (i : U ⟶ V) (x : Γ(M, V)) :
    M.presheaf.map i.op (resTop s V • x) = resTop s U • M.presheaf.map i.op x := by
  rw [Modules.map_smul, map_resTop]

noncomputable def smulHom (s : Γ(X, ⊤)) (M : X.Modules) : M ⟶ M :=
  ⟨PresheafOfModules.homMk
    { app := fun U => AddCommGrpCat.ofHom
        (DistribSMul.toAddMonoidHom Γ(M, U.unop) (resTop s U.unop))
      naturality := fun {U V} i => by
        ext x
        exact (map_resTop_smul s M i.unop (x : Γ(M, U.unop))).symm }
    (fun U r m => smul_res_comm s M U.unop r m)⟩

@[scoped simp] lemma smulHom_app_apply (s : Γ(X, ⊤)) (M : X.Modules) (U : X.Opens) (x : Γ(M, U)) :
    (smulHom s M).app U x = resTop s U • x := rfl

@[reassoc] lemma smulHom_comp (s : Γ(X, ⊤)) {M N : X.Modules} (φ : M ⟶ N) :
    smulHom s M ≫ φ = φ ≫ smulHom s N := by
  ext U x
  change φ.app U ((smulHom s M).app U x) = (smulHom s N).app U (φ.app U x)
  rw [smulHom_app_apply, smulHom_app_apply, Hom.app_smul]

@[scoped simp] lemma smulHom_one (M : X.Modules) : smulHom (1 : Γ(X, ⊤)) M = 𝟙 M := by
  ext U x
  change (smulHom 1 M).app U x = x
  simp [smulHom_app_apply]

noncomputable def unitOne (U : X.Opens) : Γ(unitModule X, U) := (1 : Γ(X, U))

def toΓ {U : X.Opens} (x : Γ(unitModule X, U)) : Γ(X, U) := x

lemma resTop_appTop (f : X ⟶ Y) (s : Γ(Y, ⊤)) (U : Y.Opens) :
    resTop (f.appTop s) (f ⁻¹ᵁ U) = f.app U (resTop s U) := by
  simp only [Scheme.Hom.appTop, ← CommRingCat.comp_apply, Scheme.Hom.naturality]
  rfl

lemma pushforward_map_smulHom (f : X ⟶ Y) (s : Γ(Y, ⊤)) (P : X.Modules) :
    (pushforward f).map (smulHom (f.appTop s) P) = smulHom s ((pushforward f).obj P) := by
  ext U x
  change (smulHom (f.appTop s) P).app (f ⁻¹ᵁ U) x = resTop s U • x
  rw [smulHom_app_apply, resTop_appTop]
  rfl

lemma pullback_map_smulHom (f : X ⟶ Y) (s : Γ(Y, ⊤)) (M : Y.Modules) :
    (pullback f).map (smulHom s M) = smulHom (f.appTop s) ((pullback f).obj M) := by
  apply ((pullbackPushforwardAdjunction f).homEquiv M ((pullback f).obj M)).injective
  have h1 := (pullbackPushforwardAdjunction f).unit.naturality (smulHom s M)
  dsimp only [Functor.id_obj, Functor.id_map, Functor.comp_obj] at h1
  rw [Adjunction.homEquiv_unit, Adjunction.homEquiv_unit]
  erw [← h1, pushforward_map_smulHom]
  exact smulHom_comp _ _

lemma appTop_appTop_of_comp_eq_id {T P : Scheme.{u}} (e : T ⟶ P) (p : P ⟶ T) (h : e ≫ p = 𝟙 T) (d : Γ(T, ⊤)) :
    e.appTop (p.appTop d) = d := by
  rw [← CommRingCat.comp_apply, ← Scheme.Hom.comp_appTop]
  rw [h]
  simp

end AlgebraicGeometry.Scheme.Modules
p2m_reactivate "P2MW.S_AlgebraicGeometry_RelPicard_RigidifiedLineBundle_iso_eq_of_map_pullback_rigSection_comp_eq_of_surjective.AlgebraicGeometry P2MW.S_AlgebraicGeometry_RelPicard_RigidifiedLineBundle_iso_eq_of_map_pullback_rigSection_comp_eq_of_surjective.AlgebraicGeometry.Scheme P2MW.S_AlgebraicGeometry_RelPicard_RigidifiedLineBundle_iso_eq_of_map_pullback_rigSection_comp_eq_of_surjective.AlgebraicGeometry.Scheme.Modules"
p2m_reactivate "P2MW.S_AlgebraicGeometry_RelPicard_RigidifiedLineBundle_iso_eq_of_map_pullback_rigSection_comp_eq_of_surjective.AlgebraicGeometry P2MW.S_AlgebraicGeometry_RelPicard_RigidifiedLineBundle_iso_eq_of_map_pullback_rigSection_comp_eq_of_surjective.AlgebraicGeometry.Scheme"
p2m_reactivate "P2MW.S_AlgebraicGeometry_RelPicard_RigidifiedLineBundle_iso_eq_of_map_pullback_rigSection_comp_eq_of_surjective.AlgebraicGeometry"

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_RelPicard_RigidifiedLineBundle_iso_eq_of_map_pullback_rigSection_comp_eq_of_surjective.AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra"
open _root_.AlgebraicGeometry.Scheme.Modules _root_.P2MW.S_AlgebraicGeometry_RelPicard_RigidifiedLineBundle_iso_eq_of_map_pullback_rigSection_comp_eq_of_surjective.AlgebraicGeometry.Scheme.Modules in

theorem solution
    (R : Type u) [CommRing R] {C : Scheme.{u}} (c : C ⟶ Spec (CommRingCat.of R))
    (ε : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) c)
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (hp : Function.Surjective (pullback.snd c t).appTop)
    (M M' : RigidifiedLineBundle c ε t)
    (α : (Scheme.Modules.pullback (rigSection c t ε)).obj M.L ≅ SheafOfModules.unit T.ringCatSheaf)
    (α' : (Scheme.Modules.pullback (rigSection c t ε)).obj M'.L ≅ SheafOfModules.unit T.ringCatSheaf)
    (φ ψ : M.L ≅ M'.L)
    (hφ : (Scheme.Modules.pullback (rigSection c t ε)).mapIso φ ≪≫ α' = α)
    (hψ : (Scheme.Modules.pullback (rigSection c t ε)).mapIso ψ ≪≫ α' = α) :
    φ = ψ := by
  have hep : rigSection c t ε ≫ pullback.snd c t = 𝟙 T := pullback.lift_snd _ _ _

  have hF : (Scheme.Modules.pullback (rigSection c t ε)).map φ.hom =
      (Scheme.Modules.pullback (rigSection c t ε)).map ψ.hom := by
    have h := congrArg Iso.hom (hφ.trans hψ.symm)
    simp only [Iso.trans_hom] at h
    simpa using h =≫ α'.inv

  have hγ : (Scheme.Modules.pullback (rigSection c t ε)).map (φ.hom ≫ ψ.inv) = 𝟙 _ := by
    rw [Functor.map_comp, hF, ← Functor.map_comp, Iso.hom_inv_id, CategoryTheory.Functor.map_id]

  obtain ⟨s, hs, -⟩ :=
    AlgebraicGeometry.Scheme.Modules.IsInvertible.existsUnique_app_eq_smul M.isInvertible (φ.hom ≫ ψ.inv)
  have hγs : φ.hom ≫ ψ.inv = smulHom s M.L := by
    ext U x
    exact hs U x

  have h1 : (rigSection c t ε).appTop s = 1 := by
    have h := hγ
    rw [hγs, pullback_map_smulHom] at h
    have h' : smulHom ((rigSection c t ε).appTop s) (unitModule T) = 𝟙 _ := by
      have hc := smulHom_comp ((rigSection c t ε).appTop s) α.hom
      rw [h, Category.id_comp] at hc
      calc smulHom ((rigSection c t ε).appTop s) (unitModule T)
          = α.inv ≫ α.hom ≫ smulHom ((rigSection c t ε).appTop s) (unitModule T) := by simp
        _ = 𝟙 _ := by rw [← hc, Iso.inv_hom_id]
    have h'' := congrArg (fun u => toΓ (Scheme.Modules.Hom.app u ⊤ (unitOne ⊤))) h'
    simp only [smulHom_app_apply, resTop_top, Scheme.Modules.Hom.id_app] at h''
    have h3 : ((rigSection c t ε).appTop s * 1 : Γ(T, ⊤)) = 1 := h''
    simpa using h3

  obtain ⟨d, hd⟩ := hp s
  have hd1 : d = 1 := by
    rw [← appTop_appTop_of_comp_eq_id _ _ hep d, hd, h1]
  have hs1 : s = 1 := by rw [← hd, hd1, map_one]

  rw [hs1, smulHom_one] at hγs
  ext : 1
  simpa using hγs =≫ ψ.hom
