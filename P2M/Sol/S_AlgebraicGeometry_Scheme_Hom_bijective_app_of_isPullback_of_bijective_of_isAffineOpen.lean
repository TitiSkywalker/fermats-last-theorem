module

public import Mathlib
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverComap
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_Hom_bijective_app_of_isPullback_of_bijective_of_isAffineOpen

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace C2KunnethH0Aux

theorem flat_of_field {k : Type u} [Field k] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of k)) :
    Flat f := by
  haveI : Subsingleton ↥(Spec (CommRingCat.of k)) := (inferInstance : Subsingleton (PrimeSpectrum k))
  haveI : IsIntegral (Spec (CommRingCat.of k)) := inferInstance
  infer_instance

theorem bijective_appLE_top_iff {X Y : Scheme.{u}} (f : X ⟶ Y) (e : (⊤ : X.Opens) ≤ f ⁻¹ᵁ ⊤) :
    Function.Bijective (f.appLE ⊤ ⊤ e).hom ↔ Function.Bijective f.appTop.hom := by
  rw [Scheme.Hom.appLE_congr f e rfl (show (⊤ : X.Opens) = f ⁻¹ᵁ ⊤ by simp)
    (fun φ => Function.Bijective φ.hom), Scheme.Hom.appLE_eq_app]
  exact Iff.rfl

end C2KunnethH0Aux

open C2KunnethH0Aux in
theorem solution
    {k : Type u} [Field k] {X Y P : Scheme.{u}}
    (fX : X ⟶ Spec (CommRingCat.of k)) (fY : Y ⟶ Spec (CommRingCat.of k))
    [QuasiCompact fY] [IsSeparated fY]
    (hY : Function.Bijective ((Scheme.ΓSpecIso (CommRingCat.of k)).inv ≫ fY.appTop).hom)
    (p₁ : P ⟶ X) (p₂ : P ⟶ Y) (hP : IsPullback p₁ p₂ fX fY)
    (U : X.Opens) (hU : IsAffineOpen U) :
    Function.Bijective (p₁.app U).hom := by
  haveI : Flat fX := flat_of_field fX
  haveI : CompactSpace Y := QuasiCompact.compactSpace_of_compactSpace fY
  haveI : QuasiSeparatedSpace Y := quasiSeparatedSpace_of_quasiSeparated fY

  haveI : IsIso ((Scheme.ΓSpecIso (CommRingCat.of k)).inv ≫ fY.appTop) :=
    (ConcreteCategory.isIso_iff_bijective _).mpr hY
  haveI hfY : IsIso fY.appTop := IsIso.of_isIso_comp_left (Scheme.ΓSpecIso (CommRingCat.of k)).inv _
  have hUSX : U ≤ fX ⁻¹ᵁ ⊤ := le_top
  have hUST : (⊤ : Y.Opens) ≤ fY ⁻¹ᵁ ⊤ := by simp
  have hUY : p₁ ⁻¹ᵁ U = p₁ ⁻¹ᵁ U ⊓ p₂ ⁻¹ᵁ ⊤ := by simp
  haveI : IsIso (fY.appLE ⊤ ⊤ hUST) :=
    (ConcreteCategory.isIso_iff_bijective _).mpr
      ((bijective_appLE_top_iff fY hUST).mpr (ConcreteCategory.bijective_of_isIso fY.appTop))
  haveI hps := isIso_pushoutSection_of_isQuasiSeparated_of_flat_left hP hUST hUSX hUY
    (isAffineOpen_top _) hU
    (by rw [TopologicalSpace.Opens.coe_top]; exact isCompact_univ)
    (by rw [TopologicalSpace.Opens.coe_top]; exact isQuasiSeparated_univ)
  have hcomp : pushout.inl (fX.appLE ⊤ U hUSX) (fY.appLE ⊤ ⊤ hUST) ≫
      pushoutSection hP hUST hUSX hUY = p₁.appLE U (p₁ ⁻¹ᵁ U) (by simp) :=
    pushout.inl_desc _ _ _
  have hiso : IsIso (p₁.appLE U (p₁ ⁻¹ᵁ U) (by simp)) := by
    rw [← hcomp]
    infer_instance
  have := ConcreteCategory.bijective_of_isIso (p₁.appLE U (p₁ ⁻¹ᵁ U) le_rfl)
  rwa [Scheme.Hom.appLE_eq_app] at this

end S_AlgebraicGeometry_Scheme_Hom_bijective_app_of_isPullback_of_bijective_of_isAffineOpen
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Hom_bijective_app_of_isPullback_of_bijective_of_isAffineOpen.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.Scheme.Hom.bijective_app_of_isPullback_of_bijective_of_isAffineOpen
    {k : Type u} [Field k] {X Y P : Scheme.{u}}
    (fX : X ⟶ Spec (CommRingCat.of k)) (fY : Y ⟶ Spec (CommRingCat.of k))
    [QuasiCompact fY] [IsSeparated fY]
    (hY : Function.Bijective ((Scheme.ΓSpecIso (CommRingCat.of k)).inv ≫ fY.appTop).hom)
    (p₁ : P ⟶ X) (p₂ : P ⟶ Y) (hP : IsPullback p₁ p₂ fX fY)
    (U : X.Opens) (hU : IsAffineOpen U) :
    Function.Bijective (p₁.app U).hom := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Hom_bijective_app_of_isPullback_of_bijective_of_isAffineOpen.solution

end
