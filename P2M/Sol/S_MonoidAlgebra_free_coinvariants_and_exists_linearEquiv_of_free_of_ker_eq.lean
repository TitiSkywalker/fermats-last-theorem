module

public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
public import Mathlib.RingTheory.Ideal.Operations
public import Mathlib.LinearAlgebra.Quotient.Basic
public import Mathlib.LinearAlgebra.FreeModule.Basic
public import Mathlib.LinearAlgebra.Dimension.Basic
public import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
public import Mathlib.LinearAlgebra.Isomorphisms
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Finiteness.Basic
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_MonoidAlgebra_free_coinvariants_and_exists_linearEquiv_of_free_of_ker_eq

set_option autoImplicit false

open Module

noncomputable section

namespace TWCoinvariants

section Coinvariants

variable {𝒪 : Type*} [CommRing 𝒪] {Δ : Type*} [CommMonoid Δ]
variable {M : Type*} [AddCommGroup M] [Module (MonoidAlgebra 𝒪 Δ) M] [Module 𝒪 M]
  [IsScalarTower 𝒪 (MonoidAlgebra 𝒪 Δ) M]

abbrev aug (𝒪 : Type*) [CommRing 𝒪] (Δ : Type*) [CommMonoid Δ] : Ideal (MonoidAlgebra 𝒪 Δ) :=
  RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 Δ))

abbrev augSmul (𝒪 : Type*) [CommRing 𝒪] (Δ : Type*) [CommMonoid Δ] (M : Type*) [AddCommGroup M]
    [Module (MonoidAlgebra 𝒪 Δ) M] : Submodule (MonoidAlgebra 𝒪 Δ) M :=
  aug 𝒪 Δ • (⊤ : Submodule (MonoidAlgebra 𝒪 Δ) M)

theorem mem_aug_iff (a : MonoidAlgebra 𝒪 Δ) : a ∈ aug 𝒪 Δ ↔ Coalgebra.counit (R := 𝒪) a = 0 := by
  simp [aug]

variable {κ : Type*}

noncomputable def reduce (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) : M →ₗ[𝒪] (κ →₀ 𝒪) :=
  (Finsupp.mapRange.linearMap (Coalgebra.counit : MonoidAlgebra 𝒪 Δ →ₗ[𝒪] 𝒪)) ∘ₗ
    (b.repr.toLinearMap.restrictScalars 𝒪)

theorem reduce_apply (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) (m : M) (k : κ) :
    reduce b m k = Coalgebra.counit (R := 𝒪) (b.repr m k) := by
  simp [reduce]

theorem reduce_smul (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) (a : MonoidAlgebra 𝒪 Δ) (m : M) :
    reduce b (a • m) = Coalgebra.counit (R := 𝒪) a • reduce b m := by
  ext k
  simp [reduce_apply, Finsupp.smul_apply, smul_eq_mul]

theorem reduce_basis (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) (k : κ) :
    reduce b (b k) = Finsupp.single k 1 := by
  classical
  ext k'
  rw [reduce_apply, Basis.repr_self, Finsupp.single_apply, Finsupp.single_apply]
  split_ifs <;> simp

noncomputable def unreduce (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) : (κ →₀ 𝒪) →ₗ[𝒪] M :=
  Finsupp.linearCombination 𝒪 (fun k => b k)

theorem reduce_comp_unreduce (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) :
    reduce b ∘ₗ unreduce b = LinearMap.id := by
  ext k
  simp [unreduce, reduce_basis]

theorem reduce_surjective (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) :
    Function.Surjective (reduce b) := fun f =>
  ⟨unreduce b f, by
    have := congrArg (fun g => g f) (reduce_comp_unreduce b)
    exact this⟩

theorem reduce_eq_zero_of_mem (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) {m : M}
    (hm : m ∈ augSmul 𝒪 Δ M) : reduce b m = 0 := by
  refine Submodule.smul_induction_on hm (fun a ha n _ => ?_) (fun x y hx hy => ?_)
  · rw [reduce_smul, (mem_aug_iff a).1 ha, zero_smul]
  · rw [map_add, hx, hy, add_zero]

theorem mem_of_reduce_eq_zero (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) {m : M}
    (hm : reduce b m = 0) : m ∈ augSmul 𝒪 Δ M := by
  have hcoord : ∀ k, b.repr m k ∈ aug 𝒪 Δ := fun k => by
    rw [mem_aug_iff, ← reduce_apply, hm, Finsupp.zero_apply]
  rw [← b.linearCombination_repr m, Finsupp.linearCombination_apply, Finsupp.sum]
  exact Submodule.sum_mem _ fun k _ => Submodule.smul_mem_smul (hcoord k) Submodule.mem_top

theorem reduce_eq_zero_iff (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) (m : M) :
    reduce b m = 0 ↔ m ∈ augSmul 𝒪 Δ M :=
  ⟨mem_of_reduce_eq_zero b, reduce_eq_zero_of_mem b⟩

theorem ker_reduce_eq (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) :
    LinearMap.ker (reduce b) = (augSmul 𝒪 Δ M).restrictScalars 𝒪 := by
  ext m
  rw [LinearMap.mem_ker, Submodule.restrictScalars_mem, reduce_eq_zero_iff]

noncomputable def coinvariantsRepr (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) :
    (M ⧸ augSmul 𝒪 Δ M) ≃ₗ[𝒪] (κ →₀ 𝒪) :=
  (Submodule.Quotient.restrictScalarsEquiv 𝒪 (augSmul 𝒪 Δ M)).symm ≪≫ₗ
    (Submodule.quotEquivOfEq _ _ (ker_reduce_eq b).symm ≪≫ₗ
      (reduce b).quotKerEquivOfSurjective (reduce_surjective b))

noncomputable def coinvariantsBasis (b : Basis κ (MonoidAlgebra 𝒪 Δ) M) :
    Basis κ 𝒪 (M ⧸ augSmul 𝒪 Δ M) :=
  Basis.ofRepr (coinvariantsRepr b)

theorem free_coinvariants [Module.Free (MonoidAlgebra 𝒪 Δ) M] :
    Module.Free 𝒪 (M ⧸ augSmul 𝒪 Δ M) :=
  Module.Free.of_basis (coinvariantsBasis (Module.Free.chooseBasis (MonoidAlgebra 𝒪 Δ) M))

theorem rank_coinvariants [Nontrivial 𝒪] [Module.Free (MonoidAlgebra 𝒪 Δ) M] :
    Module.rank 𝒪 (M ⧸ augSmul 𝒪 Δ M) = Module.rank (MonoidAlgebra 𝒪 Δ) M := by
  rw [← (coinvariantsBasis (Module.Free.chooseBasis (MonoidAlgebra 𝒪 Δ) M)).mk_eq_rank'',
    ← (Module.Free.chooseBasis (MonoidAlgebra 𝒪 Δ) M).mk_eq_rank'']

end Coinvariants

section Descent

variable {𝒪 : Type*} [CommRing 𝒪] {Δ : Type*} [CommMonoid Δ]
variable {R : Type*} [Ring R] [Algebra 𝒪 R]
variable {M : Type*} [AddCommGroup M] [Module R M] [Module (MonoidAlgebra 𝒪 Δ) M] [Module 𝒪 M]
  [IsScalarTower 𝒪 (MonoidAlgebra 𝒪 Δ) M]
variable {T₀ : Type*} [Ring T₀] [Algebra 𝒪 T₀]
variable {M₀ : Type*} [AddCommGroup M₀] [Module T₀ M₀] [Module 𝒪 M₀]

variable (π : M →ₗ[𝒪] M₀)

noncomputable def descend (h : (augSmul 𝒪 Δ M).restrictScalars 𝒪 ≤ LinearMap.ker π) :
    (M ⧸ augSmul 𝒪 Δ M) →ₗ[𝒪] M₀ :=
  ((augSmul 𝒪 Δ M).restrictScalars 𝒪).liftQ π h ∘ₗ
    (Submodule.Quotient.restrictScalarsEquiv 𝒪 (augSmul 𝒪 Δ M)).symm.toLinearMap

theorem descend_mk (h : (augSmul 𝒪 Δ M).restrictScalars 𝒪 ≤ LinearMap.ker π) (m : M) :
    descend π h (Submodule.Quotient.mk m) = π m := by
  simp only [descend, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply,
    Submodule.Quotient.restrictScalarsEquiv_symm_mk, Submodule.liftQ_apply]

theorem descend_surjective (h : (augSmul 𝒪 Δ M).restrictScalars 𝒪 ≤ LinearMap.ker π)
    (hπ : Function.Surjective π) : Function.Surjective (descend π h) := fun y => by
  obtain ⟨m, rfl⟩ := hπ y
  exact ⟨Submodule.Quotient.mk m, descend_mk π h m⟩

theorem descend_injective (h : (augSmul 𝒪 Δ M).restrictScalars 𝒪 ≤ LinearMap.ker π)
    (hker : ∀ m : M, π m = 0 → m ∈ augSmul 𝒪 Δ M) : Function.Injective (descend π h) := by
  rw [injective_iff_map_eq_zero]
  intro q hq
  induction q using Submodule.Quotient.induction_on with
  | H m =>
    rw [descend_mk] at hq
    exact (Submodule.Quotient.mk_eq_zero _).2 (hker m hq)

variable (ψ : R →ₐ[𝒪] T₀) (hπψ : ∀ (x : R) (m : M), π (x • m) = ψ x • π m)

include hπψ in

theorem exists_linearEquiv (hπ : Function.Surjective π)
    (hker : ∀ m : M, π m = 0 ↔ m ∈ augSmul 𝒪 Δ M) :
    ∃ e : (M ⧸ augSmul 𝒪 Δ M) ≃ₗ[𝒪] M₀,
      (∀ m : M, e (Submodule.Quotient.mk m) = π m) ∧
      ∀ (x : R) (m : M),
        e (Submodule.Quotient.mk (x • m)) = ψ x • e (Submodule.Quotient.mk m) := by
  have h : (augSmul 𝒪 Δ M).restrictScalars 𝒪 ≤ LinearMap.ker π := fun m hm =>
    (hker m).2 hm
  refine ⟨LinearEquiv.ofBijective (descend π h)
      ⟨descend_injective π h fun m => (hker m).1, descend_surjective π h hπ⟩,
    fun m => ?_, fun x m => ?_⟩
  · rw [LinearEquiv.ofBijective_apply, descend_mk]
  · rw [LinearEquiv.ofBijective_apply, LinearEquiv.ofBijective_apply, descend_mk, descend_mk,
      hπψ]

variable (ι : MonoidAlgebra 𝒪 Δ →ₐ[𝒪] R)
  (hι : ∀ (c : MonoidAlgebra 𝒪 Δ) (m : M), c • m = ι c • m)
  (hψ : ∀ g : Δ, ψ (ι (MonoidAlgebra.of 𝒪 Δ g)) = 1)

end Descent

end TWCoinvariants

end

open TWCoinvariants in
theorem solution
    {𝒪 : Type*} [CommRing 𝒪] [Nontrivial 𝒪]
    {Δ : Type*} [CommMonoid Δ]
    {R : Type*} [Ring R] [Algebra 𝒪 R] (ι : MonoidAlgebra 𝒪 Δ →ₐ[𝒪] R)
    {M : Type*} [AddCommGroup M] [Module R M] [Module (MonoidAlgebra 𝒪 Δ) M] [Module 𝒪 M]
    [IsScalarTower 𝒪 (MonoidAlgebra 𝒪 Δ) M] [Module.Free (MonoidAlgebra 𝒪 Δ) M]
    (hι : ∀ (c : MonoidAlgebra 𝒪 Δ) (m : M), c • m = ι c • m)
    {T₀ : Type*} [Ring T₀] [Algebra 𝒪 T₀] (ψ : R →ₐ[𝒪] T₀)
    {M₀ : Type*} [AddCommGroup M₀] [Module T₀ M₀] [Module 𝒪 M₀]
    (π : M →ₗ[𝒪] M₀) (hπ : Function.Surjective π)
    (hπψ : ∀ (x : R) (m : M), π (x • m) = ψ x • π m)
    (hker : ∀ m : M, π m = 0 ↔
      m ∈ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 Δ)) •
        (⊤ : Submodule (MonoidAlgebra 𝒪 Δ) M))) :
    Module.Free 𝒪 (M ⧸ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 Δ)) •
        (⊤ : Submodule (MonoidAlgebra 𝒪 Δ) M))) ∧
    Module.rank 𝒪 (M ⧸ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 Δ)) •
        (⊤ : Submodule (MonoidAlgebra 𝒪 Δ) M))) = Module.rank (MonoidAlgebra 𝒪 Δ) M ∧
    ∃ e : (M ⧸ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 Δ)) •
        (⊤ : Submodule (MonoidAlgebra 𝒪 Δ) M))) ≃ₗ[𝒪] M₀,
      (∀ m : M, e (Submodule.Quotient.mk m) = π m) ∧
      ∀ (x : R) (m : M),
        e (Submodule.Quotient.mk (x • m)) = ψ x • e (Submodule.Quotient.mk m) :=

  have _ := hι
  ⟨free_coinvariants, rank_coinvariants, exists_linearEquiv π ψ hπψ hπ hker⟩

end S_MonoidAlgebra_free_coinvariants_and_exists_linearEquiv_of_free_of_ker_eq
end P2MW
end

-- merged from Theorems/Thm_MonoidAlgebra_free_coinvariants_and_exists_linearEquiv_of_free_of_ker_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem MonoidAlgebra.free_coinvariants_and_exists_linearEquiv_of_free_of_ker_eq
    {𝒪 : Type*} [CommRing 𝒪] [Nontrivial 𝒪]
    {Δ : Type*} [CommMonoid Δ]
    {R : Type*} [Ring R] [Algebra 𝒪 R] (ι : MonoidAlgebra 𝒪 Δ →ₐ[𝒪] R)
    {M : Type*} [AddCommGroup M] [Module R M] [Module (MonoidAlgebra 𝒪 Δ) M] [Module 𝒪 M]
    [IsScalarTower 𝒪 (MonoidAlgebra 𝒪 Δ) M] [Module.Free (MonoidAlgebra 𝒪 Δ) M]
    (hι : ∀ (c : MonoidAlgebra 𝒪 Δ) (m : M), c • m = ι c • m)
    {T₀ : Type*} [Ring T₀] [Algebra 𝒪 T₀] (ψ : R →ₐ[𝒪] T₀)
    {M₀ : Type*} [AddCommGroup M₀] [Module T₀ M₀] [Module 𝒪 M₀]
    (π : M →ₗ[𝒪] M₀) (hπ : Function.Surjective π)
    (hπψ : ∀ (x : R) (m : M), π (x • m) = ψ x • π m)
    (hker : ∀ m : M, π m = 0 ↔
      m ∈ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 Δ)) •
        (⊤ : Submodule (MonoidAlgebra 𝒪 Δ) M))) :
    Module.Free 𝒪 (M ⧸ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 Δ)) •
        (⊤ : Submodule (MonoidAlgebra 𝒪 Δ) M))) ∧
    Module.rank 𝒪 (M ⧸ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 Δ)) •
        (⊤ : Submodule (MonoidAlgebra 𝒪 Δ) M))) = Module.rank (MonoidAlgebra 𝒪 Δ) M ∧
    ∃ e : (M ⧸ (RingHom.ker (Bialgebra.counitAlgHom 𝒪 (MonoidAlgebra 𝒪 Δ)) •
        (⊤ : Submodule (MonoidAlgebra 𝒪 Δ) M))) ≃ₗ[𝒪] M₀,
      (∀ m : M, e (Submodule.Quotient.mk m) = π m) ∧
      ∀ (x : R) (m : M),
        e (Submodule.Quotient.mk (x • m)) = ψ x • e (Submodule.Quotient.mk m) := by p2m_exact_reverting @_root_.P2MW.S_MonoidAlgebra_free_coinvariants_and_exists_linearEquiv_of_free_of_ker_eq.solution

end
