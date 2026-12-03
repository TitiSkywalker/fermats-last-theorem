import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.BigOperators
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_Submodule_FiniteAdeleBox
import P2M.Util
namespace P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele

p2m_open "IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain IsDedekindDomain.HeightOneSpectrum P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

namespace IsDedekindDomain
p2m_export "IsDedekindDomain" "HeightOneSpectrum.mem_adicCompletionIntegers HeightOneSpectrum.valuedAdicCompletion_eq_valuation' HeightOneSpectrum.valuation_le_one HeightOneSpectrum.ext HeightOneSpectrum.mem_integers_of_valuation_le_one FiniteAdeleRing exists_forall_sub_mem_ideal HeightOneSpectrum"
namespace HeightOneSpectrum
p2m_export "IsDedekindDomain.HeightOneSpectrum" "valuation_of_algebraMap intValuation_le_pow_iff_mem valuedAdicCompletion_eq_valuation adicCompletion_valueGroup_eq algebraMap_adicCompletion intValuation_lt_one_iff_mem asIdeal mem_adicCompletionIntegers comap isPrime valuedAdicCompletion_eq_valuation' valuation_le_one intValuation_ne_zero adicCompletion valuation coe_mem_adicCompletionIntegers ne_bot under intValuation_le_one adicCompletionIntegers valuedAdicCompletion_surjective mem_integers_of_valuation_le_one irreducible adicCompletion.mul_nonZeroDivisor_mem_adicCompletionIntegers intValuation_if_neg prime intValuation"
p2m_open "IsDedekindDomain.HeightOneSpectrum IsDedekindDomain"

section Multiplicative

open scoped WithZero
end Multiplicative

variable {A : Type*} (K : Type*) [CommRing A] [Field K] [Algebra A K] [IsFractionRing A K]
    [IsDedekindDomain A] (v : HeightOneSpectrum A)

open scoped WithZero

local notation "vK" => (Valued.v : Valuation (v.adicCompletion K) ℤᵐ⁰)

scoped instance s2_isRankOneDiscrete_valuedAdicCompletion : Valuation.IsRankOneDiscrete vK where
  exists_generator_lt_one' := by
    have h : (v.valuation K).IsRankOneDiscrete := Valuation.IsRankOneDiscrete.mk' (valuation K v)
    exact ⟨h.generator, by rw [h.generator_zpowers_eq_valueGroup, adicCompletion_valueGroup_eq],
      h.generator_lt_one⟩

open scoped algebraMap

end IsDedekindDomain.HeightOneSpectrum
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain"

p2m_open "IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain IsDedekindDomain.HeightOneSpectrum P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

open scoped algebraMap in

theorem s2_exists_nonZeroDivisor_coe_mul_mem_adicCompletionIntegers
    {A : Type*} (K : Type*) [CommRing A] [IsDedekindDomain A] [Field K] [Algebra A K]
    [IsFractionRing A K] (a : FiniteAdeleRing A K) :
    ∃ d ∈ nonZeroDivisors A, ∀ v : HeightOneSpectrum A,
      (d : v.adicCompletion K) * a v ∈ v.adicCompletionIntegers K := by
  classical

  have hbad : {v : HeightOneSpectrum A | a v ∉ v.adicCompletionIntegers K}.Finite :=
    Filter.eventually_cofinite.mp a.2

  choose b hb hba using fun v : HeightOneSpectrum A ↦
    adicCompletion.mul_nonZeroDivisor_mem_adicCompletionIntegers v (a v)

  refine ⟨∏ v ∈ hbad.toFinset, b v, prod_mem fun v _ ↦ hb v, fun v ↦ ?_⟩
  by_cases hv : a v ∈ v.adicCompletionIntegers K
  ·
    exact mul_mem (coe_mem_adicCompletionIntegers v _) hv
  ·
    have hvmem : v ∈ hbad.toFinset := hbad.mem_toFinset.mpr hv
    rw [← Finset.prod_erase_mul _ _ hvmem, algebraMap.coe_mul, mul_assoc]
    exact mul_mem (coe_mem_adicCompletionIntegers v _) (by rw [mul_comm]; exact hba v)

theorem s2_algebraMap_adicCompletion_eq {A : Type*} (K : Type*) [CommRing A] [IsDedekindDomain A]
    [Field K] [Algebra A K] [IsFractionRing A K] (v : HeightOneSpectrum A) (d : A) :
    algebraMap A (v.adicCompletion K) d = algebraMap K (v.adicCompletion K) (algebraMap A K d) :=
  IsScalarTower.algebraMap_apply A K (v.adicCompletion K) d

namespace IsDedekindDomain p2m_export "IsDedekindDomain" "HeightOneSpectrum.mem_adicCompletionIntegers HeightOneSpectrum.valuedAdicCompletion_eq_valuation' HeightOneSpectrum.valuation_le_one HeightOneSpectrum.ext HeightOneSpectrum.mem_integers_of_valuation_le_one FiniteAdeleRing exists_forall_sub_mem_ideal HeightOneSpectrum" namespace FiniteAdeleRing p2m_export "IsDedekindDomain.FiniteAdeleRing" "algebraMap_apply ext" end IsDedekindDomain.FiniteAdeleRing
p2m_open_scoped "IsDedekindDomain IsDedekindDomain.FiniteAdeleRing" in
theorem IsDedekindDomain.FiniteAdeleRing.exists_mem_nonZeroDivisors_forall_mul_apply_mem_adicCompletionIntegers
    {A : Type*} (K : Type*) [CommRing A] [IsDedekindDomain A] [Field K] [Algebra A K] [IsFractionRing A K]
    (a : IsDedekindDomain.FiniteAdeleRing A K) :
    ∃ d ∈ nonZeroDivisors A, ∀ v : IsDedekindDomain.HeightOneSpectrum A,
      algebraMap K (v.adicCompletion K) (algebraMap A K d) * a v ∈ v.adicCompletionIntegers K := by
  obtain ⟨d, hd, h⟩ := s2_exists_nonZeroDivisor_coe_mul_mem_adicCompletionIntegers K a
  exact ⟨d, hd, fun v => by rw [← s2_algebraMap_adicCompletion_eq K v d]; exact h v⟩

open scoped TensorProduct Pointwise nonZeroDivisors
p2m_open "IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain NumberField"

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
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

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
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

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
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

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

end Coord
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

section FG
variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem s3_fg_of_le {M N : Submodule ℤ K} [Submodule.IsLattice ℚ N] (hle : M ≤ N) : M.FG := by
  haveI : IsNoetherian ℤ ↥N := isNoetherian_of_fg_of_noetherian _ (Submodule.IsLattice.fg (A := ℚ))
  have hrw : M = Submodule.map N.subtype (Submodule.comap N.subtype M) := by
    rw [Submodule.map_comap_subtype]; exact (inf_of_le_right hle).symm
  rw [hrw]; exact (IsNoetherian.noetherian _).map _
end FG
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

theorem s3_algebraMap_apply (q : ℚ) (v : HOS) :
    (algebraMap ℚ 𝔸f q) v = algebraMap ℚ (v.adicCompletion ℚ) q := rfl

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
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

section Dictionary

variable {K : Type*} [Ring K] [Algebra ℚ K]

theorem s3_mem_ofFiniteIdele_iff_inv_mul_mem (Λ : Submodule ℤ K) (g : (K ⊗[ℚ] 𝔸f)ˣ) (z : K) :
    z ∈ Submodule.ofFiniteIdele Λ g ↔ ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f) * (z ⊗ₜ[ℚ] (1 : 𝔸f))
      ∈ Submodule.finiteAdeleBox Λ := by
  rw [Submodule.mem_ofFiniteIdele_iff, AddSubgroup.mem_map]
  constructor
  · rintro ⟨y, hy, hyz⟩
    rw [AddMonoidHom.coe_mulLeft] at hyz
    rw [← hyz, ← mul_assoc, Units.inv_mul, one_mul]
    exact hy
  · intro h
    exact ⟨_, h, by rw [AddMonoidHom.coe_mulLeft, ← mul_assoc, Units.mul_inv, one_mul]⟩

theorem s3_isLattice_ofFiniteIdele
    (hDen : ∀ a : 𝔸f, ∃ m : ℕ, m ≠ 0 ∧ algebraMap ℚ 𝔸f (m : ℚ) * a ∈ s1_Zhat)
    (Λ : Submodule ℤ K) [Submodule.IsLattice ℚ Λ] (g : (K ⊗[ℚ] 𝔸f)ˣ) :
    Submodule.IsLattice ℚ (Submodule.ofFiniteIdele Λ g) := by
  classical
  obtain ⟨M, hM0, hM⟩ := s3_exists_natCast_smul_mul_mem_box hDen Λ (g : K ⊗[ℚ] 𝔸f)
  obtain ⟨M', hM0', hM'⟩ := s3_exists_natCast_smul_mul_mem_box hDen Λ ((g⁻¹ : (K ⊗[ℚ] 𝔸f)ˣ) : K ⊗[ℚ] 𝔸f)
  obtain ⟨n, b, hb⟩ := s1_exists_basis_of_isLattice Λ
  have hM0q : (M : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hM0
  have hM0q' : (M' : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hM0'

  have hsub : ∀ z ∈ Submodule.ofFiniteIdele Λ g, (M : ℚ) • z ∈ Λ := by
    intro z hz
    rw [s3_mem_ofFiniteIdele_iff_inv_mul_mem] at hz
    have h := hM _ hz
    rw [← mul_assoc, Units.mul_inv, one_mul, TensorProduct.smul_tmul'] at h
    rw [← hb] at h ⊢
    exact (s1_tmul_one_mem_finiteAdeleBox_iff b _).mp h

  have hsup : ∀ w ∈ Λ, (M' : ℚ) • w ∈ Submodule.ofFiniteIdele Λ g := by
    intro w hw
    rw [s3_mem_ofFiniteIdele_iff_inv_mul_mem, ← TensorProduct.smul_tmul', mul_smul_comm]
    exact hM' _ (s1_tmul_mem_finiteAdeleBox hw (one_mem _))
  refine ⟨?_, ?_⟩
  ·
    have hinj : Function.Injective ((((M : ℚ) • (LinearMap.id : K →ₗ[ℚ] K))).restrictScalars ℤ) := by
      intro x y hxy
      have hxy' : (M : ℚ) • x = (M : ℚ) • y := hxy
      exact smul_right_injective K hM0q hxy'
    refine Submodule.fg_of_fg_map_injective _ hinj (s3_fg_of_le (N := Λ) ?_)
    rintro _ ⟨z, hz, rfl⟩
    exact hsub z hz
  ·
    apply le_antisymm le_top
    have htop : Submodule.span ℚ ((Λ : Submodule ℤ K) : Set K) = ⊤ := Submodule.IsLattice.span_eq_top
    rw [← htop, Submodule.span_le]
    intro w hw
    have h := Submodule.subset_span (R := ℚ) (s := ((Submodule.ofFiniteIdele Λ g : Submodule ℤ K) : Set K))
      (hsup w hw)
    have : w = ((M' : ℚ))⁻¹ • ((M' : ℚ) • w) := by
      rw [smul_smul, inv_mul_cancel₀ hM0q', one_smul]
    rw [this]
    exact Submodule.smul_mem _ _ h

end Dictionary
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

section AdelicSpan

variable {K : Type*} [Ring K] [Algebra ℚ K]

end AdelicSpan
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

section ConjBox

variable {K : Type*} [Ring K] [Algebra ℚ K]

end ConjBox
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"

theorem solution {D : Type*} [Ring D] [Algebra ℚ D]
    (Λ : Submodule ℤ D) (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (g : (D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    (Submodule.ofFiniteIdele Λ g).FG ∧
      Submodule.span ℚ ((Submodule.ofFiniteIdele Λ g : Submodule ℤ D) : Set D) = ⊤ := by
  haveI : Submodule.IsLattice ℚ Λ := ⟨hfg, hspan⟩
  have h := s3_isLattice_ofFiniteIdele s3_hDen Λ g
  exact ⟨h.fg, h.span_eq_top⟩

end
p2m_reactivate "P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain P2MW.S_Submodule_fg_and_span_eq_top_ofFiniteIdele.IsDedekindDomain.HeightOneSpectrum"
