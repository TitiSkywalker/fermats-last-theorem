module

public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_bijective_map_top_subtype

set_option autoImplicit false
open CategoryTheory groupCohomology

set_option maxHeartbeats 3200000 in

theorem solution {k G : Type} [CommRing k] [Group G] (A : Rep k G) (n : ℕ) :
    Function.Bijective (groupCohomology.map (⊤ : Subgroup G).subtype (𝟙 (Rep.res (⊤ : Subgroup G).subtype A)) n).hom := by
  classical
  set T : Subgroup G := ⊤ with hT
  haveI hlev : ∀ i, IsIso ((cochainsMap T.subtype (𝟙 (Rep.res T.subtype A))).f i) := by
    intro i
    rw [cochainsMap_f]
    apply (ConcreteCategory.isIso_iff_bijective _).2
    simp only [ModuleCat.hom_comp, ModuleCat.hom_ofHom, LinearMap.coe_comp]
    refine Function.Bijective.comp ?_ ?_
    ·
      refine ⟨fun v w h => ?_, fun u => ⟨u, rfl⟩⟩
      exact h
    ·
      refine ⟨fun v w h => ?_, fun u => ?_⟩
      · funext z
        have := congrFun h (fun j => ⟨z j, by rw [hT]; trivial⟩)
        simp [LinearMap.funLeft_apply] at this
        exact this
      · refine ⟨fun z => u (fun j => ⟨z j, by rw [hT]; trivial⟩), ?_⟩
        funext y
        simp only [LinearMap.funLeft_apply, Function.comp_def, Subgroup.coe_subtype, Subtype.coe_eta]
  haveI : IsIso (cochainsMap T.subtype (𝟙 (Rep.res T.subtype A))) := HomologicalComplex.Hom.isIso_of_components _
  haveI : IsIso (HomologicalComplex.homologyMap (cochainsMap T.subtype (𝟙 (Rep.res T.subtype A))) n) := inferInstance
  exact ConcreteCategory.bijective_of_isIso (HomologicalComplex.homologyMap (cochainsMap T.subtype (𝟙 (Rep.res T.subtype A))) n)

end S_groupCohomology_bijective_map_top_subtype
end P2MW
end

-- merged from Theorems/Thm_groupCohomology_bijective_map_top_subtype.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory
theorem groupCohomology.bijective_map_top_subtype {k G : Type} [CommRing k] [Group G] (A : Rep k G) (n : ℕ) :
    Function.Bijective (groupCohomology.map (⊤ : Subgroup G).subtype (𝟙 (Rep.res (⊤ : Subgroup G).subtype A)) n).hom := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_bijective_map_top_subtype.solution

end
