import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.BigOperators
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.PiTensorProduct
import Mathlib
import Definitions.Def_Submodule_FiniteAdeleBox
import Definitions.Def_QuaternionAlgebra_Order
import P2M.Sol.S_IsDedekindDomain_FiniteAdeleRing_exists_mem_nonZeroDivisors_forall_mul_apply_mem_adicCompletionIntegers
import P2M.Sol.S_IsDedekindDomain_FiniteAdeleRing_exists_forall_sub_algebraMap_mem_adicCompletionIntegers
import Theorems.Thm_Submodule_ofFiniteIdele_one
namespace P2MW.S_QuaternionAlgebra_IsOrder_isUnitOf_conjByFiniteIdele_iff

open scoped TensorProduct Pointwise nonZeroDivisors
open IsDedekindDomain NumberField

noncomputable section

local notation "𝔸f" => FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "HOS" => HeightOneSpectrum (𝓞 ℚ)

def s1_Zhat : Subring 𝔸f where
  carrier := {a | ∀ v : HOS, a v ∈ v.adicCompletionIntegers ℚ}
  mul_mem' := fun {a b} ha hb v => by
    show (a * b) v ∈ _
    have : (a * b) v = a v * b v := rfl
    rw [this]; exact mul_mem (ha v) (hb v)
  one_mem' := fun v => by
    have : (1 : 𝔸f) v = 1 := rfl
    rw [this]; exact one_mem _
  add_mem' := fun {a b} ha hb v => by
    have : (a + b) v = a v + b v := rfl
    rw [this]; exact add_mem (ha v) (hb v)
  zero_mem' := fun v => by
    have : (0 : 𝔸f) v = 0 := rfl
    rw [this]; exact zero_mem _
  neg_mem' := fun {a} ha v => by
    have : (-a) v = -(a v) := rfl
    rw [this]; exact neg_mem (ha v)

theorem s1_valued_algebraMap_apply (q : ℚ) (v : HOS) :
    Valued.v ((algebraMap ℚ 𝔸f q) v) = v.valuation ℚ q := by
  have h : (algebraMap ℚ 𝔸f q) v = ((WithVal.equiv (v.valuation ℚ)).symm q : v.adicCompletion ℚ) := rfl
  rw [h]
  exact IsDedekindDomain.HeightOneSpectrum.valuedAdicCompletion_eq_valuation' v q

theorem s1_algebraMap_apply_mem_integers_iff (q : ℚ) (v : HOS) :
    (algebraMap ℚ 𝔸f q) v ∈ v.adicCompletionIntegers ℚ ↔ v.valuation ℚ q ≤ 1 := by
  rw [IsDedekindDomain.HeightOneSpectrum.mem_adicCompletionIntegers, s1_valued_algebraMap_apply]

theorem s1_valuation_intCast_le_one (v : HOS) (m : ℤ) : v.valuation ℚ (m : ℚ) ≤ 1 := by
  have h : v.valuation ℚ (algebraMap (𝓞 ℚ) ℚ (m : 𝓞 ℚ)) ≤ 1 :=
    IsDedekindDomain.HeightOneSpectrum.valuation_le_one (K := ℚ) v (m : 𝓞 ℚ)
  rwa [map_intCast] at h

theorem s1_algebraMap_intCast_mem_Zhat (m : ℤ) : algebraMap ℚ 𝔸f (m : ℚ) ∈ s1_Zhat := fun v =>
  (s1_algebraMap_apply_mem_integers_iff _ v).mpr (s1_valuation_intCast_le_one v m)

theorem s1_exists_intCast_eq (r : 𝓞 ℚ) : ∃ m : ℤ, ((r : ℚ)) = (m : ℚ) := by
  refine ⟨Rat.ringOfIntegersEquiv r, ?_⟩
  have h0 := Rat.ringOfIntegersEquiv.symm_apply_apply r
  rw [eq_intCast Rat.ringOfIntegersEquiv.symm (Rat.ringOfIntegersEquiv r)] at h0
  calc (r : ℚ) = algebraMap (𝓞 ℚ) ℚ r := rfl
    _ = algebraMap (𝓞 ℚ) ℚ ((Rat.ringOfIntegersEquiv r : ℤ) : 𝓞 ℚ) := by rw [h0]
    _ = ((Rat.ringOfIntegersEquiv r : ℤ) : ℚ) := map_intCast _ _

theorem s1_exists_intCast_of_forall_valuation_le_one (q : ℚ)
    (h : ∀ v : HOS, v.valuation ℚ q ≤ 1) : ∃ m : ℤ, q = (m : ℚ) := by
  obtain ⟨r, hr⟩ := IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one ℚ q h
  obtain ⟨m, hm⟩ := s1_exists_intCast_eq r
  refine ⟨m, ?_⟩
  rw [← hm]
  exact hr.symm

section BoxGen

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem s1_tmul_mem_finiteAdeleBox {Λ : Submodule ℤ K} {z : K} (hz : z ∈ Λ) {a : 𝔸f}
    (ha : a ∈ s1_Zhat) : z ⊗ₜ[ℚ] a ∈ Submodule.finiteAdeleBox Λ :=
  AddSubgroup.subset_closure ⟨z, hz, a, ha, rfl⟩

theorem s1_finiteAdeleBox_le_iff {Λ : Submodule ℤ K} {H : AddSubgroup (K ⊗[ℚ] 𝔸f)} :
    Submodule.finiteAdeleBox Λ ≤ H ↔ ∀ z ∈ Λ, ∀ a : 𝔸f, a ∈ s1_Zhat → z ⊗ₜ[ℚ] a ∈ H := by
  unfold Submodule.finiteAdeleBox
  rw [AddSubgroup.closure_le]
  constructor
  · intro h z hz a ha
    exact h ⟨z, hz, a, ha, rfl⟩
  · rintro h x ⟨z, hz, a, ha, rfl⟩
    exact h z hz a ha

end BoxGen

section Slice

variable {K : Type*} [Ring K] [Algebra ℚ K]

def s1_coord {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) : K ⊗[ℚ] 𝔸f →ₗ[ℚ] 𝔸f :=
  TensorProduct.lift ((LinearMap.lsmul ℚ 𝔸f).comp (b.coord i))

theorem s1_coord_tmul {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) (z : K) (a : 𝔸f) :
    s1_coord b i (z ⊗ₜ[ℚ] a) = (b.repr z i) • a := by
  unfold s1_coord
  rw [TensorProduct.lift.tmul]
  rfl

theorem s1_coord_mem_Zhat_of_mem_finiteAdeleBox {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι)
    {t : K ⊗[ℚ] 𝔸f} (ht : t ∈ Submodule.finiteAdeleBox (Submodule.span ℤ (Set.range b))) :
    s1_coord b i t ∈ s1_Zhat := by
  have hle : Submodule.finiteAdeleBox (Submodule.span ℤ (Set.range b))
      ≤ (s1_Zhat.toAddSubgroup).comap (s1_coord b i).toAddMonoidHom := by
    rw [s1_finiteAdeleBox_le_iff]
    intro z hz a ha
    rw [AddSubgroup.mem_comap]
    show s1_coord b i (z ⊗ₜ[ℚ] a) ∈ s1_Zhat
    rw [s1_coord_tmul]
    obtain ⟨m, hm⟩ := (Module.Basis.mem_span_iff_repr_mem ℤ b z).mp hz i
    rw [← hm, Algebra.smul_def]
    refine mul_mem ?_ ha
    have : (algebraMap ℤ ℚ m) = ((m : ℤ) : ℚ) := by rw [algebraMap_int_eq, Int.coe_castRingHom]
    rw [this]
    exact s1_algebraMap_intCast_mem_Zhat m
  exact hle ht

theorem s1_tmul_one_mem_finiteAdeleBox_iff {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (z : K) :
    z ⊗ₜ[ℚ] (1 : 𝔸f) ∈ Submodule.finiteAdeleBox (Submodule.span ℤ (Set.range b))
      ↔ z ∈ Submodule.span ℤ (Set.range b) := by
  constructor
  · intro hz
    rw [Module.Basis.mem_span_iff_repr_mem ℤ b z]
    intro i
    have hc := s1_coord_mem_Zhat_of_mem_finiteAdeleBox b i hz
    rw [s1_coord_tmul, Algebra.smul_def, mul_one] at hc
    have hval : ∀ v : HOS, v.valuation ℚ (b.repr z i) ≤ 1 := fun v =>
      (s1_algebraMap_apply_mem_integers_iff _ v).mp (hc v)
    obtain ⟨m, hm⟩ := s1_exists_intCast_of_forall_valuation_le_one _ hval
    refine ⟨m, ?_⟩
    rw [hm, algebraMap_int_eq, Int.coe_castRingHom]
  · intro hz
    exact s1_tmul_mem_finiteAdeleBox hz (one_mem _)

end Slice

section LatticeBasis

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem s1_exists_basis_of_isLattice (M : Submodule ℤ K) [Submodule.IsLattice ℚ M] :
    ∃ (n : ℕ) (bM : Module.Basis (Fin n) ℚ K), Submodule.span ℤ (Set.range bM) = M := by
  classical
  haveI : Module.Finite ℤ ↥M := Submodule.IsLattice.finite ℚ _
  haveI : Module.Free ℤ ↥M := Submodule.IsLattice.free ℚ _
  let n := Module.finrank ℤ ↥M
  let bZ : Module.Basis (Fin n) ℤ ↥M := Module.finBasis ℤ ↥M
  refine ⟨n, bZ.extendOfIsLattice ℚ, ?_⟩
  have hrange : Set.range (bZ.extendOfIsLattice ℚ) = M.subtype '' Set.range bZ := by
    ext x
    simp only [Set.mem_range, Module.Basis.extendOfIsLattice_apply, Set.mem_image,
      Submodule.coe_subtype]
    exact ⟨fun ⟨k, hk⟩ => ⟨bZ k, ⟨k, rfl⟩, hk⟩, fun ⟨y, ⟨k, hk⟩, hy⟩ => ⟨k, by rw [hk]; exact hy⟩⟩
  rw [hrange, ← Submodule.map_span, bZ.span_eq, Submodule.map_top, Submodule.range_subtype]

end LatticeBasis

section Coord

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem s3_sum_tmul_coord {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (t : K ⊗[ℚ] 𝔸f) :
    ∑ i, (b i) ⊗ₜ[ℚ] (s1_coord b i t) = t := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero, TensorProduct.tmul_zero, Finset.sum_const_zero]
  | tmul z a =>
      simp only [s1_coord_tmul]
      calc ∑ i, b i ⊗ₜ[ℚ] ((b.repr z) i • a)
          = ∑ i, ((b.repr z) i • b i) ⊗ₜ[ℚ] a := by
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [TensorProduct.smul_tmul]
        _ = (∑ i, (b.repr z) i • b i) ⊗ₜ[ℚ] a := by rw [TensorProduct.sum_tmul]
        _ = z ⊗ₜ[ℚ] a := by rw [b.sum_repr]
  | add s t hs ht =>
      simp only [map_add, TensorProduct.tmul_add, Finset.sum_add_distrib, hs, ht]

theorem s3_mem_finiteAdeleBox_span_iff {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (t : K ⊗[ℚ] 𝔸f) :
    t ∈ Submodule.finiteAdeleBox (Submodule.span ℤ (Set.range b)) ↔ ∀ i, s1_coord b i t ∈ s1_Zhat := by
  constructor
  · intro ht i
    exact s1_coord_mem_Zhat_of_mem_finiteAdeleBox b i ht
  · intro h
    rw [← s3_sum_tmul_coord b t]
    refine AddSubgroup.sum_mem _ fun i _ => ?_
    exact s1_tmul_mem_finiteAdeleBox (Submodule.subset_span (Set.mem_range_self i)) (h i)

theorem s3_coord_tmul_one {ι : Type*} (b : Module.Basis ι ℚ K) (i : ι) (x : K) :
    s1_coord b i (x ⊗ₜ[ℚ] (1 : 𝔸f)) = algebraMap ℚ 𝔸f (b.repr x i) := by
  rw [s1_coord_tmul, Algebra.smul_def, mul_one]

theorem s3_exists_sub_tmul_one_mem_finiteAdeleBox
    (hSA : ∀ a : 𝔸f, ∃ q : ℚ, a - algebraMap ℚ 𝔸f q ∈ s1_Zhat)
    {ι : Type*} [Fintype ι] (b : Module.Basis ι ℚ K) (t : K ⊗[ℚ] 𝔸f) :
    ∃ x : K, t - x ⊗ₜ[ℚ] (1 : 𝔸f) ∈ Submodule.finiteAdeleBox (Submodule.span ℤ (Set.range b)) := by
  classical
  choose q hq using fun i => hSA (s1_coord b i t)
  refine ⟨∑ i, q i • b i, ?_⟩
  rw [s3_mem_finiteAdeleBox_span_iff]
  intro i
  rw [map_sub, s3_coord_tmul_one, b.repr_sum_self]
  exact hq i

end Coord

section FG
variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem s3_fg_of_le {M N : Submodule ℤ K} [Submodule.IsLattice ℚ N] (hle : M ≤ N) : M.FG := by
  haveI : IsNoetherian ℤ ↥N := isNoetherian_of_fg_of_noetherian _ (Submodule.IsLattice.fg (A := ℚ))
  have hrw : M = Submodule.map N.subtype (Submodule.comap N.subtype M) := by
    rw [Submodule.map_comap_subtype]; exact (inf_of_le_right hle).symm
  rw [hrw]; exact (IsNoetherian.noetherian _).map _
end FG

theorem s3_algebraMap_apply (q : ℚ) (v : HOS) :
    (algebraMap ℚ 𝔸f q) v = algebraMap ℚ (v.adicCompletion ℚ) q := rfl

theorem s3_hSA : ∀ a : 𝔸f, ∃ q : ℚ, a - algebraMap ℚ 𝔸f q ∈ s1_Zhat := by
  intro a
  obtain ⟨q, hq⟩ := IsDedekindDomain.FiniteAdeleRing.exists_forall_sub_algebraMap_mem_adicCompletionIntegers ℚ a
  refine ⟨q, fun v => ?_⟩
  have : (a - algebraMap ℚ 𝔸f q) v = a v - algebraMap ℚ (v.adicCompletion ℚ) q := rfl
  rw [this]
  exact hq v

theorem s3_hDen : ∀ a : 𝔸f, ∃ m : ℕ, m ≠ 0 ∧ algebraMap ℚ 𝔸f (m : ℚ) * a ∈ s1_Zhat := by
  intro a
  obtain ⟨d, hd, h⟩ :=
    IsDedekindDomain.FiniteAdeleRing.exists_mem_nonZeroDivisors_forall_mul_apply_mem_adicCompletionIntegers ℚ a
  obtain ⟨m', hm'⟩ := s1_exists_intCast_eq d
  have hd0 : (d : ℚ) ≠ 0 := by
    have : d ≠ 0 := nonZeroDivisors.ne_zero hd
    exact_mod_cast this
  have hm'0 : m' ≠ 0 := by
    rintro rfl
    rw [Int.cast_zero] at hm'
    exact hd0 hm'
  have hdm : algebraMap (𝓞 ℚ) ℚ d = (m' : ℚ) := hm'
  refine ⟨(m' ^ 2).toNat, ?_, fun v => ?_⟩
  · intro h0
    rw [Int.toNat_eq_zero] at h0
    exact absurd (lt_of_le_of_ne (sq_nonneg m') (Ne.symm (pow_ne_zero 2 hm'0))) (not_lt.mpr h0)
  have e : ((((m' ^ 2).toNat : ℕ)) : ℚ) = (m' : ℚ) * (m' : ℚ) := by
    have h1 : (((m' ^ 2).toNat : ℕ) : ℤ) = m' ^ 2 := Int.toNat_of_nonneg (sq_nonneg m')
    have h2 : (((m' ^ 2).toNat : ℕ) : ℚ) = (((((m' ^ 2).toNat : ℕ) : ℤ)) : ℚ) := by rw [Int.cast_natCast]
    rw [h2, h1, Int.cast_pow, sq]
  have : (algebraMap ℚ 𝔸f ((((m' ^ 2).toNat : ℕ)) : ℚ) * a) v
      = algebraMap ℚ (v.adicCompletion ℚ) (m' : ℚ) * (algebraMap ℚ (v.adicCompletion ℚ) (m' : ℚ) * a v) := by
    have h1 : (algebraMap ℚ 𝔸f ((((m' ^ 2).toNat : ℕ)) : ℚ) * a) v
        = (algebraMap ℚ 𝔸f ((((m' ^ 2).toNat : ℕ)) : ℚ)) v * a v := rfl
    rw [h1, s3_algebraMap_apply, e, map_mul, mul_assoc]
  rw [this]
  refine mul_mem ?_ ?_
  · rw [← s3_algebraMap_apply]
    exact (s1_algebraMap_apply_mem_integers_iff _ v).mpr (s1_valuation_intCast_le_one v m')
  · have h2 := h v
    rwa [hdm] at h2

section Multiplier

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem s3_box_mul_one_tmul_mem (Λ : Submodule ℤ K) {t : K ⊗[ℚ] 𝔸f}
    (ht : t ∈ Submodule.finiteAdeleBox Λ) {c : 𝔸f} (hc : c ∈ s1_Zhat) :
    t * ((1 : K) ⊗ₜ[ℚ] c) ∈ Submodule.finiteAdeleBox Λ := by
  refine AddSubgroup.closure_induction (p := fun t _ => t * ((1 : K) ⊗ₜ[ℚ] c) ∈ Submodule.finiteAdeleBox Λ)
    ?_ ?_ ?_ ?_ ht
  · rintro _ ⟨z, hz, a, ha, rfl⟩
    show z ⊗ₜ[ℚ] a * ((1 : K) ⊗ₜ[ℚ] c) ∈ _
    rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one]
    exact s1_tmul_mem_finiteAdeleBox hz (mul_mem ha hc)
  · show (0 : K ⊗[ℚ] 𝔸f) * ((1 : K) ⊗ₜ[ℚ] c) ∈ _
    rw [zero_mul]; exact zero_mem _
  · intro x y _ _ hx hy
    show (x + y) * ((1 : K) ⊗ₜ[ℚ] c) ∈ _
    rw [add_mul]; exact add_mem hx hy
  · intro x _ hx
    convert neg_mem hx using 1
    exact neg_mul x _

theorem s3_exists_natCast_smul_mem (Λ : Submodule ℤ K) [Submodule.IsLattice ℚ Λ] (z : K) :
    ∃ n : ℕ, n ≠ 0 ∧ (n : ℚ) • z ∈ Λ := by
  classical
  obtain ⟨m, b, hb⟩ := s1_exists_basis_of_isLattice Λ

  refine ⟨∏ i, (b.repr z i).den, ?_, ?_⟩
  · exact Finset.prod_ne_zero_iff.mpr fun i _ => (b.repr z i).den_nz
  · rw [← hb, Module.Basis.mem_span_iff_repr_mem ℤ b]
    intro i
    rw [map_smul, Finsupp.smul_apply, smul_eq_mul]
    have hdvd : ((b.repr z i).den : ℤ) ∣ ((∏ j, (b.repr z j).den : ℕ) : ℤ) := by
      exact_mod_cast Finset.dvd_prod_of_mem (fun j => (b.repr z j).den) (Finset.mem_univ i)
    obtain ⟨k, hk⟩ := hdvd
    refine ⟨k * (b.repr z i).num, ?_⟩
    show ((k * (b.repr z i).num : ℤ) : ℚ) = ((∏ j, (b.repr z j).den : ℕ) : ℚ) * b.repr z i
    have hq : ((b.repr z i).den : ℚ) * (b.repr z i) = (b.repr z i).num := by
      rw [mul_comm]; exact Rat.mul_den_eq_num (b.repr z i)
    have hk' : ((∏ j, (b.repr z j).den : ℕ) : ℚ) = ((b.repr z i).den : ℚ) * (k : ℚ) := by
      exact_mod_cast hk
    rw [hk', mul_comm ((b.repr z i).den : ℚ) (k : ℚ), mul_assoc, hq, Int.cast_mul]

theorem s3_exists_natCast_smul_mul_mem_box
    (hDen : ∀ a : 𝔸f, ∃ m : ℕ, m ≠ 0 ∧ algebraMap ℚ 𝔸f (m : ℚ) * a ∈ s1_Zhat)
    (Λ : Submodule ℤ K) [Submodule.IsLattice ℚ Λ] (g : K ⊗[ℚ] 𝔸f) :
    ∃ M : ℕ, M ≠ 0 ∧ ∀ u ∈ Submodule.finiteAdeleBox Λ, (M : ℚ) • (g * u) ∈ Submodule.finiteAdeleBox Λ := by
  classical
  obtain ⟨n, b, hb⟩ := s1_exists_basis_of_isLattice Λ

  choose m hm0 hm using fun i => hDen (s1_coord b i g)
  choose nn hnn0 hnn using fun p : Fin n × Fin n => s3_exists_natCast_smul_mem Λ (b p.1 * b p.2)
  refine ⟨(∏ i, m i) * ∏ p, nn p, ?_, ?_⟩
  · exact mul_ne_zero (Finset.prod_ne_zero_iff.mpr fun i _ => hm0 i)
      (Finset.prod_ne_zero_iff.mpr fun p _ => hnn0 p)
  intro u hu

  have hu' := (s3_mem_finiteAdeleBox_span_iff b u).mp (hb.symm ▸ hu)
  rw [← s3_sum_tmul_coord b g, ← s3_sum_tmul_coord b u, Finset.sum_mul, Finset.smul_sum]
  refine AddSubgroup.sum_mem _ fun i _ => ?_
  rw [Finset.mul_sum, Finset.smul_sum]
  refine AddSubgroup.sum_mem _ fun j _ => ?_
  rw [Algebra.TensorProduct.tmul_mul_tmul]

  have hdvd : nn (i, j) * m i ∣ (∏ i, m i) * ∏ p, nn p := by
    rw [mul_comm ((∏ i, m i)) _]
    exact mul_dvd_mul (Finset.dvd_prod_of_mem nn (Finset.mem_univ (i, j)))
      (Finset.dvd_prod_of_mem m (Finset.mem_univ i))
  obtain ⟨r, hr⟩ := hdvd
  rw [hr, show (((nn (i, j) * m i * r : ℕ)) : ℚ) = (nn (i, j) : ℚ) * ((m i * r : ℕ) : ℚ) by push_cast; ring,
    mul_smul, TensorProduct.smul_tmul', TensorProduct.smul_tmul, TensorProduct.smul_tmul']
  refine s1_tmul_mem_finiteAdeleBox (hnn (i, j)) ?_
  rw [Algebra.smul_def, Nat.cast_mul, map_mul, mul_mul_mul_comm]
  refine mul_mem (hm i) (mul_mem ?_ (hu' j))
  exact_mod_cast s1_algebraMap_intCast_mem_Zhat (r : ℤ)

end Multiplier

section Dictionary

variable {K : Type*} [Ring K] [Algebra ℚ K]

end Dictionary

section AdelicSpan

variable {K : Type*} [Ring K] [Algebra ℚ K]

end AdelicSpan

section ConjBox

variable {K : Type*} [Ring K] [Algebra ℚ K]

abbrev q15_cj (g : (K ⊗[ℚ] 𝔸f)ˣ) : (K ⊗[ℚ] 𝔸f) →+ (K ⊗[ℚ] 𝔸f) :=
  (AddMonoidHom.mulRight ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f)).comp (AddMonoidHom.mulLeft (g : K ⊗[ℚ] 𝔸f))

theorem q15_cj_apply (g : (K ⊗[ℚ] 𝔸f)ˣ) (t : K ⊗[ℚ] 𝔸f) :
    (q15_cj g) t = (g : K ⊗[ℚ] 𝔸f) * t * ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f) := by
  rw [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft, AddMonoidHom.coe_mulRight]

theorem q15_mem_conj_iff_exists (Λ : Submodule ℤ K) (g : (K ⊗[ℚ] 𝔸f)ˣ) (z : K) :
    z ∈ Submodule.conjByFiniteIdele Λ g ↔
      ∃ u ∈ Submodule.finiteAdeleBox Λ,
        (g : K ⊗[ℚ] 𝔸f) * u * ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f) = z ⊗ₜ[ℚ] (1 : 𝔸f) := by
  show z ⊗ₜ[ℚ] (1 : 𝔸f) ∈ (Submodule.finiteAdeleBox Λ).map (q15_cj g) ↔ _
  rw [AddSubgroup.mem_map]
  constructor
  · rintro ⟨u, hu, h⟩; exact ⟨u, hu, by rw [← q15_cj_apply]; exact h⟩
  · rintro ⟨u, hu, h⟩; exact ⟨u, hu, by rw [q15_cj_apply]; exact h⟩

theorem q15_mem_conj_iff_conj_mem (Λ : Submodule ℤ K) (g : (K ⊗[ℚ] 𝔸f)ˣ) (z : K) :
    z ∈ Submodule.conjByFiniteIdele Λ g ↔
      ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f) * (z ⊗ₜ[ℚ] (1 : 𝔸f)) * (g : K ⊗[ℚ] 𝔸f)
        ∈ Submodule.finiteAdeleBox Λ := by
  rw [q15_mem_conj_iff_exists]
  constructor
  · rintro ⟨u, hu, h⟩
    have : ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f) * (z ⊗ₜ[ℚ] (1 : 𝔸f)) * (g : K ⊗[ℚ] 𝔸f) = u := by
      rw [← h, ← mul_assoc, ← mul_assoc, Units.inv_mul, one_mul, mul_assoc, Units.inv_mul, mul_one]
    rw [this]; exact hu
  · intro h
    refine ⟨_, h, ?_⟩
    rw [← mul_assoc, ← mul_assoc, Units.mul_inv, one_mul, mul_assoc, Units.mul_inv, mul_one]

theorem q15_one_tmul_comm (c : 𝔸f) (x : K ⊗[ℚ] 𝔸f) :
    ((1 : K) ⊗ₜ[ℚ] c) * x = x * ((1 : K) ⊗ₜ[ℚ] c) := by
  induction x using TensorProduct.induction_on with
  | zero => rw [mul_zero, zero_mul]
  | tmul z a => rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, mul_comm c a]
  | add s t hs ht => rw [mul_add, add_mul, hs, ht]

theorem q15_exists_natCast_smul_mul_right_mem_box
    (hDen : ∀ a : 𝔸f, ∃ m : ℕ, m ≠ 0 ∧ algebraMap ℚ 𝔸f (m : ℚ) * a ∈ s1_Zhat)
    (Λ : Submodule ℤ K) [Submodule.IsLattice ℚ Λ] (g : K ⊗[ℚ] 𝔸f) :
    ∃ M : ℕ, M ≠ 0 ∧ ∀ u ∈ Submodule.finiteAdeleBox Λ, (M : ℚ) • (u * g) ∈ Submodule.finiteAdeleBox Λ := by
  classical
  obtain ⟨n, b, hb⟩ := s1_exists_basis_of_isLattice Λ
  choose m hm0 hm using fun i => hDen (s1_coord b i g)
  choose nn hnn0 hnn using fun p : Fin n × Fin n => s3_exists_natCast_smul_mem Λ (b p.1 * b p.2)
  refine ⟨(∏ i, m i) * ∏ p, nn p, ?_, ?_⟩
  · exact mul_ne_zero (Finset.prod_ne_zero_iff.mpr fun i _ => hm0 i)
      (Finset.prod_ne_zero_iff.mpr fun p _ => hnn0 p)
  intro u hu
  have hu' := (s3_mem_finiteAdeleBox_span_iff b u).mp (hb.symm ▸ hu)
  rw [← s3_sum_tmul_coord b g, ← s3_sum_tmul_coord b u, Finset.sum_mul, Finset.smul_sum]
  refine AddSubgroup.sum_mem _ fun j _ => ?_
  rw [Finset.mul_sum, Finset.smul_sum]
  refine AddSubgroup.sum_mem _ fun i _ => ?_
  rw [Algebra.TensorProduct.tmul_mul_tmul]
  have hdvd : nn (j, i) * m i ∣ (∏ i, m i) * ∏ p, nn p := by
    rw [mul_comm ((∏ i, m i)) _]
    exact mul_dvd_mul (Finset.dvd_prod_of_mem nn (Finset.mem_univ (j, i)))
      (Finset.dvd_prod_of_mem m (Finset.mem_univ i))
  obtain ⟨r, hr⟩ := hdvd
  rw [hr, show (((nn (j, i) * m i * r : ℕ)) : ℚ) = (nn (j, i) : ℚ) * ((m i * r : ℕ) : ℚ) by push_cast; ring,
    mul_smul, TensorProduct.smul_tmul', TensorProduct.smul_tmul, TensorProduct.smul_tmul']
  refine s1_tmul_mem_finiteAdeleBox (hnn (j, i)) ?_
  rw [Algebra.smul_def, Nat.cast_mul, map_mul, mul_comm (s1_coord b j u) (s1_coord b i g), mul_mul_mul_comm]
  refine mul_mem (hm i) (mul_mem ?_ (hu' j))
  exact_mod_cast s1_algebraMap_intCast_mem_Zhat (r : ℤ)

theorem q15_isLattice_conj
    (hDen : ∀ a : 𝔸f, ∃ m : ℕ, m ≠ 0 ∧ algebraMap ℚ 𝔸f (m : ℚ) * a ∈ s1_Zhat)
    (Λ : Submodule ℤ K) [Submodule.IsLattice ℚ Λ] (g : (K ⊗[ℚ] 𝔸f)ˣ) :
    Submodule.IsLattice ℚ (Submodule.conjByFiniteIdele Λ g) := by
  classical
  obtain ⟨n, b, hb⟩ := s1_exists_basis_of_isLattice Λ

  obtain ⟨M₁, hM₁, h₁⟩ := s3_exists_natCast_smul_mul_mem_box hDen Λ ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f)
  obtain ⟨M₂, hM₂, h₂⟩ := q15_exists_natCast_smul_mul_right_mem_box hDen Λ (g : K ⊗[ℚ] 𝔸f)
  obtain ⟨M₃, hM₃, h₃⟩ := s3_exists_natCast_smul_mul_mem_box hDen Λ (g : K ⊗[ℚ] 𝔸f)
  obtain ⟨M₄, hM₄, h₄⟩ := q15_exists_natCast_smul_mul_right_mem_box hDen Λ ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f)

  have hsub : ∀ z ∈ Submodule.conjByFiniteIdele Λ g, ((M₄ : ℚ) * (M₃ : ℚ)) • z ∈ Λ := by
    intro z hz
    obtain ⟨u, hu, hzu⟩ := (q15_mem_conj_iff_exists Λ g z).mp hz
    have hv : (M₃ : ℚ) • ((g : K ⊗[ℚ] 𝔸f) * u) ∈ Submodule.finiteAdeleBox Λ := h₃ u hu
    have hw := h₄ _ hv
    rw [smul_mul_assoc, ← mul_smul, hzu, TensorProduct.smul_tmul'] at hw
    rw [← hb] at hw ⊢
    exact (s1_tmul_one_mem_finiteAdeleBox_iff b _).mp hw

  have hsup : ∀ w ∈ Λ, ((M₂ : ℚ) * (M₁ : ℚ)) • w ∈ Submodule.conjByFiniteIdele Λ g := by
    intro w hw
    rw [q15_mem_conj_iff_conj_mem, ← TensorProduct.smul_tmul', mul_smul_comm, smul_mul_assoc, mul_smul]
    have h1' := h₁ _ (s1_tmul_mem_finiteAdeleBox hw (one_mem _))
    have h2' := h₂ _ h1'
    rw [smul_mul_assoc] at h2'
    exact h2'
  have hM43 : ((M₄ : ℚ) * (M₃ : ℚ)) ≠ 0 := mul_ne_zero (Nat.cast_ne_zero.mpr hM₄) (Nat.cast_ne_zero.mpr hM₃)
  have hM21 : ((M₂ : ℚ) * (M₁ : ℚ)) ≠ 0 := mul_ne_zero (Nat.cast_ne_zero.mpr hM₂) (Nat.cast_ne_zero.mpr hM₁)
  refine ⟨?_, ?_⟩
  · have hinj : Function.Injective (((((M₄ : ℚ) * (M₃ : ℚ)) • (LinearMap.id : K →ₗ[ℚ] K))).restrictScalars ℤ) := by
      intro x y hxy
      have hxy' : ((M₄ : ℚ) * (M₃ : ℚ)) • x = ((M₄ : ℚ) * (M₃ : ℚ)) • y := hxy
      exact smul_right_injective K hM43 hxy'
    refine Submodule.fg_of_fg_map_injective _ hinj (s3_fg_of_le (N := Λ) ?_)
    rintro _ ⟨z, hz, rfl⟩
    exact hsub z hz
  · apply le_antisymm le_top
    have htop : Submodule.span ℚ ((Λ : Submodule ℤ K) : Set K) = ⊤ := Submodule.IsLattice.span_eq_top
    rw [← htop, Submodule.span_le]
    intro w hw
    have h := Submodule.subset_span (R := ℚ) (s := ((Submodule.conjByFiniteIdele Λ g : Submodule ℤ K) : Set K))
      (hsup w hw)
    have : w = (((M₂ : ℚ) * (M₁ : ℚ)))⁻¹ • ((((M₂ : ℚ) * (M₁ : ℚ))) • w) := by
      rw [smul_smul, inv_mul_cancel₀ hM21, one_smul]
    rw [this]
    exact Submodule.smul_mem _ _ h

theorem q15_finiteAdeleBox_conj
    (hDen : ∀ a : 𝔸f, ∃ m : ℕ, m ≠ 0 ∧ algebraMap ℚ 𝔸f (m : ℚ) * a ∈ s1_Zhat)
    (hSA : ∀ a : 𝔸f, ∃ q : ℚ, a - algebraMap ℚ 𝔸f q ∈ s1_Zhat)
    (Λ : Submodule ℤ K) [Submodule.IsLattice ℚ Λ] (g : (K ⊗[ℚ] 𝔸f)ˣ) :
    Submodule.finiteAdeleBox (Submodule.conjByFiniteIdele Λ g) = (Submodule.finiteAdeleBox Λ).map (q15_cj g) := by
  classical
  haveI := q15_isLattice_conj hDen Λ g
  have hle : Submodule.finiteAdeleBox (Submodule.conjByFiniteIdele Λ g) ≤ (Submodule.finiteAdeleBox Λ).map (q15_cj g) := by
    rw [s1_finiteAdeleBox_le_iff]
    intro z hz a ha
    obtain ⟨u, hu, hzu⟩ := (q15_mem_conj_iff_exists Λ g z).mp hz
    refine ⟨u * ((1 : K) ⊗ₜ[ℚ] a), s3_box_mul_one_tmul_mem Λ hu ha, ?_⟩
    rw [q15_cj_apply]
    calc (g : K ⊗[ℚ] 𝔸f) * (u * ((1 : K) ⊗ₜ[ℚ] a)) * ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f)
        = (g : K ⊗[ℚ] 𝔸f) * u * (((1 : K) ⊗ₜ[ℚ] a) * ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f)) := by
          simp only [mul_assoc]
      _ = (g : K ⊗[ℚ] 𝔸f) * u * (((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f) * ((1 : K) ⊗ₜ[ℚ] a)) := by
          rw [q15_one_tmul_comm]
      _ = (g : K ⊗[ℚ] 𝔸f) * u * ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f) * ((1 : K) ⊗ₜ[ℚ] a) := by
          simp only [mul_assoc]
      _ = (z ⊗ₜ[ℚ] (1 : 𝔸f)) * ((1 : K) ⊗ₜ[ℚ] a) := by rw [hzu]
      _ = z ⊗ₜ[ℚ] a := by rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
  refine le_antisymm hle ?_
  obtain ⟨n, bJ, hbJ⟩ := s1_exists_basis_of_isLattice (Submodule.conjByFiniteIdele Λ g)
  rintro y ⟨u, hu, rfl⟩
  obtain ⟨x, hx⟩ := s3_exists_sub_tmul_one_mem_finiteAdeleBox hSA bJ ((q15_cj g) u)
  rw [hbJ] at hx
  have hgu : (q15_cj g) u ∈ (Submodule.finiteAdeleBox Λ).map (q15_cj g) := AddSubgroup.mem_map_of_mem _ hu
  have hx1 : x ⊗ₜ[ℚ] (1 : 𝔸f) ∈ (Submodule.finiteAdeleBox Λ).map (q15_cj g) := by
    have := sub_mem hgu (hle hx)
    rwa [sub_sub_cancel] at this
  have hxΦ : x ∈ Submodule.conjByFiniteIdele Λ g := (Submodule.mem_conjByFiniteIdele_iff Λ g x).mpr hx1
  have hx2 : x ⊗ₜ[ℚ] (1 : 𝔸f) ∈ Submodule.finiteAdeleBox (Submodule.conjByFiniteIdele Λ g) :=
    s1_tmul_mem_finiteAdeleBox hxΦ (one_mem _)
  have := add_mem hx hx2
  rwa [sub_add_cancel] at this

end ConjBox

section QuatPlane

p2m_open "QuaternionAlgebra P2MW.S_QuaternionAlgebra_IsOrder_isUnitOf_conjByFiniteIdele_iff.QuaternionAlgebra"
open scoped Quaternion

variable {a b : ℚ}

def q15_v2 : HOS where
  asIdeal := Ideal.span {(2 : 𝓞 ℚ)}
  isPrime := by
    have h2 : Prime (2 : 𝓞 ℚ) := by
      rw [← MulEquiv.prime_iff (Rat.ringOfIntegersEquiv : 𝓞 ℚ ≃+* ℤ).toMulEquiv]
      show Prime (Rat.ringOfIntegersEquiv (2 : 𝓞 ℚ))
      rw [map_ofNat]
      exact Int.prime_two
    exact (Ideal.span_singleton_prime h2.ne_zero).mpr h2
  ne_bot := by
    rw [Ne, Ideal.span_singleton_eq_bot]
    intro h
    have := congrArg (Rat.ringOfIntegersEquiv : 𝓞 ℚ ≃+* ℤ) h
    rw [map_ofNat, map_zero] at this
    exact absurd this (by norm_num)

theorem q15_algebraMap_adele_injective : Function.Injective (algebraMap ℚ 𝔸f) := by
  intro p q h
  have h0 : algebraMap ℚ 𝔸f (p - q) = 0 := by rw [map_sub, h, sub_self]
  have hv := s1_valued_algebraMap_apply (p - q) q15_v2
  rw [h0] at hv
  have : (0 : 𝔸f) q15_v2 = 0 := rfl
  rw [this, map_zero] at hv
  exact sub_eq_zero.mp ((Valuation.zero_iff _).mp hv.symm)

end QuatPlane

open scoped TensorProduct Pointwise Quaternion
open IsDedekindDomain NumberField

section Q7

open scoped TensorProduct Pointwise
open IsDedekindDomain NumberField

theorem q7_algebraMap_apply (q : ℚ) (v : HOS) :
    (algebraMap ℚ 𝔸f q) v = algebraMap ℚ (v.adicCompletion ℚ) q := rfl

theorem q7_valued_algebraMap_apply (q : ℚ) (v : HOS) :
    Valued.v ((algebraMap ℚ 𝔸f q) v) = v.valuation ℚ q := by
  have h : (algebraMap ℚ 𝔸f q) v = ((WithVal.equiv (v.valuation ℚ)).symm q : v.adicCompletion ℚ) := rfl
  rw [h]
  exact IsDedekindDomain.HeightOneSpectrum.valuedAdicCompletion_eq_valuation' v q

theorem q7_algebraMap_apply_mem_integers_iff (q : ℚ) (v : HOS) :
    (algebraMap ℚ 𝔸f q) v ∈ v.adicCompletionIntegers ℚ ↔ v.valuation ℚ q ≤ 1 := by
  rw [IsDedekindDomain.HeightOneSpectrum.mem_adicCompletionIntegers, q7_valued_algebraMap_apply]

theorem q7_valuation_intCast_le_one (v : HOS) (m : ℤ) : v.valuation ℚ (m : ℚ) ≤ 1 := by
  have h : v.valuation ℚ (algebraMap (𝓞 ℚ) ℚ (m : 𝓞 ℚ)) ≤ 1 :=
    IsDedekindDomain.HeightOneSpectrum.valuation_le_one (K := ℚ) v (m : 𝓞 ℚ)
  rwa [map_intCast] at h

theorem q7_exists_intCast_eq (r : 𝓞 ℚ) : ∃ m : ℤ, ((r : ℚ)) = (m : ℚ) := by
  refine ⟨Rat.ringOfIntegersEquiv r, ?_⟩
  have h0 := Rat.ringOfIntegersEquiv.symm_apply_apply r
  rw [eq_intCast Rat.ringOfIntegersEquiv.symm (Rat.ringOfIntegersEquiv r)] at h0
  calc (r : ℚ) = algebraMap (𝓞 ℚ) ℚ r := rfl
    _ = algebraMap (𝓞 ℚ) ℚ ((Rat.ringOfIntegersEquiv r : ℤ) : 𝓞 ℚ) := by rw [h0]
    _ = ((Rat.ringOfIntegersEquiv r : ℤ) : ℚ) := map_intCast _ _

theorem q7_hDen (a : 𝔸f) : ∃ m : ℕ, m ≠ 0 ∧
    ∀ v : HOS, (algebraMap ℚ 𝔸f (m : ℚ) * a) v ∈ v.adicCompletionIntegers ℚ := by
  obtain ⟨d, hd, h⟩ :=
    IsDedekindDomain.FiniteAdeleRing.exists_mem_nonZeroDivisors_forall_mul_apply_mem_adicCompletionIntegers ℚ a
  obtain ⟨m', hm'⟩ := q7_exists_intCast_eq d
  have hd0 : (d : ℚ) ≠ 0 := by
    have : d ≠ 0 := nonZeroDivisors.ne_zero hd
    exact_mod_cast this
  have hm'0 : m' ≠ 0 := by
    rintro rfl
    rw [Int.cast_zero] at hm'
    exact hd0 hm'
  have hdm : algebraMap (𝓞 ℚ) ℚ d = (m' : ℚ) := hm'
  refine ⟨m'.natAbs ^ 2, pow_ne_zero _ (Int.natAbs_ne_zero.mpr hm'0), fun v => ?_⟩
  have e : (((m'.natAbs ^ 2 : ℕ)) : ℚ) = (m' : ℚ) * (m' : ℚ) := by
    have hz : ((m'.natAbs : ℤ)) * (m'.natAbs : ℤ) = m' * m' := Int.natAbs_mul_self' m'
    rw [sq, Nat.cast_mul, ← Int.cast_natCast, ← Int.cast_mul, hz, Int.cast_mul]
  have : (algebraMap ℚ 𝔸f (((m'.natAbs ^ 2 : ℕ)) : ℚ) * a) v
      = algebraMap ℚ (v.adicCompletion ℚ) (m' : ℚ) * (algebraMap ℚ (v.adicCompletion ℚ) (m' : ℚ) * a v) := by
    have h1 : (algebraMap ℚ 𝔸f (((m'.natAbs ^ 2 : ℕ)) : ℚ) * a) v
        = (algebraMap ℚ 𝔸f (((m'.natAbs ^ 2 : ℕ)) : ℚ)) v * a v := rfl
    rw [h1, q7_algebraMap_apply, e, map_mul, mul_assoc]
  rw [this]
  refine mul_mem ?_ ?_
  · rw [← q7_algebraMap_apply]
    exact (q7_algebraMap_apply_mem_integers_iff _ v).mpr (q7_valuation_intCast_le_one v m')
  · have h2 := h v
    rwa [hdm] at h2

section Box

variable {D : Type*} [Ring D] [Algebra ℚ D]

theorem q7_one_integral (v : HOS) : (1 : 𝔸f) v ∈ v.adicCompletionIntegers ℚ := by
  have h : (1 : 𝔸f) v = 1 := rfl
  rw [h]; exact one_mem _

theorem q7_tmul_mem_box (Λ : Submodule ℤ D) {z : D} (hz : z ∈ Λ) {a : 𝔸f}
    (ha : ∀ v : HOS, a v ∈ v.adicCompletionIntegers ℚ) :
    z ⊗ₜ[ℚ] a ∈ Submodule.finiteAdeleBox Λ :=
  AddSubgroup.subset_closure ⟨z, hz, a, ha, rfl⟩

theorem q7_one_mem_box (Λ : Submodule ℤ D) (hone : (1 : D) ∈ Λ) :
    (1 : D ⊗[ℚ] 𝔸f) ∈ Submodule.finiteAdeleBox Λ := by
  rw [Algebra.TensorProduct.one_def]
  exact q7_tmul_mem_box Λ hone q7_one_integral

theorem q7_tmul_mul_mem_box (Λ : Submodule ℤ D) (hmul : ∀ x ∈ Λ, ∀ y ∈ Λ, x * y ∈ Λ)
    {z : D} (hz : z ∈ Λ) {a : 𝔸f} (ha : ∀ v : HOS, a v ∈ v.adicCompletionIntegers ℚ)
    {t : D ⊗[ℚ] 𝔸f} (ht : t ∈ Submodule.finiteAdeleBox Λ) :
    (z ⊗ₜ[ℚ] a) * t ∈ Submodule.finiteAdeleBox Λ := by
  unfold Submodule.finiteAdeleBox at ht ⊢
  refine AddSubgroup.closure_induction (p := fun t _ => (z ⊗ₜ[ℚ] a) * t ∈ _) ?_ ?_ ?_ ?_ ht
  · rintro _ ⟨z', hz', a', ha', rfl⟩
    rw [Algebra.TensorProduct.tmul_mul_tmul]
    refine AddSubgroup.subset_closure ⟨z * z', hmul z hz z' hz', a * a', fun v => ?_, rfl⟩
    have h : (a * a') v = a v * a' v := rfl
    rw [h]; exact mul_mem (ha v) (ha' v)
  · show z ⊗ₜ[ℚ] a * 0 ∈ _
    rw [mul_zero]; exact zero_mem _
  · intro x y _ _ hx hy
    rw [mul_add]; exact add_mem hx hy
  · intro x _ hx
    convert neg_mem hx using 1
    exact mul_neg (z ⊗ₜ[ℚ] a) x

theorem q7_box_mul_mem (Λ : Submodule ℤ D) (hmul : ∀ x ∈ Λ, ∀ y ∈ Λ, x * y ∈ Λ)
    {s t : D ⊗[ℚ] 𝔸f} (hs : s ∈ Submodule.finiteAdeleBox Λ) (ht : t ∈ Submodule.finiteAdeleBox Λ) :
    s * t ∈ Submodule.finiteAdeleBox Λ := by
  have ht' := ht
  unfold Submodule.finiteAdeleBox at hs
  refine AddSubgroup.closure_induction (p := fun s _ => s * t ∈ Submodule.finiteAdeleBox Λ) ?_ ?_ ?_ ?_ hs
  · rintro _ ⟨z, hz, a, ha, rfl⟩
    exact q7_tmul_mul_mem_box Λ hmul hz ha ht'
  · show 0 * t ∈ _
    rw [zero_mul]; exact zero_mem _
  · intro x₁ x₂ _ _ h₁ h₂
    rw [add_mul]; exact add_mem h₁ h₂
  · intro x₁ _ h₁
    convert neg_mem h₁ using 1
    exact neg_mul x₁ t

theorem q7_natCast_smul_mem_box (Λ : Submodule ℤ D) {t : D ⊗[ℚ] 𝔸f}
    (ht : t ∈ Submodule.finiteAdeleBox Λ) (n : ℕ) : (n : ℚ) • t ∈ Submodule.finiteAdeleBox Λ := by
  rw [Nat.cast_smul_eq_nsmul]
  exact AddSubgroup.nsmul_mem _ ht n

theorem q7_exists_natCast_smul_mem (Λ : Submodule ℤ D) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (z : D) : ∃ n : ℕ, n ≠ 0 ∧ (n : ℚ) • z ∈ Λ := by
  have hz : z ∈ Submodule.span ℚ (Λ : Set D) := by rw [hspan]; exact Submodule.mem_top
  induction hz using Submodule.span_induction with
  | mem x hx => exact ⟨1, one_ne_zero, by rw [Nat.cast_one, one_smul]; exact hx⟩
  | zero => exact ⟨1, one_ne_zero, by rw [smul_zero]; exact Λ.zero_mem⟩
  | add x y _ _ hx hy =>
      obtain ⟨m, hm0, hm⟩ := hx
      obtain ⟨n, hn0, hn⟩ := hy
      refine ⟨m * n, mul_ne_zero hm0 hn0, ?_⟩
      have e1 : ((m * n : ℕ) : ℚ) • x = n • ((m : ℚ) • x) := by
        rw [Nat.cast_mul, mul_comm, mul_smul, Nat.cast_smul_eq_nsmul]
      have e2 : ((m * n : ℕ) : ℚ) • y = m • ((n : ℚ) • y) := by
        rw [Nat.cast_mul, mul_smul, Nat.cast_smul_eq_nsmul]
      rw [smul_add, e1, e2]
      exact Λ.add_mem (nsmul_mem hm n) (nsmul_mem hn m)
  | smul q x _ hx =>
      obtain ⟨n, hn0, hn⟩ := hx
      refine ⟨q.den * n, mul_ne_zero q.den_nz hn0, ?_⟩
      have e : ((q.den * n : ℕ) : ℚ) • (q • x) = (q.num : ℤ) • ((n : ℚ) • x) := by
        rw [Nat.cast_mul, smul_smul, mul_assoc, mul_comm (n : ℚ) q, ← mul_assoc, mul_comm (q.den : ℚ) q,
          Rat.mul_den_eq_num, mul_smul, Int.cast_smul_eq_zsmul]
      rw [e]
      exact Λ.smul_mem q.num hn

theorem q7_box_full (Λ : Submodule ℤ D) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (w : D ⊗[ℚ] 𝔸f) : ∃ N : ℕ, N ≠ 0 ∧ (N : ℚ) • w ∈ Submodule.finiteAdeleBox Λ := by
  induction w using TensorProduct.induction_on with
  | zero => exact ⟨1, one_ne_zero, by rw [smul_zero]; exact zero_mem _⟩
  | tmul z a =>
      obtain ⟨n, hn0, hn⟩ := q7_exists_natCast_smul_mem Λ hspan z
      obtain ⟨m, hm0, hm⟩ := q7_hDen a
      refine ⟨n * m, mul_ne_zero hn0 hm0, ?_⟩
      have e : ((n * m : ℕ) : ℚ) • (z ⊗ₜ[ℚ] a) = ((n : ℚ) • z) ⊗ₜ[ℚ] ((m : ℚ) • a) := by
        rw [Nat.cast_mul, mul_comm, mul_smul, TensorProduct.smul_tmul', TensorProduct.smul_tmul',
          TensorProduct.smul_tmul]
      rw [e]
      refine q7_tmul_mem_box Λ hn fun v => ?_
      rw [Algebra.smul_def]
      exact hm v
  | add x y hx hy =>
      obtain ⟨M, hM0, hM⟩ := hx
      obtain ⟨N, hN0, hN⟩ := hy
      refine ⟨M * N, mul_ne_zero hM0 hN0, ?_⟩
      have e1 : ((M * N : ℕ) : ℚ) • x = (N : ℚ) • ((M : ℚ) • x) := by
        rw [Nat.cast_mul, mul_comm, mul_smul]
      have e2 : ((M * N : ℕ) : ℚ) • y = (M : ℚ) • ((N : ℚ) • y) := by
        rw [Nat.cast_mul, mul_smul]
      rw [smul_add, e1, e2]
      exact add_mem (q7_natCast_smul_mem_box Λ hM N) (q7_natCast_smul_mem_box Λ hN M)

theorem q7_mem_of_tmul_one_mem_box (Λ : Submodule ℤ D) (hfg : Λ.FG)
    (hspan : Submodule.span ℚ (Λ : Set D) = ⊤) {y : D}
    (hy : y ⊗ₜ[ℚ] (1 : 𝔸f) ∈ Submodule.finiteAdeleBox Λ) : y ∈ Λ := by
  have h := Submodule.ofFiniteIdele_one Λ hfg hspan
  have h1 : AddMonoidHom.mulLeft (1 : D ⊗[ℚ] 𝔸f) = AddMonoidHom.id _ := by
    ext t
    rw [AddMonoidHom.coe_mulLeft, one_mul, AddMonoidHom.id_apply]
  have hy' : y ∈ Submodule.ofFiniteIdele Λ 1 := by
    rw [Submodule.mem_ofFiniteIdele_iff, Units.val_one, h1, AddSubgroup.map_id]
    exact hy
  rwa [h] at hy'

omit [Algebra ℚ D] in

theorem q7_fg_of_le {M N : Submodule ℤ D} (hN : N.FG) (hle : M ≤ N) : M.FG := by
  haveI : IsNoetherian ℤ ↥N := isNoetherian_of_fg_of_noetherian _ hN
  have hrw : M = Submodule.map N.subtype (Submodule.comap N.subtype M) := by
    rw [Submodule.map_comap_subtype]; exact (inf_of_le_right hle).symm
  rw [hrw]; exact (IsNoetherian.noetherian _).map _

end Box

section Conj

variable {D : Type*} [Ring D] [Algebra ℚ D]

theorem q7_mem_conj_iff (Λ : Submodule ℤ D) (β : (D ⊗[ℚ] 𝔸f)ˣ) (x : D) :
    x ∈ Submodule.conjByFiniteIdele Λ β ↔
      ∃ u ∈ Submodule.finiteAdeleBox Λ,
        (β : D ⊗[ℚ] 𝔸f) * u * ((β⁻¹ : (D ⊗[ℚ] 𝔸f)ˣ) : D ⊗[ℚ] 𝔸f) = x ⊗ₜ[ℚ] (1 : 𝔸f) := by
  rw [Submodule.mem_conjByFiniteIdele_iff, AddSubgroup.mem_map]
  constructor
  · rintro ⟨u, hu, h⟩
    exact ⟨u, hu, h⟩
  · rintro ⟨u, hu, h⟩
    exact ⟨u, hu, h⟩

theorem q7_conj_one_mem (Λ : Submodule ℤ D) (hone : (1 : D) ∈ Λ) (β : (D ⊗[ℚ] 𝔸f)ˣ) :
    (1 : D) ∈ Submodule.conjByFiniteIdele Λ β := by
  rw [q7_mem_conj_iff]
  refine ⟨1, q7_one_mem_box Λ hone, ?_⟩
  rw [mul_one, Units.mul_inv, Algebra.TensorProduct.one_def]

theorem q7_conj_mul_mem (Λ : Submodule ℤ D) (hmul : ∀ x ∈ Λ, ∀ y ∈ Λ, x * y ∈ Λ)
    (β : (D ⊗[ℚ] 𝔸f)ˣ) ⦃x y : D⦄ (hx : x ∈ Submodule.conjByFiniteIdele Λ β)
    (hy : y ∈ Submodule.conjByFiniteIdele Λ β) : x * y ∈ Submodule.conjByFiniteIdele Λ β := by
  rw [q7_mem_conj_iff] at hx hy ⊢
  obtain ⟨u, hu, hux⟩ := hx
  obtain ⟨w, hw, hwy⟩ := hy
  refine ⟨u * w, q7_box_mul_mem Λ hmul hu hw, ?_⟩
  have e : (β : D ⊗[ℚ] 𝔸f) * u * ((β⁻¹ : (D ⊗[ℚ] 𝔸f)ˣ) : D ⊗[ℚ] 𝔸f)
      * ((β : D ⊗[ℚ] 𝔸f) * w * ((β⁻¹ : (D ⊗[ℚ] 𝔸f)ˣ) : D ⊗[ℚ] 𝔸f))
      = (β : D ⊗[ℚ] 𝔸f) * (u * w) * ((β⁻¹ : (D ⊗[ℚ] 𝔸f)ˣ) : D ⊗[ℚ] 𝔸f) := by
    simp only [mul_assoc, Units.inv_mul_cancel_left]
  rw [← e, hux, hwy, Algebra.TensorProduct.tmul_mul_tmul, mul_one]

theorem q7_conj_spanTop (Λ : Submodule ℤ D) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (β : (D ⊗[ℚ] 𝔸f)ˣ) : Submodule.span ℚ (Submodule.conjByFiniteIdele Λ β : Set D) = ⊤ := by
  rw [eq_top_iff]
  intro x _
  obtain ⟨N, hN0, hN⟩ := q7_box_full Λ hspan
    (((β⁻¹ : (D ⊗[ℚ] 𝔸f)ˣ) : D ⊗[ℚ] 𝔸f) * (x ⊗ₜ[ℚ] (1 : 𝔸f)) * (β : D ⊗[ℚ] 𝔸f))
  have hmem : (N : ℚ) • x ∈ Submodule.conjByFiniteIdele Λ β := by
    rw [q7_mem_conj_iff]
    refine ⟨_, hN, ?_⟩
    rw [mul_smul_comm, smul_mul_assoc, ← TensorProduct.smul_tmul']
    congr 1
    simp only [mul_assoc, Units.mul_inv_cancel_left, Units.mul_inv, mul_one]
  have hN0' : (N : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hN0
  have hx : x = (N : ℚ)⁻¹ • ((N : ℚ) • x) := by rw [inv_smul_smul₀ hN0']
  rw [hx]
  exact Submodule.smul_mem _ _ (Submodule.subset_span hmem)

theorem q7_conj_fg (Λ : Submodule ℤ D) (hmul : ∀ x ∈ Λ, ∀ y ∈ Λ, x * y ∈ Λ) (hfg : Λ.FG)
    (hspan : Submodule.span ℚ (Λ : Set D) = ⊤) (β : (D ⊗[ℚ] 𝔸f)ˣ) :
    (Submodule.conjByFiniteIdele Λ β).FG := by
  obtain ⟨N₁, h10, h1⟩ := q7_box_full Λ hspan (β : D ⊗[ℚ] 𝔸f)
  obtain ⟨N₂, h20, h2⟩ := q7_box_full Λ hspan ((β⁻¹ : (D ⊗[ℚ] 𝔸f)ˣ) : D ⊗[ℚ] 𝔸f)

  have hclear : ∀ x ∈ Submodule.conjByFiniteIdele Λ β, ((N₁ * N₂ : ℕ) : ℚ) • x ∈ Λ := by
    intro x hx
    rw [q7_mem_conj_iff] at hx
    obtain ⟨u, hu, hux⟩ := hx
    have hbox : ((N₁ : ℚ) • (β : D ⊗[ℚ] 𝔸f)) * u * ((N₂ : ℚ) • ((β⁻¹ : (D ⊗[ℚ] 𝔸f)ˣ) : D ⊗[ℚ] 𝔸f))
        ∈ Submodule.finiteAdeleBox Λ :=
      q7_box_mul_mem Λ hmul (q7_box_mul_mem Λ hmul h1 hu) h2
    have e : ((N₁ : ℚ) • (β : D ⊗[ℚ] 𝔸f)) * u * ((N₂ : ℚ) • ((β⁻¹ : (D ⊗[ℚ] 𝔸f)ˣ) : D ⊗[ℚ] 𝔸f))
        = (((N₁ * N₂ : ℕ) : ℚ) • x) ⊗ₜ[ℚ] (1 : 𝔸f) := by
      rw [Nat.cast_mul, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, hux, smul_smul,
        TensorProduct.smul_tmul']
    rw [e] at hbox
    exact q7_mem_of_tmul_one_mem_box Λ hfg hspan hbox

  have hc : ((N₁ * N₂ : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (mul_ne_zero h10 h20)
  let f : D →ₗ[ℤ] D := (LinearMap.lsmul ℚ D ((N₁ * N₂ : ℕ) : ℚ)).restrictScalars ℤ
  have hf : ∀ y : D, f y = ((N₁ * N₂ : ℕ) : ℚ) • y := fun y => rfl
  have hinj : Function.Injective f := by
    intro y y' h
    rw [hf, hf] at h
    calc y = (((N₁ * N₂ : ℕ) : ℚ))⁻¹ • (((N₁ * N₂ : ℕ) : ℚ) • y) := (inv_smul_smul₀ hc y).symm
      _ = (((N₁ * N₂ : ℕ) : ℚ))⁻¹ • (((N₁ * N₂ : ℕ) : ℚ) • y') := by rw [h]
      _ = y' := inv_smul_smul₀ hc y'
  have hle : (Submodule.conjByFiniteIdele Λ β).map f ≤ Λ := by
    rintro _ ⟨x, hx, rfl⟩
    rw [hf]
    exact hclear x hx
  exact Submodule.fg_of_fg_map_injective f hinj (q7_fg_of_le hfg hle)

end Conj

end Q7

namespace QuaternionAlgebra p2m_export "QuaternionAlgebra" "re lift imK coe_smul imJ imI Basis IsOrder IsUnitOf finiteAdeleQuadSubring embeddingSetOrd" namespace IsOrder p2m_export "QuaternionAlgebra.IsOrder" "mul_mem spanTop one_mem fg" end QuaternionAlgebra.IsOrder
namespace QuaternionAlgebra.IsOrder
p2m_open_scoped "QuaternionAlgebra QuaternionAlgebra.IsOrder" in
private theorem _root_.QuaternionAlgebra.IsOrder.conjByFiniteIdele
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : QuaternionAlgebra.IsOrder Λ) (β : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    QuaternionAlgebra.IsOrder (Submodule.conjByFiniteIdele Λ β) :=
  { one_mem := q7_conj_one_mem Λ hΛ.one_mem β
    mul_mem := q7_conj_mul_mem Λ (fun _ hx _ hy => hΛ.mul_mem hx hy) β
    spanTop := q7_conj_spanTop Λ hΛ.spanTop β
    fg := q7_conj_fg Λ (fun _ hx _ hy => hΛ.mul_mem hx hy) hΛ.fg hΛ.spanTop β }

end QuaternionAlgebra.IsOrder
p2m_export "" "QuaternionAlgebra.IsOrder.conjByFiniteIdele"

section UnitSpec

p2m_open "QuaternionAlgebra P2MW.S_QuaternionAlgebra_IsOrder_isUnitOf_conjByFiniteIdele_iff.QuaternionAlgebra"

variable {a b : ℚ}

theorem q15_tmul_one_injective {K : Type*} [Ring K] [Algebra ℚ K] [Module.Free ℚ K] {z : K}
    (hz : z ⊗ₜ[ℚ] (1 : 𝔸f) = 0) : z = 0 := by
  classical
  let b := Module.Free.chooseBasis ℚ K
  refine b.ext_elem fun i => ?_
  have h := s1_coord_tmul b i z (1 : 𝔸f)
  rw [hz, map_zero, Algebra.smul_def, mul_one] at h
  rw [map_zero, Finsupp.zero_apply]
  exact q15_algebraMap_adele_injective (by rw [map_zero]; exact h.symm)

theorem q15_val_mem_box_of_mem_stab (Λ : Submodule ℤ ℍ[ℚ, a, b]) (h1 : (1 : ℍ[ℚ, a, b]) ∈ Λ)
    {μ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ} (hμ : μ ∈ Submodule.finiteIdeleStabilizer Λ) :
    (μ : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) ∈ Submodule.finiteAdeleBox Λ := by
  have h : μ • ((Submodule.finiteAdeleBox Λ : AddSubgroup (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)) : Set (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f))
      = (Submodule.finiteAdeleBox Λ : Set (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)) := (Submodule.mem_finiteIdeleStabilizer_iff Λ μ).mp hμ
  have h1b : (1 : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) ∈ (Submodule.finiteAdeleBox Λ : Set (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)) := by
    rw [Algebra.TensorProduct.one_def]; exact s1_tmul_mem_finiteAdeleBox h1 (one_mem _)
  have : (μ : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * 1 ∈ μ • ((Submodule.finiteAdeleBox Λ : AddSubgroup (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)) : Set (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)) :=
    Set.smul_mem_smul_set h1b
  rw [h, mul_one] at this
  exact this

theorem q15_mem_stab_of_mem_box (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsOrder Λ)
    (μ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) (hμ : (μ : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) ∈ Submodule.finiteAdeleBox Λ)
    (hμ' : ((μ⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) ∈ Submodule.finiteAdeleBox Λ) :
    μ ∈ Submodule.finiteIdeleStabilizer Λ := by
  rw [Submodule.mem_finiteIdeleStabilizer_iff]
  ext t
  constructor
  · rintro ⟨s, hs, rfl⟩
    exact q7_box_mul_mem Λ (fun _ hx _ hy => hΛ.mul_mem hx hy) hμ hs
  · intro ht
    refine ⟨((μ⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * t, q7_box_mul_mem Λ (fun _ hx _ hy => hΛ.mul_mem hx hy) hμ' ht, ?_⟩
    show (μ : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * (((μ⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * t) = t
    rw [← mul_assoc, Units.mul_inv, one_mul]

theorem q15_exists_inv_of_tmul_one_eq_unit (u : ℍ[ℚ, a, b]) (U : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) (hu : u ⊗ₜ[ℚ] (1 : 𝔸f) = U) :
    ∃ v : ℍ[ℚ, a, b], u * v = 1 ∧ v * u = 1 ∧ v ⊗ₜ[ℚ] (1 : 𝔸f) = ((U⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) := by

  have hinj : Function.Injective (LinearMap.mulLeft ℚ u) := by
    intro z z' h
    have h' : u * z = u * z' := h
    have : (z - z') ⊗ₜ[ℚ] (1 : 𝔸f) = 0 := by
      have e : (U : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * ((z - z') ⊗ₜ[ℚ] (1 : 𝔸f)) = 0 := by
        rw [← hu, Algebra.TensorProduct.tmul_mul_tmul, mul_one, mul_sub, h', sub_self, TensorProduct.zero_tmul]
      have := congrArg (fun w => ((U⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * w) e
      simpa only [← mul_assoc, Units.inv_mul, one_mul, mul_zero] using this
    exact sub_eq_zero.mp (q15_tmul_one_injective this)
  have hsurj : Function.Surjective (LinearMap.mulLeft ℚ u) := LinearMap.injective_iff_surjective.mp hinj
  obtain ⟨v, hv⟩ := hsurj 1
  have huv : u * v = 1 := hv
  have hvu : v * u = 1 := by
    apply hinj
    show u * (v * u) = u * 1
    rw [← mul_assoc, huv, one_mul, mul_one]
  refine ⟨v, huv, hvu, ?_⟩
  have : (U : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * (v ⊗ₜ[ℚ] (1 : 𝔸f)) = 1 := by
    rw [← hu, Algebra.TensorProduct.tmul_mul_tmul, mul_one, huv, Algebra.TensorProduct.one_def]
  calc v ⊗ₜ[ℚ] (1 : 𝔸f) = ((U⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * ((U : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * (v ⊗ₜ[ℚ] (1 : 𝔸f))) := by
        rw [← mul_assoc, Units.inv_mul, one_mul]
    _ = ((U⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) := by rw [this, mul_one]

theorem q15_isUnitOf_conj_iff (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsOrder Λ) (β : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) (u : ℍ[ℚ, a, b]) :
    IsUnitOf (Submodule.conjByFiniteIdele Λ β) u ↔
      ∃ μ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ, μ ∈ Submodule.finiteIdeleStabilizer Λ ∧
        u ⊗ₜ[ℚ] (1 : 𝔸f) = (β : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * μ * ((β⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) := by
  haveI : Submodule.IsLattice ℚ Λ := ⟨hΛ.fg, hΛ.spanTop⟩
  have hbox := q15_finiteAdeleBox_conj s3_hDen s3_hSA Λ β
  constructor
  · rintro ⟨hu, v, hv, huv, hvu⟩

    have hσ : ((β⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * (u ⊗ₜ[ℚ] (1 : 𝔸f)) * (β : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)
        ∈ Submodule.finiteAdeleBox Λ := (q15_mem_conj_iff_conj_mem Λ β u).mp hu
    have hσ' : ((β⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * (v ⊗ₜ[ℚ] (1 : 𝔸f)) * (β : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)
        ∈ Submodule.finiteAdeleBox Λ := (q15_mem_conj_iff_conj_mem Λ β v).mp hv
    have key : ∀ p q : ℍ[ℚ, a, b], p * q = 1 →
        (((β⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * (p ⊗ₜ[ℚ] (1 : 𝔸f)) * (β : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)) *
          (((β⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * (q ⊗ₜ[ℚ] (1 : 𝔸f)) * (β : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)) = 1 := by
      intro p q hpq
      calc _ = ((β⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * ((p ⊗ₜ[ℚ] (1 : 𝔸f)) * (((β : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)) *
              ((β⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)) * (q ⊗ₜ[ℚ] (1 : 𝔸f))) * (β : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) := by
            simp only [mul_assoc]
        _ = 1 := by
            rw [Units.mul_inv, mul_one, Algebra.TensorProduct.tmul_mul_tmul, hpq, mul_one,
              ← Algebra.TensorProduct.one_def, mul_one, Units.inv_mul]
    let μ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ := ⟨_, _, key u v huv, key v u hvu⟩
    refine ⟨μ, q15_mem_stab_of_mem_box Λ hΛ μ hσ hσ', ?_⟩
    show u ⊗ₜ[ℚ] (1 : 𝔸f) = (β : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) *
      (((β⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f) * (u ⊗ₜ[ℚ] (1 : 𝔸f)) * (β : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)) * ((β⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)
    rw [← mul_assoc, ← mul_assoc, Units.mul_inv, one_mul, mul_assoc, Units.mul_inv, mul_one]
  · rintro ⟨μ, hμ, hu⟩
    have hμb := q15_val_mem_box_of_mem_stab Λ hΛ.one_mem hμ
    have hμb' := q15_val_mem_box_of_mem_stab Λ hΛ.one_mem (inv_mem hμ)
    have huO : u ∈ Submodule.conjByFiniteIdele Λ β :=
      (q15_mem_conj_iff_exists Λ β u).mpr ⟨μ, hμb, hu.symm⟩

    obtain ⟨v, huv, hvu, hv1⟩ := q15_exists_inv_of_tmul_one_eq_unit u (β * μ * β⁻¹) (by rw [hu]; rfl)
    have hvO : v ∈ Submodule.conjByFiniteIdele Λ β := by
      refine (q15_mem_conj_iff_exists Λ β v).mpr ⟨((μ⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] 𝔸f), hμb', ?_⟩
      rw [hv1, mul_inv_rev, mul_inv_rev, inv_inv, Units.val_mul, Units.val_mul, mul_assoc]
    exact ⟨huO, v, hvO, huv, hvu⟩

end UnitSpec

open scoped Quaternion in
theorem solution
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : QuaternionAlgebra.IsOrder Λ) (β : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) (u : ℍ[ℚ, a, b]) :
    QuaternionAlgebra.IsUnitOf (Submodule.conjByFiniteIdele Λ β) u ↔
      ∃ μ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ, μ ∈ Submodule.finiteIdeleStabilizer Λ ∧
        u ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ) = (β : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) * μ * ((β⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) :=
  q15_isUnitOf_conj_iff Λ hΛ β u

end
