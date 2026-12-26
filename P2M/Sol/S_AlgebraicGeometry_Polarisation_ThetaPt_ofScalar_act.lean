module
public import Definitions.Def_AlgebraicGeometry_ThetaGroupLaw
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_pullbackComp_hom_app_pullbackLocalSection
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Polarisation_ThetaPt_ofScalar_act

set_option autoImplicit false

noncomputable section

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_Polarisation_ThetaPt_ofScalar_act.AlgebraicGeometry NeronModelInfra GoodReductionJacobian TopologicalSpace Opposite AlgebraicGeometry.Polarisation P2MW.S_AlgebraicGeometry_Polarisation_ThetaPt_ofScalar_act.AlgebraicGeometry.Polarisation"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Modules.pullback Scheme.Modules.Hom.comp_app Scheme.Modules.Hom Spec Scheme Scheme.Modules.Hom.id_app Scheme.Modules Scheme.Modules.homothety Polarisation.ThetaPt Scheme.Modules.fibration"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "Modules.pullback Hom.id_app Hom Γ Modules.Hom.comp_app Modules.Hom Modules.Hom.id_app Hom.comp_app Modules Opens Modules.homothety Modules.fibration"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "pushforward pullback Hom.comp_app pushforwardId pushforwardId_inv_app_app Hom pushforward_map_app Hom.id_app pullbackCongr pullbackPushforwardAdjunction pullbackId conjugateEquiv_pullbackId_hom pullbackComp topRes_top homothety homothety_app homothetyIso pullbackLocalSection pullbackLocalSection_def pullbackLocalSection_app fibration pullbackComp_hom_app_pullbackLocalSection"
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"

namespace Hom p2m_export "AlgebraicGeometry.Scheme.Modules.Hom" "comp_app id_app app" end Hom
theorem pullbackId_hom_app_app_pullbackLocalSection {X : Scheme.{0}} (M : X.Modules) (U : X.Opens) (s : Γ(M, U)) :
    ((pullbackId X).hom.app M).app ((𝟙 X) ⁻¹ᵁ U) (pullbackLocalSection (𝟙 X) s) = s := by
  have h := unit_conjugateEquiv (CategoryTheory.Adjunction.id (C := X.Modules)) (pullbackPushforwardAdjunction (𝟙 X))
    (pullbackId X).hom M
  rw [conjugateEquiv_pullbackId_hom] at h
  have h2 : (CategoryTheory.Adjunction.id.unit.app M ≫ (pushforwardId X).inv.app ((𝟭 X.Modules).obj M)).app U s =
      ((pullbackPushforwardAdjunction (𝟙 X)).unit.app M ≫ (pushforward (𝟙 X)).map ((pullbackId X).hom.app M)).app U s := by
    rw [h]
  rw [Scheme.Modules.Hom.comp_app, Scheme.Modules.Hom.comp_app] at h2
  change ((pushforwardId X).inv.app ((𝟭 X.Modules).obj M)).app U ((CategoryTheory.Adjunction.id.unit.app M).app U s) =
    ((pushforward (𝟙 X)).map ((pullbackId X).hom.app M)).app U
      (((pullbackPushforwardAdjunction (𝟙 X)).unit.app M).app U s) at h2
  rw [pushforward_map_app, pushforwardId_inv_app_app, ← pullbackLocalSection_def] at h2
  exact h2.symm

theorem pullbackCongr_hom_app_top_pullbackLocalSection {X Y : Scheme.{0}} {a b : X ⟶ Y} (h : a = b)
    (M : Y.Modules) (s : Γ(M, ⊤)) :
    ((pullbackCongr h).hom.app M).app ⊤ (pullbackLocalSection a s : Γ((Scheme.Modules.pullback a).obj M, ⊤)) =
      (pullbackLocalSection b s : Γ((Scheme.Modules.pullback b).obj M, ⊤)) := by
  subst h
  simp [pullbackCongr]

theorem pullbackId_hom_app_top_pullbackLocalSection {X : Scheme.{0}} (M : X.Modules) (s : Γ(M, ⊤)) :
    ((pullbackId X).hom.app M).app ⊤ (pullbackLocalSection (𝟙 X) s : Γ((Scheme.Modules.pullback (𝟙 X)).obj M, ⊤)) = s :=
  pullbackId_hom_app_app_pullbackLocalSection M ⊤ s

namespace fibration
p2m_export "AlgebraicGeometry.Scheme.Modules.fibration" "transIso reflIso"
p2m_open "AlgebraicGeometry.Scheme.Modules.fibration"

variable {X : Scheme.{0}} (M : X.Modules)

def actOf (a : X ⟶ X) (φ : (Scheme.Modules.pullback a).obj M ≅ M) (s : Γ(M, ⊤)) : Γ(M, ⊤) :=
  (φ.hom.app (a ⁻¹ᵁ ⊤) (pullbackLocalSection a s) : Γ(M, a ⁻¹ᵁ ⊤))

theorem actOf_eq (a : X ⟶ X) (φ : (Scheme.Modules.pullback a).obj M ≅ M) (s : Γ(M, ⊤)) :
    actOf M a φ s = φ.hom.app ⊤ (pullbackLocalSection a s : Γ((Scheme.Modules.pullback a).obj M, ⊤)) := rfl

theorem actOf_reflIso_trans (e : X ≅ X) (h : e.hom = 𝟙 X) (α : M ≅ M) (s : Γ(M, ⊤)) :
    actOf M e.hom (reflIso M e h ≪≫ α) s = α.hom.app ⊤ s := by
  rw [actOf_eq]
  simp only [reflIso, Iso.trans_hom, Iso.app_hom]
  change α.hom.app ⊤ ((((pullbackId X).hom.app M).app ⊤
    ((((pullbackCongr h).hom.app M).app ⊤ (pullbackLocalSection e.hom s : Γ((Scheme.Modules.pullback e.hom).obj M, ⊤)))))) = _
  rw [pullbackCongr_hom_app_top_pullbackLocalSection h, pullbackId_hom_app_top_pullbackLocalSection]

theorem actOf_reflIso_trans_homothetyIso (e : X ≅ X) (h : e.hom = 𝟙 X) (u : Γ(X, ⊤)ˣ) (s : Γ(M, ⊤)) :
    actOf M e.hom (reflIso M e h ≪≫ homothetyIso M u) s = (u : Γ(X, ⊤)) • s := by
  rw [actOf_reflIso_trans]
  change (homothety M (u : Γ(X, ⊤))).app ⊤ s = _
  rw [homothety_app, topRes_top]

end fibration

end AlgebraicGeometry.Scheme.Modules

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Modules.pullback Scheme.Modules.Hom.comp_app Scheme.Modules.Hom Spec Scheme Scheme.Modules.Hom.id_app Scheme.Modules Scheme.Modules.homothety Polarisation.ThetaPt Scheme.Modules.fibration"
namespace Polarisation
p2m_export "AlgebraicGeometry.Polarisation" "translate_one translateIso ThetaPt.ofUnit ThetaPt.ofScalar ThetaPt.ofScalar_eq translate ThetaPt ThetaPt.act baseScalar SchrodingerFrame"
namespace ThetaPt
p2m_export "AlgebraicGeometry.Polarisation.ThetaPt" "one inv ofUnit ofScalar ofScalar_eq act pt iso"
p2m_open "AlgebraicGeometry.Polarisation.ThetaPt AlgebraicGeometry.Polarisation AlgebraicGeometry"

variable {S : Type} [CommRing S] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of S)} {L : RelativeGroupLaw S f}
variable {𝓛 : A.Modules} {R : Type} [CommRing R] {t : Spec (CommRingCat.of R) ⟶ Spec (CommRingCat.of S)}

theorem act_eq_actOf (θ : ThetaPt f L 𝓛 t) (s : Γ((Scheme.Modules.pullback (pullback.fst f t)).obj 𝓛, ⊤)) :
    θ.act s = Scheme.Modules.fibration.actOf _ (translate f L t θ.pt) θ.iso s := rfl

end AlgebraicGeometry.Polarisation.ThetaPt

theorem solution
    {S : Type} [CommRing S] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of S)} {L : RelativeGroupLaw S f}
    {𝓛 : A.Modules} {R : Type} [CommRing R] {t : Spec (CommRingCat.of R) ⟶ Spec (CommRingCat.of S)}
    (c : Rˣ) (s : Γ((Scheme.Modules.pullback (pullback.fst f t)).obj 𝓛, ⊤)) :
    (ThetaPt.ofScalar c : ThetaPt f L 𝓛 t).act s = baseScalar f t c • s := by
  have hu : ∀ (u : Γ(pullback f t, ⊤)ˣ), (ThetaPt.ofUnit u : ThetaPt f L 𝓛 t).act s = (u : Γ(pullback f t, ⊤)) • s := by
    intro u
    rw [ThetaPt.act_eq_actOf]
    exact Scheme.Modules.fibration.actOf_reflIso_trans_homothetyIso _ (translateIso f L t (L.one t)) (translate_one f L t) u s
  rw [ThetaPt.ofScalar_eq, hu, Units.coe_map]
  rfl

end
