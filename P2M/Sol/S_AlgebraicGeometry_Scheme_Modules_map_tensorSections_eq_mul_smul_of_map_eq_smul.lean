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
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_map_tensorSections_eq_mul_smul_of_map_eq_smul

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.MonoidalCategory Opposite TopologicalSpace AlgebraicGeometry"
open AlgebraicGeometry.Scheme.Modules

namespace TwoChartCocycle

variable {X : Scheme.{u}}

noncomputable abbrev res (M : X.Modules) {V W : X.Opens} (h : W ≤ V) : Γ(M, V) → Γ(M, W) :=
  fun y => M.presheaf.map (homOfLE h).op y
theorem res_tensorSections_eq_mul_smul {L L' : X.Modules} {U V : X.Opens}
    (sU : Γ(L, U)) (sV : Γ(L, V)) (sU' : Γ(L', U)) (sV' : Γ(L', V)) (t t' : Γ(X, U ⊓ V))
    (ht : res L inf_le_left sU = t • res L inf_le_right sV)
    (ht' : res L' inf_le_left sU' = t' • res L' inf_le_right sV') :
    res (L ⊗ L') (inf_le_left : U ⊓ V ≤ U) (tensorSections sU sU') =
      (t * t') • res (L ⊗ L') (inf_le_right : U ⊓ V ≤ V) (tensorSections sV sV') := by
  change (L ⊗ L').presheaf.map (homOfLE inf_le_left).op (tensorSections sU sU') =
    (t * t') • (L ⊗ L').presheaf.map (homOfLE inf_le_right).op (tensorSections sV sV')
  rw [map_homOfLE_tensorSections, map_homOfLE_tensorSections]
  change tensorSections (res L inf_le_left sU) (res L' inf_le_left sU') =
    (t * t') • tensorSections (res L inf_le_right sV) (res L' inf_le_right sV')
  rw [ht, ht', tensorSections_smul_left, tensorSections_smul_right, smul_smul]

end TwoChartCocycle

open AlgebraicGeometry AlgebraicGeometry.Scheme.Modules in
set_option maxHeartbeats 1600000 in
theorem solution
    {X : Scheme.{u}} {L L' : X.Modules} {U V : X.Opens}
    (sU : Γ(L, U)) (sV : Γ(L, V)) (sU' : Γ(L', U)) (sV' : Γ(L', V)) (t t' : Γ(X, U ⊓ V))
    (ht : L.presheaf.map (homOfLE (inf_le_left : U ⊓ V ≤ U)).op sU =
      t • L.presheaf.map (homOfLE (inf_le_right : U ⊓ V ≤ V)).op sV)
    (ht' : L'.presheaf.map (homOfLE (inf_le_left : U ⊓ V ≤ U)).op sU' =
      t' • L'.presheaf.map (homOfLE (inf_le_right : U ⊓ V ≤ V)).op sV') :
    (L ⊗ L').presheaf.map (homOfLE (inf_le_left : U ⊓ V ≤ U)).op (Scheme.Modules.tensorSections sU sU') =
      (t * t') • (L ⊗ L').presheaf.map (homOfLE (inf_le_right : U ⊓ V ≤ V)).op
        (Scheme.Modules.tensorSections sV sV') :=
  TwoChartCocycle.res_tensorSections_eq_mul_smul sU sV sU' sV' t t' ht ht'
