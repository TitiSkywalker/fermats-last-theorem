module
public import Mathlib
public import Definitions.Def_ModularCurve_NodeDepth
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_comp_surjective_of_forall_exists_eq_crossingCoord

set_option autoImplicit false
open AlgebraicCurve ModularCurve

namespace PhiKirchhoff

theorem dual_eq_sum_smul_crossingCoord {ι : Type*} [Fintype ι] [DecidableEq ι]
    (f : Module.Dual ℤ (characterLattice ι)) :
    ∃ c : ι → ℤ, f = ∑ s, c s • crossingCoord s := by
  classical
  rcases isEmpty_or_nonempty ι with hι | ⟨⟨s₀⟩⟩
  · refine ⟨fun _ => 0, ?_⟩
    ext γ
    have : γ = 0 := Subtype.ext (funext fun i => (hι.false i).elim)
    simp [this]

  let π₀ : (ι → ℤ) →ₗ[ℤ] (ι → ℤ) := LinearMap.id - (degreeOn ι).smulRight (Pi.single s₀ 1)
  have hπ₀ : ∀ D, π₀ D ∈ characterLattice ι := by
    intro D
    rw [mem_characterLattice]
    simp only [π₀, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.smulRight_apply, degreeOn_apply, Pi.sub_apply,
      Pi.smul_apply, smul_eq_mul, Finset.sum_sub_distrib]
    simp [Pi.single_apply, Finset.sum_ite_eq']
  let π : (ι → ℤ) →ₗ[ℤ] characterLattice ι := LinearMap.codRestrict (characterLattice ι) π₀ hπ₀
  have hπ : ∀ γ : characterLattice ι, π (γ : ι → ℤ) = γ := by
    intro γ
    apply Subtype.ext
    have h0 : ∑ x, (γ : ι → ℤ) x = 0 := mem_characterLattice.mp γ.2
    show π₀ γ = γ
    simp [π₀]
  let g : (ι → ℤ) →ₗ[ℤ] ℤ := f.comp π
  refine ⟨fun s => g (Pi.single s 1), ?_⟩
  ext γ
  have h1 : f γ = g (γ : ι → ℤ) := by simp [g, hπ]
  have h2 : g (γ : ι → ℤ) = ∑ s, (γ : ι → ℤ) s * g (Pi.single s 1) := by
    conv_lhs => rw [show (γ : ι → ℤ) = ∑ s, (γ : ι → ℤ) s • (Pi.single s 1 : ι → ℤ) from by
      ext t; simp [Finset.sum_apply, Pi.single_apply]]
    rw [map_sum]
    refine Finset.sum_congr rfl (fun s _ => ?_)
    rw [map_smul, smul_eq_mul]
  rw [h1, h2, LinearMap.sum_apply]
  simp only [crossingCoord_apply, smul_eq_mul]
  exact Finset.sum_congr rfl fun s _ => mul_comm _ _

theorem span_componentGroupProj_crossingCoord_eq_top {ι : Type*} [Fintype ι] [DecidableEq ι] (e : ι → ℕ) :
    Submodule.span ℤ (Set.range fun s : ι => componentGroupProj e (crossingCoord s)) = ⊤ := by
  classical
  rw [eq_top_iff]
  rintro x -
  obtain ⟨f, rfl⟩ := Submodule.mkQ_surjective _ x
  obtain ⟨c, rfl⟩ := dual_eq_sum_smul_crossingCoord f
  rw [map_sum]
  refine Submodule.sum_mem _ fun s _ => ?_
  rw [map_smul]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨s, rfl⟩)

theorem comp_surjective_of_forall_exists_eq_crossingCoord
    {ι : Type*} [Fintype ι] [DecidableEq ι] (e : ι → ℕ) {G : Type*} [AddCommGroup G] (comp : G →+ componentGroup e)
    (h : ∀ s : ι, ∃ x : G, comp x = componentGroupProj e (crossingCoord s)) :
    Function.Surjective comp := by
  classical
  have hle : Submodule.span ℤ (Set.range fun s : ι => componentGroupProj e (crossingCoord s)) ≤ comp.range.toIntSubmodule := by
    rw [Submodule.span_le]
    rintro _ ⟨s, rfl⟩
    obtain ⟨x, hx⟩ := h s
    exact ⟨x, hx⟩
  rw [span_componentGroupProj_crossingCoord_eq_top, top_le_iff] at hle
  intro y
  have : y ∈ comp.range.toIntSubmodule := hle ▸ Submodule.mem_top
  exact this

end PhiKirchhoff

theorem solution
    {ι : Type*} [Fintype ι] [DecidableEq ι] (e : ι → ℕ) {G : Type*} [AddCommGroup G] (comp : G →+ componentGroup e)
    (h : ∀ s : ι, ∃ x : G, comp x = componentGroupProj e (crossingCoord s)) :
    Function.Surjective comp := PhiKirchhoff.comp_surjective_of_forall_exists_eq_crossingCoord e comp h
