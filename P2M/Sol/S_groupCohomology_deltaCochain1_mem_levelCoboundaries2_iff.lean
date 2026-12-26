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
namespace P2MW.S_groupCohomology_deltaCochain1_mem_levelCoboundaries2_iff

set_option autoImplicit false

universe u

open CategoryTheory

namespace P2mS26U6b
open groupCohomology

variable {k G : Type u} [CommRing k] [Group G]
  {r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)} {A B C : Rep.{u} k G} (φ : A ⟶ B) (ψ : B ⟶ C)

theorem isLevelConstant₁_d₀₁ {m : B}
    (hm : ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s, r s ∈ F.fixingSubgroup → B.ρ s m = m) :
    IsLevelConstant₁ r ((d₀₁ B).hom m) := by
  obtain ⟨F, hF, h⟩ := hm
  refine ⟨F, hF, fun g s hs => ?_⟩
  rw [d₀₁_hom_apply, d₀₁_hom_apply, map_mul, Module.End.mul_apply, h s hs]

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

theorem d₁₂_d₀₁ (m : B) : (d₁₂ B).hom ((d₀₁ B).hom m) = 0 :=
  LinearMap.mem_ker.1 (coboundaries₁_le_cocycles₁ B ⟨m, rfl⟩)

theorem d₁₂_cocycles₁ (b : cocycles₁ B) : (d₁₂ B).hom b = 0 := LinearMap.mem_ker.1 b.2

end P2mS26U6b

open P2mS26U6b groupCohomology in
theorem solution {k G : Type u} [CommRing k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) {A B C : Rep.{u} k G} (φ : A ⟶ B) (ψ : B ⟶ C)
    (hφ : Function.Injective φ.hom) (hψ : Function.Surjective ψ.hom) (hex : ∀ b : B, ψ.hom b = 0 ↔ ∃ a : A, φ.hom a = b)
    (hsm : ∀ m : B, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s, r s ∈ F.fixingSubgroup → B.ρ s m = m)
    (c : groupCohomology.cocycles₁ C) (hc : groupCohomology.IsLevelConstant₁ r c) :
    groupCohomology.deltaCochain₁ φ ψ hψ c ∈ groupCohomology.levelCoboundaries₂ r A ↔
      ∃ b : groupCohomology.cocycles₁ B, groupCohomology.IsLevelConstant₁ r b ∧
        ((c : G → C) - ψ.hom ∘ b) ∈ groupCohomology.coboundaries₁ C := by
  have hσ : ∀ x : C, ψ.hom (Function.surjInv hψ x) = x := Function.surjInv_eq hψ
  set bt : G → B := Function.surjInv hψ ∘ c with hbt_def
  have hbt : ∀ g, ψ.hom (bt g) = c g := fun g => hσ (c g)
  have hbt_lc : IsLevelConstant₁ r bt := hc.comp _
  have hker : ∀ p, ψ.hom ((d₁₂ B).hom bt p) = 0 := by
    rintro ⟨g, h⟩
    rw [d₁₂_hom_apply, map_add, map_sub, Rep.hom_comm_apply, hbt, hbt, hbt,
      (mem_cocycles₁_iff (c : G → C)).1 c.2 g h]
    abel
  have hφδ : ∀ p, φ.hom (deltaCochain₁ φ ψ hψ c p) = (d₁₂ B).hom bt p := fun p =>
    apply_preimageFun φ ((hex _).1 (hker p))
  constructor
  · intro hδ
    obtain ⟨e, he_lc, he⟩ := (mem_levelCoboundaries₂_iff r A _).1 hδ
    have hb_coc : (bt - φ.hom ∘ e) ∈ cocycles₁ B := by
      show (d₁₂ B).hom (bt - φ.hom ∘ e) = 0
      rw [map_sub, d₁₂_comp, he, sub_eq_zero]
      funext p; exact (hφδ p).symm
    refine ⟨⟨bt - φ.hom ∘ e, hb_coc⟩, lc_sub₁ hbt_lc (he_lc.comp _), ?_⟩
    have h0 : (c : G → C) - ψ.hom ∘ (⇑(⟨bt - φ.hom ∘ e, hb_coc⟩ : cocycles₁ B)) = 0 := by
      funext g
      simp only [Pi.sub_apply, Function.comp_apply, cocycles₁.coe_mk, map_sub, hbt, (hex _).2 ⟨e g, rfl⟩,
        sub_zero, sub_self, Pi.zero_apply]
    rw [h0]; exact zero_mem _
  · rintro ⟨b, hb_lc, m0, hm0⟩
    have hlift : ∀ g, ψ.hom (b g + (d₀₁ B).hom (Function.surjInv hψ m0) g) = c g := by
      intro g
      have h1 := congrFun hm0 g
      rw [d₀₁_hom_apply, Pi.sub_apply, Function.comp_apply] at h1
      rw [map_add, d₀₁_hom_apply, map_sub, Rep.hom_comm_apply, hσ, h1]
      abel
    set eA : G → A := preimageFun φ ∘ (bt - (⇑b + (d₀₁ B).hom (Function.surjInv hψ m0))) with heA_def
    have heA : ∀ g, φ.hom (eA g) = bt g - (b g + (d₀₁ B).hom (Function.surjInv hψ m0) g) := fun g =>
      apply_preimageFun φ ((hex _).1 (by rw [Pi.sub_apply, map_sub, hbt, Pi.add_apply, hlift, sub_self]))
    have heA_lc : IsLevelConstant₁ r eA :=
      (lc_sub₁ hbt_lc (hb_lc.add (isLevelConstant₁_d₀₁ (hsm _)))).comp _
    refine (mem_levelCoboundaries₂_iff r A _).2 ⟨eA, heA_lc, funext fun p => hφ ?_⟩
    rw [hφδ]
    have e1 : bt = (⇑b + (d₀₁ B).hom (Function.surjInv hψ m0)) + φ.hom ∘ eA := by
      funext g; simp only [Pi.add_apply, Function.comp_apply, heA]; abel
    have : (d₁₂ B).hom bt = φ.hom ∘ (d₁₂ A).hom eA := by
      rw [e1, map_add, map_add, d₁₂_comp, d₁₂_cocycles₁, d₁₂_d₀₁, zero_add, zero_add]
    rw [this]; rfl
