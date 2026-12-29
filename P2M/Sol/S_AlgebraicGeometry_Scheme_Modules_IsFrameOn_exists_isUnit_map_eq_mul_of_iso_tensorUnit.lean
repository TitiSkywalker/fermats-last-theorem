module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_ModulesSectionsTensor
public import Definitions.Def_AlgebraicGeometry_ModulesIhomSections
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsFrameOn_of_iSup
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsFrameOn_exists_isUnit_smul_eq
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsFrameOn_existsUnique_ihomEval_eq
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_isIso_of_isFrameOn_of_iSup_eq_top
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsFrameOn_tensorSections
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_IsFrameOn_exists_isUnit_map_eq_mul_of_iso_tensorUnit

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.MonoidalCategory Opposite TopologicalSpace AlgebraicGeometry"
open AlgebraicGeometry.Scheme.Modules

namespace TwoChartCocycle

variable {X : Scheme.{u}}

noncomputable abbrev res (M : X.Modules) {V W : X.Opens} (h : W ≤ V) : Γ(M, V) → Γ(M, W) :=
  fun y => M.presheaf.map (homOfLE h).op y
noncomputable abbrev rO {V W : X.Opens} (h : W ≤ V) : Γ(X, V) → Γ(X, W) :=
  fun g => X.presheaf.map (homOfLE h).op g

theorem res_res (M : X.Modules) {V₁ V₂ V₃ : X.Opens} (h₂₁ : V₂ ≤ V₁) (h₃₂ : V₃ ≤ V₂) (y : Γ(M, V₁)) :
    res M h₃₂ (res M h₂₁ y) = res M (h₃₂.trans h₂₁) y := by
  change (M.presheaf.map (homOfLE h₂₁).op ≫ M.presheaf.map (homOfLE h₃₂).op) y = _
  rw [← Functor.map_comp]; rfl

theorem res_smul (M : X.Modules) {V W : X.Opens} (h : W ≤ V) (g : Γ(X, V)) (y : Γ(M, V)) :
    res M h (g • y) = rO h g • res M h y := M.map_smul (homOfLE h) g y

theorem exists_units_of_nonempty_iso_unit {L : X.Modules} {U V : X.Opens}
    {sU : Γ(L, U)} {sV : Γ(L, V)} (hsU : IsFrameOn sU U) (hsV : IsFrameOn sV V) (t : Γ(X, U ⊓ V))
    (ht : res L inf_le_left sU = t • res L inf_le_right sV) (e : L ≅ 𝟙_ X.Modules) :
    ∃ (a : Γ(X, U)) (b : Γ(X, V)), IsUnit a ∧ IsUnit b ∧
      rO (inf_le_left : U ⊓ V ≤ U) a = t * rO (inf_le_right : U ⊓ V ≤ V) b := by
  have hs : IsFrameOn (e.inv.app ⊤ (unitSection ⊤)) ⊤ :=
    (isFrameOn_unitSection (X := X) (U := ⊤) ⊤).map_iso e.symm
  set s : Γ(L, ⊤) := e.inv.app ⊤ (unitSection ⊤)
  have hsU0 : IsFrameOn (res L (le_top : U ≤ ⊤) s) U := (hs.map (homOfLE le_top)).mono le_top
  have hsV0 : IsFrameOn (res L (le_top : V ≤ ⊤) s) V := (hs.map (homOfLE le_top)).mono le_top
  obtain ⟨a, ha, hsa⟩ := IsFrameOn.exists_isUnit_smul_eq hsU0 hsU (le_refl U) (le_refl U)
  obtain ⟨b, hb, hsb⟩ := IsFrameOn.exists_isUnit_smul_eq hsV0 hsV (le_refl V) (le_refl V)
  refine ⟨a, b, ha, hb, ?_⟩

  have hsa' : rO (inf_le_left : U ⊓ V ≤ U) a • res L (le_top : U ⊓ V ≤ ⊤) s = res L inf_le_left sU := by
    have := congrArg (res L (inf_le_left : U ⊓ V ≤ U)) hsa
    rw [res_smul, res_res, res_res, res_res] at this
    exact this
  have hsb' : rO (inf_le_right : U ⊓ V ≤ V) b • res L (le_top : U ⊓ V ≤ ⊤) s = res L inf_le_right sV := by
    have := congrArg (res L (inf_le_right : U ⊓ V ≤ V)) hsb
    rw [res_smul, res_res, res_res, res_res] at this
    exact this

  apply (hs (le_top : U ⊓ V ≤ ⊤) le_top).1
  change rO inf_le_left a • res L le_top s = (t * rO inf_le_right b) • res L le_top s
  rw [hsa', mul_smul, hsb', ht]

end TwoChartCocycle

open AlgebraicGeometry AlgebraicGeometry.Scheme.Modules in
set_option maxHeartbeats 1600000 in
theorem solution
    {X : Scheme.{u}} {L : X.Modules} {U V : X.Opens}
    {sU : Γ(L, U)} {sV : Γ(L, V)} (hsU : Scheme.Modules.IsFrameOn sU U) (hsV : Scheme.Modules.IsFrameOn sV V)
    (t : Γ(X, U ⊓ V))
    (ht : L.presheaf.map (homOfLE (inf_le_left : U ⊓ V ≤ U)).op sU =
      t • L.presheaf.map (homOfLE (inf_le_right : U ⊓ V ≤ V)).op sV) (e : L ≅ 𝟙_ X.Modules) :
    ∃ (a : Γ(X, U)) (b : Γ(X, V)), IsUnit a ∧ IsUnit b ∧
      X.presheaf.map (homOfLE (inf_le_left : U ⊓ V ≤ U)).op a =
        t * X.presheaf.map (homOfLE (inf_le_right : U ⊓ V ≤ V)).op b :=
  TwoChartCocycle.exists_units_of_nonempty_iso_unit hsU hsV t ht e
