import Mathlib
import Definitions.Def_AlgebraicGeometry_ModulesSectionsTensor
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
