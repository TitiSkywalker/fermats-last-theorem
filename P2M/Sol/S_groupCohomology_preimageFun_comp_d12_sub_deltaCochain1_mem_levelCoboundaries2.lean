module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousH2
public import Definitions.Def_GroupCohomology_ContinuousH2Map
public import Definitions.Def_GroupCohomology_ContinuousH1
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_groupCohomology_preimageFun_comp_d12_sub_deltaCochain1_mem_levelCoboundaries2

set_option autoImplicit false

universe u

open CategoryTheory

namespace P2mS26U6b
open groupCohomology

variable {k G : Type u} [CommRing k] [Group G]
  {r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)} {A B C : Rep.{u} k G} (φ : A ⟶ B) (ψ : B ⟶ C)

theorem lc_sub₁ {X : Type*} [AddGroup X] {f f' : G → X} (hf : IsLevelConstant₁ r f) (hf' : IsLevelConstant₁ r f') :
    IsLevelConstant₁ r (f - f') := by
  obtain ⟨F, hF, h⟩ := hf
  obtain ⟨F', hF', h'⟩ := hf'
  haveI := hF; haveI := hF'
  refine ⟨F ⊔ F', inferInstance, fun g s hs => ?_⟩
  simp only [Pi.sub_apply]
  rw [h g s (IntermediateField.fixingSubgroup_antitone le_sup_left hs),
    h' g s (IntermediateField.fixingSubgroup_antitone le_sup_right hs)]

theorem d₁₂_comp (e : G → A) : (d₁₂ B).hom (φ.hom ∘ e) = φ.hom ∘ (d₁₂ A).hom e := by
  funext ⟨g, h⟩
  simp only [d₁₂_hom_apply, Function.comp_apply, map_add, map_sub, Rep.hom_comm_apply]

end P2mS26U6b

open P2mS26U6b groupCohomology in
theorem solution {k G : Type u} [CommRing k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) {A B C : Rep.{u} k G} (φ : A ⟶ B) (ψ : B ⟶ C)
    (hφ : Function.Injective φ.hom) (hψ : Function.Surjective ψ.hom) (hex : ∀ b : B, ψ.hom b = 0 ↔ ∃ a : A, φ.hom a = b)
    (c : groupCohomology.cocycles₁ C) (hc : groupCohomology.IsLevelConstant₁ r c)
    (L : G → B) (hL : groupCohomology.IsLevelConstant₁ r L) (hLc : ∀ g, ψ.hom (L g) = c g) :
    (groupCohomology.preimageFun φ ∘ (groupCohomology.d₁₂ B).hom L - groupCohomology.deltaCochain₁ φ ψ hψ c)
      ∈ groupCohomology.levelCoboundaries₂ r A := by
  have hσ : ∀ x : C, ψ.hom (Function.surjInv hψ x) = x := Function.surjInv_eq hψ

  have hkerL : ∀ p, ψ.hom ((d₁₂ B).hom L p) = 0 := by
    rintro ⟨g, h⟩
    rw [d₁₂_hom_apply, map_add, map_sub, Rep.hom_comm_apply, hLc, hLc, hLc,
      (mem_cocycles₁_iff (c : G → C)).1 c.2 g h]
    abel
  have hkerσ : ∀ p, ψ.hom ((d₁₂ B).hom (Function.surjInv hψ ∘ c) p) = 0 := by
    rintro ⟨g, h⟩
    rw [d₁₂_hom_apply, map_add, map_sub, Rep.hom_comm_apply, Function.comp_apply, Function.comp_apply,
      Function.comp_apply, hσ, hσ, hσ, (mem_cocycles₁_iff (c : G → C)).1 c.2 g h]
    abel
  have hφL : ∀ p, φ.hom (preimageFun φ ((d₁₂ B).hom L p)) = (d₁₂ B).hom L p := fun p =>
    apply_preimageFun φ ((hex _).1 (hkerL p))
  have hφδ : ∀ p, φ.hom (deltaCochain₁ φ ψ hψ c p) = (d₁₂ B).hom (Function.surjInv hψ ∘ c) p := fun p =>
    apply_preimageFun φ ((hex _).1 (hkerσ p))

  set e : G → A := preimageFun φ ∘ (L - Function.surjInv hψ ∘ c)
  have he : ∀ g, φ.hom (e g) = L g - Function.surjInv hψ (c g) := fun g =>
    apply_preimageFun φ ((hex _).1 (by rw [Pi.sub_apply, map_sub, hLc, Function.comp_apply, hσ, sub_self]))
  have he' : φ.hom ∘ e = L - Function.surjInv hψ ∘ c := funext he
  have he_lc : IsLevelConstant₁ r e := (lc_sub₁ hL (hc.comp _)).comp _
  refine (mem_levelCoboundaries₂_iff r A _).2 ⟨e, he_lc, funext fun p => hφ ?_⟩
  rw [show φ.hom ((d₁₂ A).hom e p) = (d₁₂ B).hom (φ.hom ∘ e) p by rw [d₁₂_comp]; rfl, he', map_sub,
    Pi.sub_apply, Pi.sub_apply, map_sub, Function.comp_apply, hφL, hφδ]
