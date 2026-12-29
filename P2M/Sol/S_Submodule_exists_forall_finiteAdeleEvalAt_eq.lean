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
namespace P2MW.S_Submodule_exists_forall_finiteAdeleEvalAt_eq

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

end Coord

section Boxes

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem la_localBox_eq_closure (Λ : Submodule ℤ K) (v : HOS) :
    Submodule.localBox Λ v = AddSubgroup.closure
      {x : K ⊗[ℚ] v.adicCompletion ℚ | ∃ z ∈ Λ, ∃ s : v.adicCompletion ℚ,
        s ∈ (v.adicCompletionIntegers ℚ).toSubring ∧ x = z ⊗ₜ[ℚ] s} := rfl

theorem la_mem_localBox_iff_coord {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (v : HOS)
    (t : K ⊗[ℚ] v.adicCompletion ℚ) :
    t ∈ Submodule.localBox (Submodule.span ℤ (Set.range b)) v ↔
      ∀ i, la_coord (v.adicCompletion ℚ) b i t ∈ v.adicCompletionIntegers ℚ := by
  rw [la_localBox_eq_closure]
  exact la_mem_closure_iff_coord (v.adicCompletion ℚ) b (v.adicCompletionIntegers ℚ).toSubring t

end Boxes

section LatticeBasis

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem la_exists_basis_of_isLattice (M : Submodule ℤ K) [Submodule.IsLattice ℚ M] :
    ∃ (n : ℕ) (bM : Module.Basis (Fin n) ℚ K), Submodule.span ℤ (Set.range bM) = M := by
  classical
  haveI : Module.Finite ℤ ↥M := Submodule.IsLattice.finite ℚ _
  haveI : Module.Free ℤ ↥M := Submodule.IsLattice.free ℚ _
  let n := Module.finrank ℤ ↥M
  let bZ : Module.Basis (Fin n) ℤ ↥M := Module.finBasis ℤ ↥M
  refine ⟨n, bZ.extendOfIsLattice ℚ, ?_⟩
  have hrange : Set.range (bZ.extendOfIsLattice ℚ) = M.subtype '' Set.range bZ := by
    ext x
    simp only [Set.mem_range, Module.Basis.extendOfIsLattice_apply, Submodule.coe_subtype]
    exact ⟨fun ⟨k, hk⟩ => ⟨bZ k, ⟨k, rfl⟩, hk⟩, fun ⟨y, ⟨k, hk⟩, hy⟩ => ⟨k, by rw [hk]; exact hy⟩⟩
  rw [hrange, ← Submodule.map_span, bZ.span_eq, Submodule.map_top, Submodule.range_subtype]

theorem la_exists_basis (Λ : Submodule ℤ K) (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set K) = ⊤) :
    ∃ (n : ℕ) (bM : Module.Basis (Fin n) ℚ K), Submodule.span ℤ (Set.range bM) = Λ := by
  haveI : Submodule.IsLattice ℚ Λ := ⟨hfg, hspan⟩
  exact la_exists_basis_of_isLattice Λ

end LatticeBasis

section Main

variable {D : Type*} [Ring D] [Algebra ℚ D]

theorem la_L4b (Λ : Submodule ℤ D) (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (x : (v : HOS) → D ⊗[ℚ] v.adicCompletion ℚ)
    (hx : ∀ᶠ v in Filter.cofinite, x v ∈ Submodule.localBox Λ v) :
    ∃ y : D ⊗[ℚ] 𝔸f, ∀ v : HOS, Submodule.finiteAdeleEvalAt D v y = x v := by
  obtain ⟨n, b, hb⟩ := la_exists_basis Λ hfg hspan
  let c : Fin n → (v : HOS) → v.adicCompletion ℚ := fun i v => la_coord (v.adicCompletion ℚ) b i (x v)
  have hc : ∀ i, ∀ᶠ v in Filter.cofinite, c i v ∈ v.adicCompletionIntegers ℚ := by
    intro i
    refine hx.mono fun v hv => ?_
    rw [← hb] at hv
    exact (la_mem_localBox_iff_coord b v (x v)).mp hv i
  let a : Fin n → 𝔸f := fun i => ⟨c i, hc i⟩
  refine ⟨∑ i, b i ⊗ₜ[ℚ] a i, fun v => ?_⟩
  rw [map_sum]
  simp only [Submodule.finiteAdeleEvalAt_tmul]
  exact la_sum_tmul_coord (v.adicCompletion ℚ) b (x v)

end Main

end

section Solution
open scoped TensorProduct
open IsDedekindDomain NumberField

theorem solution
    {D : Type*} [Ring D] [Algebra ℚ D]
    (Λ : Submodule ℤ D) (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (x : (v : HeightOneSpectrum (𝓞 ℚ)) → D ⊗[ℚ] v.adicCompletion ℚ)
    (hx : ∀ᶠ v in Filter.cofinite, x v ∈ Submodule.localBox Λ v) :
    ∃ y : D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ,
      ∀ v : HeightOneSpectrum (𝓞 ℚ), Submodule.finiteAdeleEvalAt D v y = x v :=
  la_L4b Λ hfg hspan x hx

end Solution
