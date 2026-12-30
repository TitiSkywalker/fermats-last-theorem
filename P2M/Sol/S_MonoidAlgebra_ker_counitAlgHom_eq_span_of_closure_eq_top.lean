module

public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
public import Mathlib.RingTheory.Ideal.Span
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import P2M.Util
public import Mathlib.RingTheory.MvPowerSeries.Basic
public import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.RingTheory.Noetherian.Basic
public import Mathlib.GroupTheory.PGroup
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.Polynomial.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_MonoidAlgebra_ker_counitAlgHom_eq_span_of_closure_eq_top

set_option autoImplicit false

universe u v

namespace M4cP4R2A

open MonoidAlgebra

variable {𝒪 : Type u} [CommRing 𝒪] {G : Type v} [Group G]

theorem counit_of (g : G) : Coalgebra.counit (R := 𝒪) (MonoidAlgebra.of 𝒪 G g) = 1 := by
  rw [MonoidAlgebra.of_apply, MonoidAlgebra.counit_single, CommSemiring.counit_apply]

theorem of_sub_one_mem_span (S : Set G) (hS : Subgroup.closure S = ⊤) (g : G) :
    MonoidAlgebra.of 𝒪 G g - 1 ∈ Ideal.span ((fun g => MonoidAlgebra.of 𝒪 G g - 1) '' S) := by
  set J := Ideal.span ((fun g => MonoidAlgebra.of 𝒪 G g - 1) '' S)
  have hg : g ∈ Subgroup.closure S := by rw [hS]; exact Subgroup.mem_top g
  induction hg using Subgroup.closure_induction with
  | mem s hs => exact Ideal.subset_span ⟨s, hs, rfl⟩
  | one => rw [map_one, sub_self]; exact J.zero_mem
  | mul a b _ _ ha hb =>
    have : MonoidAlgebra.of 𝒪 G (a * b) - 1 =
        MonoidAlgebra.of 𝒪 G a * (MonoidAlgebra.of 𝒪 G b - 1) + (MonoidAlgebra.of 𝒪 G a - 1) := by
      rw [map_mul, mul_sub, mul_one, sub_add_sub_cancel]
    rw [this]
    exact J.add_mem (J.mul_mem_left _ hb) ha
  | inv a _ ha =>
    have : MonoidAlgebra.of 𝒪 G a⁻¹ - 1 = -(MonoidAlgebra.of 𝒪 G a⁻¹) * (MonoidAlgebra.of 𝒪 G a - 1) := by
      rw [neg_mul, mul_sub, mul_one, ← map_mul, inv_mul_cancel, map_one, neg_sub]
    rw [this]
    exact J.mul_mem_left _ ha

end M4cP4R2A

open M4cP4R2A in
theorem solution
    {𝒪 : Type u} [CommRing 𝒪] {G : Type v} [Group G] (S : Set G) (hS : Subgroup.closure S = ⊤) :
    RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 G)) =
      Ideal.span ((fun g => MonoidAlgebra.of 𝒪 G g - 1) '' S) := by
  apply le_antisymm
  · intro x hx
    rw [RingHom.mem_ker, Bialgebra.counitAlgHom_apply] at hx

    have hdecomp : x = x.coeff.sum (fun g a => a • (MonoidAlgebra.of 𝒪 G g - 1)) +
        algebraMap 𝒪 (MonoidAlgebra 𝒪 G) (Coalgebra.counit (R := 𝒪) x) := by
      have hc : Coalgebra.counit (R := 𝒪) x = x.coeff.sum (fun _ a => a) := by
        conv_lhs => rw [← MonoidAlgebra.sum_coeff_single x]
        rw [Finsupp.sum, map_sum, Finsupp.sum]
        refine Finset.sum_congr rfl fun g _ => ?_
        rw [MonoidAlgebra.counit_single, CommSemiring.counit_apply]
      rw [hc, Finsupp.sum, Finsupp.sum, map_sum, ← Finset.sum_add_distrib]
      conv_lhs => rw [← MonoidAlgebra.sum_coeff_single x, Finsupp.sum]
      refine Finset.sum_congr rfl fun g _ => ?_
      rw [smul_sub, Algebra.algebraMap_eq_smul_one, sub_add_cancel, MonoidAlgebra.of_apply,
        MonoidAlgebra.smul_single', mul_one]
    rw [hdecomp, hx, map_zero, add_zero, Finsupp.sum]
    exact Submodule.sum_mem _ fun g _ => Submodule.smul_of_tower_mem _ _ (of_sub_one_mem_span S hS g)
  · rw [Ideal.span_le]
    rintro _ ⟨s, -, rfl⟩
    rw [SetLike.mem_coe, RingHom.mem_ker, map_sub, Bialgebra.counitAlgHom_apply, counit_of, map_one, sub_self]

end S_MonoidAlgebra_ker_counitAlgHom_eq_span_of_closure_eq_top
end P2MW
end

-- merged from Theorems/Thm_MonoidAlgebra_ker_counitAlgHom_eq_span_of_closure_eq_top.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v
theorem MonoidAlgebra.ker_counitAlgHom_eq_span_of_closure_eq_top {𝒪 : Type u} [CommRing 𝒪] {G : Type v} [Group G] (S : Set G) (hS : Subgroup.closure S = ⊤) : RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 G)) = Ideal.span ((fun g => MonoidAlgebra.of 𝒪 G g - 1) '' S) := by p2m_exact_reverting @_root_.P2MW.S_MonoidAlgebra_ker_counitAlgHom_eq_span_of_closure_eq_top.solution

end
