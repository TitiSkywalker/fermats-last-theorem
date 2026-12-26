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
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_IsFrameOn_nonempty_iso_of_map_eq_smul_of_map_eq_smul

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.MonoidalCategory Opposite TopologicalSpace AlgebraicGeometry"
open AlgebraicGeometry.Scheme.Modules

namespace TwoChartCocycle

variable {X : Scheme.{u}}

noncomputable abbrev res (M : X.Modules) {V W : X.Opens} (h : W ≤ V) : Γ(M, V) → Γ(M, W) :=
  fun y => M.presheaf.map (homOfLE h).op y
theorem res_res (M : X.Modules) {V₁ V₂ V₃ : X.Opens} (h₂₁ : V₂ ≤ V₁) (h₃₂ : V₃ ≤ V₂) (y : Γ(M, V₁)) :
    res M h₃₂ (res M h₂₁ y) = res M (h₃₂.trans h₂₁) y := by
  change (M.presheaf.map (homOfLE h₂₁).op ≫ M.presheaf.map (homOfLE h₃₂).op) y = _
  rw [← Functor.map_comp]; rfl

theorem map_le_refl (M : X.Modules) {V : X.Opens} (y : Γ(M, V)) :
    M.presheaf.map (homOfLE (le_refl V)).op y = y := by
  rw [Subsingleton.elim (homOfLE (le_refl V)) (𝟙 V), op_id, M.presheaf.map_id]; rfl

def U2 (U V : X.Opens) : Bool → X.Opens := fun b => cond b V U

theorem iSup_U2 (U V : X.Opens) : iSup (U2 U V) = U ⊔ V := by
  apply le_antisymm
  · exact iSup_le fun b => by cases b <;> simp [U2]
  · exact sup_le (le_iSup (U2 U V) false) (le_iSup (U2 U V) true)

theorem nonempty_iso_of_same_transition {L L' : X.Modules} {U V : X.Opens} (hUV : U ⊔ V = ⊤)
    {sU : Γ(L, U)} {sV : Γ(L, V)} (hsU : IsFrameOn sU U) (hsV : IsFrameOn sV V)
    {sU' : Γ(L', U)} {sV' : Γ(L', V)} (hsU' : IsFrameOn sU' U) (hsV' : IsFrameOn sV' V)
    (t : Γ(X, U ⊓ V))
    (ht : res L inf_le_left sU = t • res L inf_le_right sV)
    (ht' : res L' inf_le_left sU' = t • res L' inf_le_right sV') :
    Nonempty (L ≅ L') := by
  classical

  have hsVW : IsFrameOn (res L (inf_le_right : U ⊓ V ≤ V) sV) (U ⊓ V) := (hsV.map (homOfLE inf_le_right)).mono inf_le_right
  have hsUW : IsFrameOn (res L (inf_le_left : U ⊓ V ≤ U) sU) (U ⊓ V) := (hsU.map (homOfLE inf_le_left)).mono inf_le_left

  have htu : IsUnit t := by
    obtain ⟨w, hw, hws⟩ := IsFrameOn.exists_isUnit_smul_eq hsVW hsUW (le_refl _) (le_refl _)
    have : w = t := by
      apply (hsVW (le_refl _) (le_refl _)).1
      change w • L.presheaf.map (homOfLE (le_refl _)).op (res L inf_le_right sV) =
        t • L.presheaf.map (homOfLE (le_refl _)).op (res L inf_le_right sV)
      rw [hws, map_le_refl, map_le_refl]
      exact ht
    rw [← this]; exact hw

  obtain ⟨θU, hθU, -⟩ := IsFrameOn.existsUnique_ihomEval_eq hsU sU'
  obtain ⟨θV, hθV, -⟩ := IsFrameOn.existsUnique_ihomEval_eq hsV sV'
  let H : X.Modules := (ihom L).obj L'

  have hU' : ihomEval L L' (U ⊓ V) (res L inf_le_right sV) (res H (inf_le_left : U ⊓ V ≤ U) θU) =
      res L' inf_le_right sV' := by
    have h1 : ihomEval L L' (U ⊓ V) (res L inf_le_left sU) (res H (inf_le_left : U ⊓ V ≤ U) θU) =
        res L' inf_le_left sU' := by
      rw [← hθU]; exact (map_ihomEval (M := L) (N := L') (homOfLE inf_le_left) sU θU).symm
    rw [ht, ht', ihomEval_smul_left] at h1
    exact (htu.smul_left_cancel).mp h1
  have hV' : ihomEval L L' (U ⊓ V) (res L inf_le_right sV) (res H (inf_le_right : U ⊓ V ≤ V) θV) =
      res L' inf_le_right sV' := by
    rw [← hθV]; exact (map_ihomEval (M := L) (N := L') (homOfLE inf_le_right) sV θV).symm
  have hagree : res H (inf_le_left : U ⊓ V ≤ U) θU = res H (inf_le_right : U ⊓ V ≤ V) θV :=
    (IsFrameOn.existsUnique_ihomEval_eq hsVW (res L' inf_le_right sV')).unique hU' hV'

  let FH : TopCat.Sheaf Ab X.carrier := ⟨H.presheaf, H.isSheaf⟩
  let sf : ∀ i : Bool, FH.1.obj (op (U2 U V i)) := fun i => match i with
    | false => θU
    | true => θV
  have hcomp : TopCat.Presheaf.IsCompatible FH.1 (U2 U V) sf := by
    intro i j
    cases i <;> cases j
    · rfl
    · exact hagree
    · change res H (inf_le_left : V ⊓ U ≤ V) θV = res H (inf_le_right : V ⊓ U ≤ U) θU
      have hVU : V ⊓ U ≤ U ⊓ V := le_of_eq (inf_comm V U)
      rw [show res H (inf_le_left : V ⊓ U ≤ V) θV = res H hVU (res H inf_le_right θV) from (res_res H _ _ _).symm,
        show res H (inf_le_right : V ⊓ U ≤ U) θU = res H hVU (res H inf_le_left θU) from (res_res H _ _ _).symm,
        hagree]
    · rfl
  have hcov : (⊤ : X.Opens) ≤ iSup (U2 U V) := by rw [iSup_U2, hUV]
  obtain ⟨Θ, hΘ, -⟩ := FH.existsUnique_gluing' (U2 U V) ⊤ (fun i => homOfLE le_top) hcov sf hcomp
  let μ : L ⟶ L' := ihomGlobalSectionsEquiv L L' Θ
  have hμU : μ.app U sU = sU' := by
    rw [ihomGlobalSectionsEquiv_app_apply]
    have : H.presheaf.map (homOfLE le_top).op Θ = θU := hΘ false
    rw [this]; exact hθU
  have hμV : μ.app V sV = sV' := by
    rw [ihomGlobalSectionsEquiv_app_apply]
    have : H.presheaf.map (homOfLE le_top).op Θ = θV := hΘ true
    rw [this]; exact hθV
  haveI : IsIso μ := isIso_of_isFrameOn_of_iSup_eq_top μ (U2 U V) (by rw [iSup_U2, hUV])
    (fun i => match i with | false => sU | true => sV) (fun i => match i with | false => sU' | true => sV')
    (fun i => by cases i; exacts [hsU, hsV]) (fun i => by cases i; exacts [hsU', hsV'])
    (fun i => by cases i; exacts [hμU, hμV])
  exact ⟨asIso μ⟩

end TwoChartCocycle

open AlgebraicGeometry AlgebraicGeometry.Scheme.Modules in
set_option maxHeartbeats 1600000 in
theorem solution
    {X : Scheme.{u}} {L L' : X.Modules} {U V : X.Opens} (hUV : U ⊔ V = ⊤)
    {sU : Γ(L, U)} {sV : Γ(L, V)} (hsU : Scheme.Modules.IsFrameOn sU U) (hsV : Scheme.Modules.IsFrameOn sV V)
    {sU' : Γ(L', U)} {sV' : Γ(L', V)} (hsU' : Scheme.Modules.IsFrameOn sU' U) (hsV' : Scheme.Modules.IsFrameOn sV' V)
    (t : Γ(X, U ⊓ V))
    (ht : L.presheaf.map (homOfLE (inf_le_left : U ⊓ V ≤ U)).op sU =
      t • L.presheaf.map (homOfLE (inf_le_right : U ⊓ V ≤ V)).op sV)
    (ht' : L'.presheaf.map (homOfLE (inf_le_left : U ⊓ V ≤ U)).op sU' =
      t • L'.presheaf.map (homOfLE (inf_le_right : U ⊓ V ≤ V)).op sV') :
    Nonempty (L ≅ L') :=
  TwoChartCocycle.nonempty_iso_of_same_transition hUV hsU hsV hsU' hsV' t ht ht'
