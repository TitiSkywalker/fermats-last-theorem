module
public import Mathlib
public import Definitions.Def_ModularCurve_DRModelPackageLevel
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Definitions.Def_AlgebraicGeometry_RelPicardPullback
public import Definitions.Def_AlgebraicGeometry_ModulesRigidify
public import Definitions.Def_AlgebraicGeometry_ModulesNormModule
public import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_DRModelPackageLevel_eq_of_isClosed_of_comp_one_fibreMap0_pi_apply_eq
set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve ModularCurve P2MW.S_ModularCurve_DRModelPackageLevel_eq_of_isClosed_of_comp_one_fibreMap0_pi_apply_eq.ModularCurve ModularCurve.DRLevel"

namespace ModularCurve
p2m_export "ModularCurve" "DRModelPackageLevel arithFrobC"
namespace DRModelPackageLevel
p2m_export "ModularCurve.DRModelPackageLevel" "efib Mfib comp efib_iso π comp1_pi_place"
namespace Radicial
p2m_open "ModularCurve.DRModelPackageLevel ModularCurve"

universe u

theorem mem_closedPoints_inv_apply {X Y : Scheme.{u}} (e : X ⟶ Y) [IsIso e] (y : Y)
    (hy : IsClosed ({y} : Set Y)) : (inv e).base y ∈ closedPoints X := by
  rw [mem_closedPoints_iff]
  have : (inv e).base y = (Scheme.homeoOfIso (asIso e)).symm y := rfl
  rw [this, ← Set.image_singleton]
  exact (Scheme.homeoOfIso (asIso e)).symm.isClosed_image.2 hy

theorem apply_inv_apply {X Y : Scheme.{u}} (e : X ⟶ Y) [IsIso e] (y : Y) : e.base ((inv e).base y) = y := by
  change (inv e ≫ e).base y = y
  rw [IsIso.inv_hom_id]
  rfl

end ModularCurve.DRModelPackageLevel.Radicial

theorem solution
    (N₀ p : ℕ) [NeZero N₀] [Fact p.Prime] (hpN₀ : ¬ p ∣ N₀) (𝔓 : DRModelPackageLevel N₀ p hpN₀)
    (κ : Type) [Field κ] [CharP κ p] [IsAlgClosed κ] [DecidableEq κ] (toκ : R p →+* κ)
    (x₁ x₂ : ↥(fibre0 (N₀ := N₀) toκ)) (h₁ : IsClosed ({x₁} : Set ↥(fibre0 (N₀ := N₀) toκ)))
    (h₂ : IsClosed ({x₂} : Set ↥(fibre0 (N₀ := N₀) toκ)))
    (h : (𝔓.comp κ toκ 1 ≫ fibreMap0 𝔓.π toκ).base x₁ = (𝔓.comp κ toκ 1 ≫ fibreMap0 𝔓.π toκ).base x₂) :
    x₁ = x₂ := by
  haveI : IsIso (𝔓.efib κ toκ) := 𝔓.efib_iso κ toκ

  have hP₁ : (inv (𝔓.efib κ toκ)).base x₁ ∈ closedPoints (𝔓.Mfib κ toκ).C :=
    ModularCurve.DRModelPackageLevel.Radicial.mem_closedPoints_inv_apply (𝔓.efib κ toκ) x₁ h₁
  have hP₂ : (inv (𝔓.efib κ toκ)).base x₂ ∈ closedPoints (𝔓.Mfib κ toκ).C :=
    ModularCurve.DRModelPackageLevel.Radicial.mem_closedPoints_inv_apply (𝔓.efib κ toκ) x₂ h₂
  obtain ⟨k₁, hk₁⟩ := 𝔓.comp1_pi_place κ toκ ⟨_, hP₁⟩
  obtain ⟨k₂, hk₂⟩ := 𝔓.comp1_pi_place κ toκ ⟨_, hP₂⟩

  have hread : ∀ y : ↥(fibre0 (N₀ := N₀) toκ),
      (𝔓.efib κ toκ ≫ 𝔓.comp κ toκ 1 ≫ fibreMap0 𝔓.π toκ).base ((inv (𝔓.efib κ toκ)).base y) =
        (𝔓.comp κ toκ 1 ≫ fibreMap0 𝔓.π toκ).base y := fun y => by
    change (𝔓.comp κ toκ 1 ≫ fibreMap0 𝔓.π toκ).base ((𝔓.efib κ toκ).base ((inv (𝔓.efib κ toκ)).base y)) = _
    rw [ModularCurve.DRModelPackageLevel.Radicial.apply_inv_apply]
  have heq : arithFrobC p κ N₀ • (𝔓.Mfib κ toκ).placeOfPoint ⟨_, hP₁⟩ =
      arithFrobC p κ N₀ • (𝔓.Mfib κ toκ).placeOfPoint ⟨_, hP₂⟩ := by
    rw [← hk₁, ← hk₂]
    congr 2
    dsimp only
    rw [hread, hread, h]
  have hPP : (⟨_, hP₁⟩ : closedPoints (𝔓.Mfib κ toκ).C) = ⟨_, hP₂⟩ :=
    (𝔓.Mfib κ toκ).placeOfPoint_bijective.1 (smul_left_cancel _ heq)
  have hx := congrArg (fun P : closedPoints (𝔓.Mfib κ toκ).C => (𝔓.efib κ toκ).base P.1) hPP
  simpa only [ModularCurve.DRModelPackageLevel.Radicial.apply_inv_apply] using hx
