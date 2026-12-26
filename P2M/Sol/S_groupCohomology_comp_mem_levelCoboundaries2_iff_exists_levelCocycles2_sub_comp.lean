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
namespace P2MW.S_groupCohomology_comp_mem_levelCoboundaries2_iff_exists_levelCocycles2_sub_comp

set_option autoImplicit false

universe u

open CategoryTheory

namespace P2mS26U6b
open groupCohomology

variable {k G : Type u} [CommRing k] [Group G]
  {r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)} {A B C : Rep.{u} k G} (φ : A ⟶ B) (ψ : B ⟶ C)

theorem lc_sub₂ {X : Type*} [AddGroup X] {f f' : G × G → X} (hf : IsLevelConstant₂ r f) (hf' : IsLevelConstant₂ r f') :
    IsLevelConstant₂ r (f - f') := by
  obtain ⟨F, hF, h⟩ := hf
  obtain ⟨F', hF', h'⟩ := hf'
  haveI := hF; haveI := hF'
  refine ⟨F ⊔ F', inferInstance, fun g g' s s' hs hs' => ?_⟩
  simp only [Pi.sub_apply]
  rw [h g g' s s' (IntermediateField.fixingSubgroup_antitone le_sup_left hs)
      (IntermediateField.fixingSubgroup_antitone le_sup_left hs'),
    h' g g' s s' (IntermediateField.fixingSubgroup_antitone le_sup_right hs)
      (IntermediateField.fixingSubgroup_antitone le_sup_right hs')]

theorem d₁₂_comp (e : G → A) : (d₁₂ B).hom (φ.hom ∘ e) = φ.hom ∘ (d₁₂ A).hom e := by
  funext ⟨g, h⟩
  simp only [d₁₂_hom_apply, Function.comp_apply, map_add, map_sub, Rep.hom_comm_apply]

theorem d₂₃_comp (e : G × G → A) : (d₂₃ B).hom (φ.hom ∘ e) = φ.hom ∘ (d₂₃ A).hom e := by
  funext ⟨g, h, j⟩
  simp only [d₂₃_hom_apply, Function.comp_apply, map_add, map_sub, Rep.hom_comm_apply]

theorem d₂₃_d₁₂ (y : G → B) : (d₂₃ B).hom ((d₁₂ B).hom y) = 0 :=
  LinearMap.mem_ker.1 (coboundaries₂_le_cocycles₂ B ⟨y, rfl⟩)

theorem d₂₃_cocycles₂ {b : G × G → B} (hb : b ∈ cocycles₂ B) : (d₂₃ B).hom b = 0 := LinearMap.mem_ker.1 hb

end P2mS26U6b

open P2mS26U6b groupCohomology in
theorem solution {k G : Type u} [CommRing k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) {A B C : Rep.{u} k G} (φ : A ⟶ B) (ψ : B ⟶ C)
    (hφ : Function.Injective φ.hom) (hψ : Function.Surjective ψ.hom) (hex : ∀ b : B, ψ.hom b = 0 ↔ ∃ a : A, φ.hom a = b)
    (hsm : ∀ m : B, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s, r s ∈ F.fixingSubgroup → B.ρ s m = m)
    (b : G × G → B) (hb : b ∈ groupCohomology.levelCocycles₂ r B) :
    (ψ.hom ∘ b) ∈ groupCohomology.levelCoboundaries₂ r C ↔
      ∃ a ∈ groupCohomology.levelCocycles₂ r A, (b - φ.hom ∘ a) ∈ groupCohomology.levelCoboundaries₂ r B := by
  have hσ : ∀ x : C, ψ.hom (Function.surjInv hψ x) = x := Function.surjInv_eq hψ
  constructor
  · intro h
    obtain ⟨ct, hct_lc, hct⟩ := (mem_levelCoboundaries₂_iff r C _).1 h
    set bt : G → B := Function.surjInv hψ ∘ ct
    have hbt_lc : IsLevelConstant₁ r bt := hct_lc.comp _
    have hdbt : (d₁₂ B).hom bt ∈ levelCocycles₂ r B :=
      groupCohomology.levelCoboundaries2_le_levelCocycles2 r B hsm
        ((mem_levelCoboundaries₂_iff r B _).2 ⟨bt, hbt_lc, rfl⟩)
    have hψd : ψ.hom ∘ (d₁₂ B).hom bt = ψ.hom ∘ b := by
      rw [← hct, ← d₁₂_comp ψ]
      congr 1; funext g; exact hσ (ct g)

    set a : G × G → A := preimageFun φ ∘ (b - (d₁₂ B).hom bt)
    have ha : ∀ p, φ.hom (a p) = b p - (d₁₂ B).hom bt p := fun p =>
      apply_preimageFun φ ((hex _).1 (by
        rw [Pi.sub_apply, map_sub, sub_eq_zero]; exact (congrFun hψd p).symm))
    have ha' : φ.hom ∘ a = b - (d₁₂ B).hom bt := funext ha
    refine ⟨a, ⟨?_, (lc_sub₂ hb.2 hdbt.2).comp _⟩, ?_⟩
    · show (d₂₃ A).hom a = 0
      have : φ.hom ∘ (d₂₃ A).hom a = 0 := by
        rw [← d₂₃_comp, ha', map_sub, d₂₃_cocycles₂ hb.1, d₂₃_d₁₂, sub_zero]
      funext p; apply hφ; rw [Pi.zero_apply, map_zero]; exact congrFun this p
    · rw [ha']
      refine (mem_levelCoboundaries₂_iff r B _).2 ⟨bt, hbt_lc, ?_⟩
      abel
  · rintro ⟨a, ha, bt, hbt_lc, hbt⟩
    refine (mem_levelCoboundaries₂_iff r C _).2 ⟨ψ.hom ∘ bt, hbt_lc.comp _, ?_⟩
    rw [d₁₂_comp ψ, hbt]
    funext p
    simp only [Function.comp_apply, Pi.sub_apply, map_sub, (hex _).2 ⟨a p, rfl⟩, sub_zero]
