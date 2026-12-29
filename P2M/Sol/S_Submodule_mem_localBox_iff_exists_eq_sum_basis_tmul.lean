module
public import Mathlib
public import Definitions.Def_Submodule_FiniteAdeleBox
public import Definitions.Def_Submodule_LocalBox
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Submodule_mem_localBox_iff_exists_eq_sum_basis_tmul

open scoped TensorProduct
open IsDedekindDomain NumberField

noncomputable section

local notation "𝔸f" => FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "HOS" => HeightOneSpectrum (𝓞 ℚ)

section Coord

variable {K : Type*} [Ring K] [Algebra ℚ K]
variable (S : Type*) [CommRing S] [Algebra ℚ S]

def la_coord {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) : K ⊗[ℚ] S →ₗ[ℚ] S :=
  TensorProduct.lift ((LinearMap.lsmul ℚ S).comp (b.coord i))

theorem la_coord_tmul {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) (z : K) (s : S) :
    la_coord S b i (z ⊗ₜ[ℚ] s) = (b.repr z i) • s := by
  unfold la_coord
  rw [TensorProduct.lift.tmul]
  rfl

theorem la_sum_tmul_coord {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (t : K ⊗[ℚ] S) :
    ∑ i, (b i) ⊗ₜ[ℚ] (la_coord S b i t) = t := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero, TensorProduct.tmul_zero, Finset.sum_const_zero]
  | tmul z s =>
      simp only [la_coord_tmul]
      calc ∑ i, b i ⊗ₜ[ℚ] ((b.repr z) i • s)
          = ∑ i, ((b.repr z) i • b i) ⊗ₜ[ℚ] s := by
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [TensorProduct.smul_tmul]
        _ = (∑ i, (b.repr z) i • b i) ⊗ₜ[ℚ] s := by rw [TensorProduct.sum_tmul]
        _ = z ⊗ₜ[ℚ] s := by rw [b.sum_repr]
  | add x y hx hy =>
      simp only [map_add, TensorProduct.tmul_add, Finset.sum_add_distrib, hx, hy]

theorem la_coord_tmul_mem {ι : Type*} (b : Module.Basis ι ℚ K) (R : Subring S) (i : ι)
    {z : K} (hz : z ∈ Submodule.span ℤ (Set.range b)) {s : S} (hs : s ∈ R) :
    la_coord S b i (z ⊗ₜ[ℚ] s) ∈ R := by
  rw [la_coord_tmul]
  obtain ⟨m, hm⟩ := (Module.Basis.mem_span_iff_repr_mem ℤ b z).mp hz i
  rw [← hm, Algebra.smul_def]
  refine R.mul_mem ?_ hs
  have h1 : (algebraMap ℤ ℚ m) = ((m : ℤ) : ℚ) := by rw [algebraMap_int_eq, Int.coe_castRingHom]
  rw [h1, map_intCast]
  exact intCast_mem R m

theorem la_mem_closure_iff_coord {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (R : Subring S)
    (t : K ⊗[ℚ] S) :
    t ∈ AddSubgroup.closure
        {x : K ⊗[ℚ] S | ∃ z ∈ Submodule.span ℤ (Set.range b), ∃ s : S, s ∈ R ∧ x = z ⊗ₜ[ℚ] s}
      ↔ ∀ i, la_coord S b i t ∈ R := by
  constructor
  · intro ht i
    have hle : AddSubgroup.closure
        {x : K ⊗[ℚ] S | ∃ z ∈ Submodule.span ℤ (Set.range b), ∃ s : S, s ∈ R ∧ x = z ⊗ₜ[ℚ] s}
        ≤ (R.toAddSubgroup).comap (la_coord S b i).toAddMonoidHom := by
      rw [AddSubgroup.closure_le]
      rintro x ⟨z, hz, s, hs, rfl⟩
      rw [SetLike.mem_coe, AddSubgroup.mem_comap]
      exact la_coord_tmul_mem S b R i hz hs
    exact hle ht
  · intro h
    rw [← la_sum_tmul_coord S b t]
    refine AddSubgroup.sum_mem _ fun i _ => ?_
    exact AddSubgroup.subset_closure
      ⟨b i, Submodule.subset_span (Set.mem_range_self i), la_coord S b i t, h i, rfl⟩

theorem la_mem_closure_iff_exists {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (R : Subring S)
    (t : K ⊗[ℚ] S) :
    t ∈ AddSubgroup.closure
        {x : K ⊗[ℚ] S | ∃ z ∈ Submodule.span ℤ (Set.range b), ∃ s : S, s ∈ R ∧ x = z ⊗ₜ[ℚ] s}
      ↔ ∃ c : ι → S, (∀ i, c i ∈ R) ∧ t = ∑ i, b i ⊗ₜ[ℚ] c i := by
  constructor
  · intro ht
    refine ⟨fun i => la_coord S b i t, (la_mem_closure_iff_coord S b R t).mp ht, ?_⟩
    exact (la_sum_tmul_coord S b t).symm
  · rintro ⟨c, hc, rfl⟩
    refine AddSubgroup.sum_mem _ fun i _ => ?_
    exact AddSubgroup.subset_closure
      ⟨b i, Submodule.subset_span (Set.mem_range_self i), c i, hc i, rfl⟩

end Coord

section Boxes

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem la_localBox_eq_closure (Λ : Submodule ℤ K) (v : HOS) :
    Submodule.localBox Λ v = AddSubgroup.closure
      {x : K ⊗[ℚ] v.adicCompletion ℚ | ∃ z ∈ Λ, ∃ s : v.adicCompletion ℚ,
        s ∈ (v.adicCompletionIntegers ℚ).toSubring ∧ x = z ⊗ₜ[ℚ] s} := rfl

end Boxes

section LatticeBasis

variable {K : Type*} [Ring K] [Algebra ℚ K]

end LatticeBasis

section Main

variable {D : Type*} [Ring D] [Algebra ℚ D]

theorem la_L1c {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ D) (Λ : Submodule ℤ D)
    (hb : Submodule.span ℤ (Set.range b) = Λ) (v : HOS) (x : D ⊗[ℚ] v.adicCompletion ℚ) :
    x ∈ Submodule.localBox Λ v ↔
      ∃ c : ι → v.adicCompletion ℚ, (∀ i, c i ∈ v.adicCompletionIntegers ℚ) ∧ x = ∑ i, b i ⊗ₜ[ℚ] c i := by
  rw [← hb, la_localBox_eq_closure]
  exact la_mem_closure_iff_exists (v.adicCompletion ℚ) b (v.adicCompletionIntegers ℚ).toSubring x

end Main

end

section Solution
open scoped TensorProduct
open IsDedekindDomain NumberField

theorem solution
    {D : Type*} [Ring D] [Algebra ℚ D] {ι : Type*} [Fintype ι]
    (b : Module.Basis ι ℚ D) (Λ : Submodule ℤ D) (hb : Submodule.span ℤ (Set.range b) = Λ)
    (v : HeightOneSpectrum (𝓞 ℚ)) (x : D ⊗[ℚ] v.adicCompletion ℚ) :
    x ∈ Submodule.localBox Λ v ↔
      ∃ c : ι → v.adicCompletion ℚ,
        (∀ i, c i ∈ v.adicCompletionIntegers ℚ) ∧ x = ∑ i, b i ⊗ₜ[ℚ] c i :=
  la_L1c b Λ hb v x

end Solution
