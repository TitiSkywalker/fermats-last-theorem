module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousH2
public import Definitions.Def_GroupCohomology_ContinuousH2Map
public import Definitions.Def_GroupCohomology_ContinuousH1
public import Theorems.Thm_groupCohomology_levelCoboundaries2_le_levelCocycles2
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_deltaCochain1_mem_levelCocycles2

set_option autoImplicit false

universe u

open CategoryTheory

namespace P2mS26U6b
open groupCohomology

variable {k G : Type u} [CommRing k] [Group G]
  {r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)} {A B C : Rep.{u} k G} (φ : A ⟶ B) (ψ : B ⟶ C)

end P2mS26U6b

open P2mS26U6b groupCohomology in
theorem solution {k G : Type u} [CommRing k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) {A B C : Rep.{u} k G} (φ : A ⟶ B) (ψ : B ⟶ C)
    (hφ : Function.Injective φ.hom) (hψ : Function.Surjective ψ.hom) (hex : ∀ b : B, ψ.hom b = 0 ↔ ∃ a : A, φ.hom a = b)
    (hsm : ∀ m : B, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s, r s ∈ F.fixingSubgroup → B.ρ s m = m)
    (c : groupCohomology.cocycles₁ C) (hc : groupCohomology.IsLevelConstant₁ r c) :
    groupCohomology.deltaCochain₁ φ ψ hψ c ∈ groupCohomology.levelCocycles₂ r A := by
  have hσ : ∀ x : C, ψ.hom (Function.surjInv hψ x) = x := Function.surjInv_eq hψ
  have hbt_lc : IsLevelConstant₁ r (Function.surjInv hψ ∘ c) := hc.comp _
  have hd_lc : (d₁₂ B).hom (Function.surjInv hψ ∘ c) ∈ levelCocycles₂ r B :=
    groupCohomology.levelCoboundaries2_le_levelCocycles2 r B hsm
      ((mem_levelCoboundaries₂_iff r B _).2 ⟨_, hbt_lc, rfl⟩)
  have hker : ∀ p, ψ.hom ((d₁₂ B).hom (Function.surjInv hψ ∘ c) p) = 0 := by
    rintro ⟨g, h⟩
    rw [d₁₂_hom_apply, map_add, map_sub, Rep.hom_comm_apply, Function.comp_apply, Function.comp_apply,
      Function.comp_apply, hσ, hσ, hσ, (mem_cocycles₁_iff (c : G → C)).1 c.2 g h]
    abel
  have hφδ : ∀ p, φ.hom (deltaCochain₁ φ ψ hψ c p) = (d₁₂ B).hom (Function.surjInv hψ ∘ c) p := fun p =>
    apply_preimageFun φ ((hex _).1 (hker p))
  rw [mem_levelCocycles₂_iff]
  refine ⟨?_, ?_⟩
  · rw [mem_cocycles₂_iff]
    intro g h j
    apply hφ
    rw [map_add, map_add, Rep.hom_comm_apply, hφδ, hφδ, hφδ, hφδ]
    exact (mem_cocycles₂_iff _).1 hd_lc.1 g h j
  · obtain ⟨F, hF, hlc⟩ := hd_lc.2
    exact ⟨F, hF, fun g g' s s' hs hs' => hφ (by rw [hφδ, hφδ]; exact hlc g g' s s' hs hs')⟩
