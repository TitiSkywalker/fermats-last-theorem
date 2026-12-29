module
public import Mathlib
public import Definitions.Def_GroupCohomology_Corestriction2
public import Theorems.Thm_groupCohomology_Cores_cores_map_res_eq_index_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_exists_cor_map_res_two_eq_index_smul

set_option autoImplicit false
open CategoryTheory groupCohomology

theorem solution
    {k G : Type} [CommRing k] [Group G] (X : Rep k G) (S : Subgroup G) [S.FiniteIndex] :
    ∃ cor : groupCohomology (Rep.res S.subtype X) 2 →ₗ[k] groupCohomology X 2,
      ∀ x : groupCohomology X 2,
        cor ((groupCohomology.map S.subtype (𝟙 (Rep.res S.subtype X)) 2).hom x) = S.index • x := by
  obtain ⟨τ⟩ := (Cores.Transversal.nonempty : Nonempty (Cores.Transversal S))
  exact ⟨Cores.cores X τ, fun x => Cores.cores_map_res_eq_index_smul X S τ x⟩
