module
public import Definitions.Def_AlgebraicGeometry_ThetaGroupLaw
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_pullbackComp_hom_app_pullbackLocalSection
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Polarisation_ThetaPt_mul_act

set_option autoImplicit false

noncomputable section

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_Polarisation_ThetaPt_mul_act.AlgebraicGeometry NeronModelInfra GoodReductionJacobian TopologicalSpace Opposite AlgebraicGeometry.Polarisation P2MW.S_AlgebraicGeometry_Polarisation_ThetaPt_mul_act.AlgebraicGeometry.Polarisation"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Modules.pullback Scheme.Modules.Hom.comp_app Scheme.Modules.Hom Spec Scheme Scheme.Modules.Hom.id_app Scheme.Modules Polarisation.ThetaPt Scheme.Modules.fibration"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "Modules.pullback Hom.id_app Hom Γ Modules.Hom.comp_app Modules.Hom Modules.Hom.id_app Hom.comp_app Modules Opens Modules.fibration"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "pushforward pullback Hom.comp_app pushforwardId pushforwardId_inv_app_app Hom pushforward_map_app Hom.id_app pullbackCongr pullbackPushforwardAdjunction pullbackId conjugateEquiv_pullbackId_hom pullbackComp topRes_top homothety homothety_app homothetyIso pullbackLocalSection pullbackLocalSection_def pullbackLocalSection_app fibration pullbackComp_hom_app_pullbackLocalSection"
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"

namespace Hom p2m_export "AlgebraicGeometry.Scheme.Modules.Hom" "comp_app id_app app" end Hom
theorem pullbackComp_inv_app_app_pullbackLocalSection {X Y Z : Scheme.{0}} (a₁ : X ⟶ Y) (a₂ : Y ⟶ Z)
    (M : Z.Modules) (U : Z.Opens) (s : Γ(M, U)) :
    ((pullbackComp a₁ a₂).inv.app M).app (a₁ ⁻¹ᵁ (a₂ ⁻¹ᵁ U))
        (pullbackLocalSection (a₁ ≫ a₂) s : Γ((Scheme.Modules.pullback (a₁ ≫ a₂)).obj M, a₁ ⁻¹ᵁ (a₂ ⁻¹ᵁ U))) =
      pullbackLocalSection a₁ (pullbackLocalSection a₂ s) := by
  have hiso : ((pullbackComp a₁ a₂).hom.app M).app (a₁ ⁻¹ᵁ (a₂ ⁻¹ᵁ U)) ≫
      ((pullbackComp a₁ a₂).inv.app M).app (a₁ ⁻¹ᵁ (a₂ ⁻¹ᵁ U)) = 𝟙 _ := by
    rw [← Scheme.Modules.Hom.comp_app, Iso.hom_inv_id_app, Scheme.Modules.Hom.id_app]
  have h2 : ((pullbackComp a₁ a₂).inv.app M).app (a₁ ⁻¹ᵁ (a₂ ⁻¹ᵁ U))
      (((pullbackComp a₁ a₂).hom.app M).app (a₁ ⁻¹ᵁ (a₂ ⁻¹ᵁ U))
        (pullbackLocalSection a₁ (pullbackLocalSection a₂ s))) =
      pullbackLocalSection a₁ (pullbackLocalSection a₂ s) :=
    ConcreteCategory.congr_hom hiso (pullbackLocalSection a₁ (pullbackLocalSection a₂ s))
  rw [pullbackComp_hom_app_pullbackLocalSection] at h2
  exact h2

theorem pullbackCongr_hom_app_top_pullbackLocalSection {X Y : Scheme.{0}} {a b : X ⟶ Y} (h : a = b)
    (M : Y.Modules) (s : Γ(M, ⊤)) :
    ((pullbackCongr h).hom.app M).app ⊤ (pullbackLocalSection a s : Γ((Scheme.Modules.pullback a).obj M, ⊤)) =
      (pullbackLocalSection b s : Γ((Scheme.Modules.pullback b).obj M, ⊤)) := by
  subst h
  simp [pullbackCongr]

theorem pullbackComp_inv_app_top_pullbackLocalSection {X Y Z : Scheme.{0}} (a₁ : X ⟶ Y) (a₂ : Y ⟶ Z)
    (M : Z.Modules) (s : Γ(M, ⊤)) :
    ((pullbackComp a₁ a₂).inv.app M).app ⊤
        (pullbackLocalSection (a₁ ≫ a₂) s : Γ((Scheme.Modules.pullback (a₁ ≫ a₂)).obj M, ⊤)) =
      (pullbackLocalSection a₁ (pullbackLocalSection a₂ s : Γ((Scheme.Modules.pullback a₂).obj M, ⊤)) :
        Γ((Scheme.Modules.pullback a₁).obj ((Scheme.Modules.pullback a₂).obj M), ⊤)) :=
  pullbackComp_inv_app_app_pullbackLocalSection a₁ a₂ M ⊤ s

theorem pullback_map_app_top_pullbackLocalSection₂ {X Y Z : Scheme.{0}} (a₁ : X ⟶ Y) (a₂ : Y ⟶ Z)
    {M : Z.Modules} {M' : Y.Modules} (φ : (Scheme.Modules.pullback a₂).obj M ⟶ M') (s : Γ(M, ⊤)) :
    ((Scheme.Modules.pullback a₁).map φ).app ⊤
        (pullbackLocalSection a₁ (pullbackLocalSection a₂ s : Γ((Scheme.Modules.pullback a₂).obj M, ⊤)) :
          Γ((Scheme.Modules.pullback a₁).obj ((Scheme.Modules.pullback a₂).obj M), ⊤)) =
      (pullbackLocalSection a₁ (φ.app ⊤ (pullbackLocalSection a₂ s : Γ((Scheme.Modules.pullback a₂).obj M, ⊤))) :
        Γ((Scheme.Modules.pullback a₁).obj M', ⊤)) :=
  (pullbackLocalSection_app a₁ φ (pullbackLocalSection a₂ s : Γ((Scheme.Modules.pullback a₂).obj M, ⊤))).symm

namespace fibration
p2m_export "AlgebraicGeometry.Scheme.Modules.fibration" "transIso reflIso"
p2m_open "AlgebraicGeometry.Scheme.Modules.fibration"

variable {X : Scheme.{0}} (M : X.Modules)

def actOf (a : X ⟶ X) (φ : (Scheme.Modules.pullback a).obj M ≅ M) (s : Γ(M, ⊤)) : Γ(M, ⊤) :=
  (φ.hom.app (a ⁻¹ᵁ ⊤) (pullbackLocalSection a s) : Γ(M, a ⁻¹ᵁ ⊤))

theorem actOf_eq (a : X ⟶ X) (φ : (Scheme.Modules.pullback a).obj M ≅ M) (s : Γ(M, ⊤)) :
    actOf M a φ s = φ.hom.app ⊤ (pullbackLocalSection a s : Γ((Scheme.Modules.pullback a).obj M, ⊤)) := rfl

theorem actOf_transIso (e₁ e₂ e₁₂ : X ≅ X) (h : e₁₂.hom = e₁.hom ≫ e₂.hom)
    (φ₁ : (Scheme.Modules.pullback e₁.hom).obj M ≅ M) (φ₂ : (Scheme.Modules.pullback e₂.hom).obj M ≅ M) (s : Γ(M, ⊤)) :
    actOf M e₁₂.hom (transIso M e₁ e₂ e₁₂ h φ₁ φ₂) s = actOf M e₁.hom φ₁ (actOf M e₂.hom φ₂ s) := by
  rw [actOf_eq, actOf_eq, actOf_eq]
  simp only [transIso, Iso.trans_hom, Iso.app_hom, Iso.symm_hom, Iso.app_inv]
  change φ₁.hom.app ⊤ (((Scheme.Modules.pullback e₁.hom).map φ₂.hom).app ⊤
    ((((pullbackComp e₁.hom e₂.hom).inv.app M).app ⊤
      ((((pullbackCongr h).hom.app M).app ⊤
        (pullbackLocalSection e₁₂.hom s : Γ((Scheme.Modules.pullback e₁₂.hom).obj M, ⊤))))))) = _
  rw [pullbackCongr_hom_app_top_pullbackLocalSection h, pullbackComp_inv_app_top_pullbackLocalSection,
    pullback_map_app_top_pullbackLocalSection₂]

end fibration

end AlgebraicGeometry.Scheme.Modules

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Modules.pullback Scheme.Modules.Hom.comp_app Scheme.Modules.Hom Spec Scheme Scheme.Modules.Hom.id_app Scheme.Modules Polarisation.ThetaPt Scheme.Modules.fibration"
namespace Polarisation
p2m_export "AlgebraicGeometry.Polarisation" "translate_mul translateIso ThetaPt.mul translate ThetaPt ThetaPt.act SchrodingerFrame SchrodingerFrame.lift_act"
namespace ThetaPt
p2m_export "AlgebraicGeometry.Polarisation.ThetaPt" "mul inv act pt iso"
p2m_open "AlgebraicGeometry.Polarisation.ThetaPt AlgebraicGeometry.Polarisation AlgebraicGeometry"

variable {S : Type} [CommRing S] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of S)} {L : RelativeGroupLaw S f}
variable {𝓛 : A.Modules} {R : Type} [CommRing R] {t : Spec (CommRingCat.of R) ⟶ Spec (CommRingCat.of S)}

theorem act_eq_actOf (θ : ThetaPt f L 𝓛 t) (s : Γ((Scheme.Modules.pullback (pullback.fst f t)).obj 𝓛, ⊤)) :
    θ.act s = Scheme.Modules.fibration.actOf _ (translate f L t θ.pt) θ.iso s := rfl

end AlgebraicGeometry.Polarisation.ThetaPt

theorem solution
    {S : Type} [CommRing S] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of S)} {L : RelativeGroupLaw S f}
    {𝓛 : A.Modules} {R : Type} [CommRing R] {t : Spec (CommRingCat.of R) ⟶ Spec (CommRingCat.of S)}
    (θ θ' : ThetaPt f L 𝓛 t) (s : Γ((Scheme.Modules.pullback (pullback.fst f t)).obj 𝓛, ⊤)) :
    (θ * θ').act s = θ.act (θ'.act s) := by
  rw [ThetaPt.act_eq_actOf, ThetaPt.act_eq_actOf, ThetaPt.act_eq_actOf]
  exact Scheme.Modules.fibration.actOf_transIso _ (translateIso f L t θ.pt) (translateIso f L t θ'.pt)
    (translateIso f L t (L.mul t θ.pt θ'.pt)) (translate_mul f L t θ.pt θ'.pt) θ.iso θ'.iso s

end
