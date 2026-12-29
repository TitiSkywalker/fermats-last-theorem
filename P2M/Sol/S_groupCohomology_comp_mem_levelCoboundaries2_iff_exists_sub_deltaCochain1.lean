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
namespace P2MW.S_groupCohomology_comp_mem_levelCoboundaries2_iff_exists_sub_deltaCochain1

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
    (a : G × G → A) :
    (φ.hom ∘ a) ∈ groupCohomology.levelCoboundaries₂ r B ↔
      ∃ c : groupCohomology.cocycles₁ C, groupCohomology.IsLevelConstant₁ r c ∧
        (a - groupCohomology.deltaCochain₁ φ ψ hψ c) ∈ groupCohomology.levelCoboundaries₂ r A := by
  have hσ : ∀ x : C, ψ.hom (Function.surjInv hψ x) = x := Function.surjInv_eq hψ
  constructor
  · intro h
    obtain ⟨bt, hbt_lc, hbt⟩ := (mem_levelCoboundaries₂_iff r B _).1 h

    have hc_coc : (ψ.hom ∘ bt) ∈ cocycles₁ C := by
      show (d₁₂ C).hom (ψ.hom ∘ bt) = 0
      rw [d₁₂_comp ψ, hbt]
      funext p; exact (hex _).2 ⟨a p, rfl⟩
    set c : cocycles₁ C := ⟨ψ.hom ∘ bt, hc_coc⟩
    have hc_lc : IsLevelConstant₁ r c := hbt_lc.comp _
    refine ⟨c, hc_lc, ?_⟩

    set eA : G → A := preimageFun φ ∘ (Function.surjInv hψ ∘ c - bt)
    have heA : ∀ g, φ.hom (eA g) = Function.surjInv hψ (c g) - bt g := fun g =>
      apply_preimageFun φ ((hex _).1 (by rw [Pi.sub_apply, map_sub, Function.comp_apply, hσ]; exact sub_self _))
    have heA_lc : IsLevelConstant₁ r eA := (lc_sub₁ (hc_lc.comp _) hbt_lc).comp _
    have hker : ∀ p, ψ.hom ((d₁₂ B).hom (Function.surjInv hψ ∘ c) p) = 0 := by
      rintro ⟨g, h⟩
      rw [d₁₂_hom_apply, map_add, map_sub, Rep.hom_comm_apply, Function.comp_apply, Function.comp_apply,
        Function.comp_apply, hσ, hσ, hσ, (mem_cocycles₁_iff (c : G → C)).1 c.2 g h]
      abel
    have hφδ : ∀ p, φ.hom (deltaCochain₁ φ ψ hψ c p) = (d₁₂ B).hom (Function.surjInv hψ ∘ c) p := fun p =>
      apply_preimageFun φ ((hex _).1 (hker p))

    refine (mem_levelCoboundaries₂_iff r A _).2 ⟨-eA, ?_, funext fun p => hφ ?_⟩
    · obtain ⟨F, hF, hF'⟩ := heA_lc
      exact ⟨F, hF, fun g s hs => by simp only [Pi.neg_apply, hF' g s hs]⟩
    have e1 : φ.hom ∘ eA = Function.surjInv hψ ∘ ⇑c - bt := funext heA
    have e2 : φ.hom ((d₁₂ A).hom (-eA) p)
        = -((d₁₂ B).hom (Function.surjInv hψ ∘ ⇑c) p - (d₁₂ B).hom bt p) := by
      rw [map_neg, Pi.neg_apply, map_neg,
        show φ.hom ((d₁₂ A).hom eA p) = (d₁₂ B).hom (φ.hom ∘ eA) p by rw [d₁₂_comp]; rfl,
        e1, map_sub, Pi.sub_apply]
    rw [e2, Pi.sub_apply, map_sub, hφδ, hbt, Function.comp_apply]
    abel
  · rintro ⟨c, hc_lc, eA, heA_lc, heA⟩
    have hker : ∀ p, ψ.hom ((d₁₂ B).hom (Function.surjInv hψ ∘ c) p) = 0 := by
      rintro ⟨g, h⟩
      rw [d₁₂_hom_apply, map_add, map_sub, Rep.hom_comm_apply, Function.comp_apply, Function.comp_apply,
        Function.comp_apply, hσ, hσ, hσ, (mem_cocycles₁_iff (c : G → C)).1 c.2 g h]
      abel
    have hφδ : ∀ p, φ.hom (deltaCochain₁ φ ψ hψ c p) = (d₁₂ B).hom (Function.surjInv hψ ∘ c) p := fun p =>
      apply_preimageFun φ ((hex _).1 (hker p))

    refine (mem_levelCoboundaries₂_iff r B _).2
      ⟨Function.surjInv hψ ∘ c + φ.hom ∘ eA, (hc_lc.comp _).add (heA_lc.comp _), funext fun p => ?_⟩
    rw [map_add, d₁₂_comp, Pi.add_apply, Function.comp_apply, heA, Pi.sub_apply, map_sub, hφδ,
      Function.comp_apply]
    abel
