import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_GroupCohomology_TateTwist
import Lean
import P2M.Util
namespace P2MW.S_groupCohomology_finrank_range_res_eq_finrank_range_evalAtGen

open CategoryTheory Module groupCohomology

universe u

set_option autoImplicit false

namespace Ws14Port
namespace groupCohomology

open _root_.groupCohomology
open Rep (res)

section Conjugation

variable {k G : Type u} [CommRing k] [Group G] {A : Rep k G}

private noncomputable def pSum' (A : Rep k G) (g : G) (m : ℕ) : Module.End k A :=
  ∑ i ∈ Finset.range m, A.ρ (g ^ i)

private lemma pSum'_apply (g : G) (m : ℕ) (x : A) :
    pSum' A g m x = ∑ i ∈ Finset.range m, A.ρ (g ^ i) x :=
  LinearMap.sum_apply _ _ _

private lemma pSum'_succ_apply (g : G) (m : ℕ) (x : A) :
    pSum' A g (m + 1) x = A.ρ (g ^ m) x + pSum' A g m x := by
  simp only [pSum'_apply, Finset.sum_range_succ]
  exact add_comm _ _

private lemma cocycles₁_apply_pow' (f : cocycles₁ A) (g : G) (m : ℕ) :
    f (g ^ m) = pSum' A g m (f g) := by
  induction m with
  | zero =>
      rw [pow_zero, pSum', Finset.range_zero, Finset.sum_empty]
      exact cocycles₁_map_one f
  | succ m ih =>
      rw [pow_succ, (mem_cocycles₁_iff (⇑f)).1 f.2 (g ^ m) g, ih, pSum'_succ_apply]

private lemma pSum'_rho_sub_one_apply (t : G) (j : ℕ) (y : A) :
    pSum' A t j (A.ρ t y - y) = A.ρ (t ^ j) y - y := by
  have h : pSum' A t j * (A.ρ t - 1) = A.ρ (t ^ j) - 1 := by
    rw [map_pow, ← geom_sum_mul (A.ρ t) j]
    congr 1
    exact Finset.sum_congr rfl fun i _ => map_pow _ _ _
  calc pSum' A t j (A.ρ t y - y) = (pSum' A t j * (A.ρ t - 1)) y := rfl
    _ = (A.ρ (t ^ j) - 1) y := by rw [h]
    _ = A.ρ (t ^ j) y - y := rfl

end Conjugation

section TateOperator

variable {k G : Type u} [CommRing k] [Group G] (A : Rep k G)

end TateOperator

section KernelIdentification

variable {k G : Type u} [CommRing k] [Group G] (A : Rep k G)

lemma res_H1π_eq_zero_iff [Finite G] (S : Subgroup G) [S.Normal] (t : G) (ht : t ∈ S)
    (htS : S ≤ Subgroup.zpowers t) (f : cocycles₁ A) :
    ModuleCat.Hom.hom (H1InfRes A S).g (ModuleCat.Hom.hom (H1π A) f) = 0 ↔
      (f : G → A) t ∈ LinearMap.range (A.ρ t - 1) := by
  have hcomm : ModuleCat.Hom.hom ((H1InfRes A S).g) (ModuleCat.Hom.hom (H1π A) f) =
      H1π (res S.subtype A) (mapCocycles₁ S.subtype (𝟙 _) f) :=
    H1π_comp_map_apply S.subtype (𝟙 _) f
  rw [hcomm]
  refine Iff.trans (H1π_eq_zero_iff _) ?_
  constructor
  ·
    rintro ⟨y, hy⟩
    refine ⟨y, ?_⟩
    simpa [d₀₁_hom_apply, coe_mapCocycles₁ (x := f)] using congr_fun hy ⟨t, ht⟩
  ·
    rintro ⟨y, hy⟩
    have hyt : A.ρ t y - y = f t := hy
    refine ⟨y, funext fun s => ?_⟩
    obtain ⟨j, hj⟩ := (isOfFinOrder_of_finite t).mem_powers_iff_mem_zpowers.2 (htS s.2)
    replace hj : t ^ j = (s : G) := hj
    have h2 : f ((s : G)) = A.ρ (s : G) y - y := by
      rw [← hj, cocycles₁_apply_pow' f t j, ← hyt, pSum'_rho_sub_one_apply]
    simpa [d₀₁_hom_apply, coe_mapCocycles₁ (x := f)] using h2.symm

lemma ker_res_comp_H1π [Finite G] (S : Subgroup G) [S.Normal] (t : G) (ht : t ∈ S)
    (htS : S ≤ Subgroup.zpowers t) :
    LinearMap.ker (ModuleCat.Hom.hom (H1InfRes A S).g ∘ₗ ModuleCat.Hom.hom (H1π A)) =
      LinearMap.ker (evalAtGen A t) := by
  ext f
  exact (res_H1π_eq_zero_iff A S t ht htS f).trans
    (Submodule.Quotient.mk_eq_zero (LinearMap.range (A.ρ t - 1))).symm

end KernelIdentification

section FromTameDevissage

section Finiteness
variable {k G : Type u} [Field k] [Group G] (A : Rep k G)

scoped instance [Finite G] [FiniteDimensional k A] : FiniteDimensional k (cocycles₁ A) := by
  have : FiniteDimensional k (G → A) := Module.Finite.pi
  exact FiniteDimensional.finiteDimensional_submodule (cocycles₁ A)

scoped instance [Finite G] [FiniteDimensional k A] : FiniteDimensional k (H1 A) :=
  Module.Finite.of_surjective (ModuleCat.Hom.hom (H1π A))
    ((ModuleCat.epi_iff_surjective _).1 inferInstance)
end Finiteness

end FromTameDevissage

section DimensionCount

variable {k G : Type u} [Field k] [Group G] (A : Rep k G)

lemma finrank_range_res_eq_finrank_range_evalAtGen [Finite G] [FiniteDimensional k A]
    (S : Subgroup G) [S.Normal] (t : G) (ht : t ∈ S) (htS : S ≤ Subgroup.zpowers t) :
    finrank k (LinearMap.range (ModuleCat.Hom.hom (H1InfRes A S).g)) =
      finrank k (LinearMap.range (evalAtGen A t)) := by

  have hsurj : LinearMap.range (ModuleCat.Hom.hom (H1π A)) = ⊤ :=
    LinearMap.range_eq_top.2 ((ModuleCat.epi_iff_surjective _).1 inferInstance)
  have h3 : LinearMap.range (ModuleCat.Hom.hom (H1InfRes A S).g ∘ₗ
      ModuleCat.Hom.hom (H1π A)) = LinearMap.range (ModuleCat.Hom.hom (H1InfRes A S).g) :=
    LinearMap.range_comp_of_range_eq_top _ hsurj

  have h4 := LinearMap.finrank_range_add_finrank_ker
    (ModuleCat.Hom.hom (H1InfRes A S).g ∘ₗ ModuleCat.Hom.hom (H1π A))
  have h5 := LinearMap.finrank_range_add_finrank_ker (evalAtGen A t)
  have h6 : finrank k (LinearMap.ker (ModuleCat.Hom.hom (H1InfRes A S).g ∘ₗ
      ModuleCat.Hom.hom (H1π A))) = finrank k (LinearMap.ker (evalAtGen A t)) := by
    rw [ker_res_comp_H1π A S t ht htS]

  have h7 : finrank k (ModuleCat.of k (cocycles₁ A) : Type u) = finrank k (cocycles₁ A) := rfl
  rw [← h3]
  omega

end DimensionCount

end Ws14Port.groupCohomology
p2m_reactivate "P2MW.S_groupCohomology_finrank_range_res_eq_finrank_range_evalAtGen.Ws14Port P2MW.S_groupCohomology_finrank_range_res_eq_finrank_range_evalAtGen.Ws14Port.groupCohomology"
p2m_reactivate "P2MW.S_groupCohomology_finrank_range_res_eq_finrank_range_evalAtGen.Ws14Port"

theorem solution {k G : Type u} [Field k] [Group G] (A : Rep k G) [Finite G] [FiniteDimensional k A]
    (S : Subgroup G) [S.Normal] (t : G) (ht : t ∈ S) (htS : S ≤ Subgroup.zpowers t) :
    finrank k (LinearMap.range (ModuleCat.Hom.hom (H1InfRes A S).g)) =
      finrank k (LinearMap.range (groupCohomology.evalAtGen A t)) := by
  exact Ws14Port.groupCohomology.finrank_range_res_eq_finrank_range_evalAtGen A S t ht htS
