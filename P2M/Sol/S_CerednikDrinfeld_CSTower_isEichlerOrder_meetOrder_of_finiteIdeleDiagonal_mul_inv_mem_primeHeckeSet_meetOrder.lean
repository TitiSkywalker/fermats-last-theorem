import Definitions.Def_CerednikDrinfeld_ClassSetGraph
import Definitions.Def_QuaternionAlgebra_EichlerOrder
import Definitions.Def_AlgebraicCurve_TotallyDegenerateCovering_Hom
import Mathlib
import Definitions.Def_QuaternionAlgebra_ClassSetHecke
import Definitions.Def_QuaternionAlgebra_Order
import Definitions.Def_Submodule_LocalBox
import Definitions.Def_Submodule_FiniteAdeleBox
import Theorems.Thm_QuaternionAlgebra_IsOrder_exists_basis_span_eq
import Theorems.Thm_Submodule_mem_localBox_conjByFiniteIdele_iff
import Theorems.Thm_Submodule_localBox_inf
import Theorems.Thm_QuaternionAlgebra_IsMaximalOrder_conjByFiniteIdele
import Theorems.Thm_Submodule_relIndex_toAddSubgroup_eq_finprod_relIndex_localBox
import Theorems.Thm_Submodule_exists_units_finiteAdeleEvalAt_eq
import Theorems.Thm_QuaternionAlgebra_IsOrder_mem_finiteIdeleStabilizer_iff_forall_map_finiteAdeleEvalAt_mem_localBoxUnits
import Theorems.Thm_Submodule_eq_of_forall_finiteAdeleEvalAt_eq
import Theorems.Thm_Submodule_mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox
import Theorems.Thm_QuaternionAlgebra_IsOrder_conjByFiniteIdele
import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_exists_units_localBox_atkinLehner_of_prime_of_not_dvd
import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_localBox_eq_localBox_of_isMaximalOrder_of_le_of_not_dvd
import Theorems.Thm_QuaternionAlgebra_exists_ringEquiv_localBox_iff_evalAt_eq_diagonal_mul_of_mem_primeHeckeSet
import Theorems.Thm_QuaternionAlgebra_finite_classSet_congruenceLevel
import Theorems.Thm_Matrix_relIndex_inf_conj_diagonal_pow_eq
import Theorems.Thm_Submodule_finiteAdeleBox_conjByFiniteIdele
import Theorems.Thm_Submodule_conjByFiniteIdele_mul_eq_of_mem_finiteIdeleStabilizer
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder
attribute [-instance] IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-simp] QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul LocalGL2.swapUnit_val

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace Nat
p2m_export "Nat" "prime_iff cast_ne_zero Prime.coprime_iff_not_dvd coe_castRingHom cast_smul_eq_nsmul Coprime divisors Prime prime_iff_prime_int any isCoprime_iff_coprime eq_zero_or_pos cast_zero castRingHom all zero coprime_primes"
p2m_open "Nat"

noncomputable def placesOf (ℓ : ℕ) : Finset (HeightOneSpectrum (𝓞 ℚ)) :=
  if h : (Ideal.span {(ℓ : 𝓞 ℚ)} : Ideal (𝓞 ℚ)) = ⊥ then ∅ else (Ideal.finite_factors h).toFinset

theorem span_natCast_ne_bot {ℓ : ℕ} (hℓ : ℓ ≠ 0) : (Ideal.span {(ℓ : 𝓞 ℚ)} : Ideal (𝓞 ℚ)) ≠ ⊥ := by
  rw [Ne, Ideal.span_singleton_eq_bot]
  exact_mod_cast hℓ

theorem mem_placesOf_iff {ℓ : ℕ} (hℓ : ℓ ≠ 0) (v : HeightOneSpectrum (𝓞 ℚ)) :
    v ∈ placesOf ℓ ↔ (ℓ : 𝓞 ℚ) ∈ v.asIdeal := by
  rw [placesOf, dif_neg (span_natCast_ne_bot hℓ), Set.Finite.mem_toFinset, Set.mem_setOf_eq,
    Ideal.dvd_span_singleton]

theorem disjoint_placesOf_of_coprime {ℓ ℓ' : ℕ} (hℓ : ℓ ≠ 0) (hℓ' : ℓ' ≠ 0) (h : ℓ.Coprime ℓ') :
    Disjoint (placesOf ℓ) (placesOf ℓ') := by
  rw [Finset.disjoint_left]
  intro v hv hv'
  rw [mem_placesOf_iff hℓ] at hv
  rw [mem_placesOf_iff hℓ'] at hv'
  have hcop : IsCoprime (ℓ : 𝓞 ℚ) (ℓ' : 𝓞 ℚ) := by
    have := (Nat.isCoprime_iff_coprime.mpr h : IsCoprime (ℓ : ℤ) (ℓ' : ℤ))
    simpa using this.map (Int.castRingHom (𝓞 ℚ))
  obtain ⟨x, y, hxy⟩ := hcop
  apply v.isPrime.ne_top
  rw [Ideal.eq_top_iff_one, ← hxy]
  exact Ideal.add_mem _ (Ideal.mul_mem_left _ _ hv) (Ideal.mul_mem_left _ _ hv')

theorem not_mem_placesOf_of_mem_placesOf_of_coprime {ℓ ℓ' : ℕ} (hℓ : ℓ ≠ 0) (hℓ' : ℓ' ≠ 0) (h : ℓ.Coprime ℓ')
    {v : HeightOneSpectrum (𝓞 ℚ)} (hv : v ∈ placesOf ℓ) : v ∉ placesOf ℓ' :=
  Finset.disjoint_left.mp (disjoint_placesOf_of_coprime hℓ hℓ' h) hv

theorem isMaximal_span_natCast_of_prime {p : ℕ} (hp : p.Prime) :
    (Ideal.span {(p : 𝓞 ℚ)} : Ideal (𝓞 ℚ)).IsMaximal := by
  have e : 𝓞 ℚ ≃+* ℤ := Rat.ringOfIntegersEquiv
  have hpZ : _root_.Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp
  have hpO : _root_.Prime (p : 𝓞 ℚ) := by
    have : (p : 𝓞 ℚ) = e.symm (p : ℤ) := by rw [map_natCast]
    rw [this]
    exact (MulEquiv.prime_iff (e.symm : ℤ ≃* 𝓞 ℚ)).mpr hpZ
  have hprime : (Ideal.span {(p : 𝓞 ℚ)} : Ideal (𝓞 ℚ)).IsPrime := (Ideal.span_singleton_prime hpO.ne_zero).mpr hpO
  exact hprime.isMaximal (span_natCast_ne_bot hp.ne_zero)

end Nat

set_option autoImplicit false

open scoped TensorProduct Quaternion Pointwise
open IsDedekindDomain NumberField

namespace HeckeLocal

variable {a b : ℚ}

local notation "𝔸f" => FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "ℍ𝔸" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ

def localBoxGen (Λ : Submodule ℤ ℍ[ℚ, a, b]) (v : HeightOneSpectrum (𝓞 ℚ)) : Set (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) :=
  {x | ∃ z ∈ Λ, ∃ c : v.adicCompletion ℚ, c ∈ v.adicCompletionIntegers ℚ ∧ x = z ⊗ₜ[ℚ] c}

theorem mem_localBox_iff_span {Λ : Submodule ℤ ℍ[ℚ, a, b]} {v : HeightOneSpectrum (𝓞 ℚ)} {x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ} :
    x ∈ Submodule.localBox Λ v ↔ x ∈ Submodule.span ℤ (localBoxGen Λ v) := by
  have : Submodule.localBox Λ v = (Submodule.span ℤ (localBoxGen Λ v)).toAddSubgroup := by
    rw [Submodule.span_int_eq_addSubgroupClosure]; rfl
  rw [this]; rfl

theorem localBox_mono {Λ Λ' : Submodule ℤ ℍ[ℚ, a, b]} (h : Λ ≤ Λ') (v : HeightOneSpectrum (𝓞 ℚ)) :
    Submodule.localBox Λ v ≤ Submodule.localBox Λ' v := by
  unfold Submodule.localBox
  refine AddSubgroup.closure_mono ?_
  rintro x ⟨z, hz, c, hc, rfl⟩
  exact ⟨z, h hz, c, hc, rfl⟩

theorem localBox_mul_mem {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) (v : HeightOneSpectrum (𝓞 ℚ))
    {x y : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ} (hx : x ∈ Submodule.localBox Λ v) (hy : y ∈ Submodule.localBox Λ v) :
    x * y ∈ Submodule.localBox Λ v := by
  rw [mem_localBox_iff_span] at hx hy ⊢
  induction hy using Submodule.span_induction with
  | mem y hy' =>
    obtain ⟨z, hz, c, hc, rfl⟩ := hy'
    induction hx using Submodule.span_induction with
    | mem x hx' =>
      obtain ⟨z', hz', c', hc', rfl⟩ := hx'
      refine Submodule.subset_span ⟨z' * z, hΛ.mul_mem hz' hz, c' * c, mul_mem hc' hc, ?_⟩
      rw [Algebra.TensorProduct.tmul_mul_tmul]
    | zero => rw [zero_mul]; exact zero_mem _
    | add x₁ x₂ _ _ h₁ h₂ => rw [add_mul]; exact add_mem h₁ h₂
    | smul m x₁ _ h₁ => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ h₁
  | zero => rw [mul_zero]; exact zero_mem _
  | add y₁ y₂ _ _ h₁ h₂ => rw [mul_add]; exact add_mem h₁ h₂
  | smul m y₁ _ h₁ => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ h₁

end HeckeLocal

set_option autoImplicit false

open scoped TensorProduct
open IsDedekindDomain NumberField

noncomputable section

namespace AdelicSlice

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

end AdelicSlice

end

set_option autoImplicit false

open scoped TensorProduct Quaternion Pointwise
open IsDedekindDomain NumberField

namespace C8N

open Classical in
noncomputable scoped instance : DecidableEq (HeightOneSpectrum (𝓞 ℚ)) := Classical.decEq _

variable {a b : ℚ}

local notation "ℍ𝔸" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "D_" v => ℍ[ℚ, a, b] ⊗[ℚ] HeightOneSpectrum.adicCompletion ℚ v
local notation "ev" v => Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v

structure LocalAL (R : Submodule ℤ ℍ[ℚ, a, b]) (q : ℕ) (v : HeightOneSpectrum (𝓞 ℚ))
    (w : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : Prop where
  mem : (w : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) ∈ Submodule.localBox R v
  qinv_mem : (q : ℚ) • (((w⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)) ∈ Submodule.localBox R v
  inv_notMem : ((w⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) ∉ Submodule.localBox R v
  qinv_notMem : (q : ℚ)⁻¹ • (w : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) ∉ Submodule.localBox R v
  sq : (w : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) * w = algebraMap ℚ (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) (q : ℚ)

section idele

variable (v : HeightOneSpectrum (𝓞 ℚ)) (w : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ)

end idele

noncomputable def qDiag (q : ℕ) (hq : (q : ℚ) ≠ 0) : (ℍ𝔸)ˣ :=
  Submodule.finiteIdeleDiagonal ℍ[ℚ, a, b] (Units.map (algebraMap ℚ ℍ[ℚ, a, b]).toMonoidHom (Units.mk0 (q : ℚ) hq))

noncomputable def qDiag' (q : ℕ) (hq : (q : ℚ) ≠ 0) : (ℍ𝔸)ˣ :=
  Units.map (algebraMap ℚ ℍ𝔸).toMonoidHom (Units.mk0 (q : ℚ) hq)

theorem val_qDiag (q : ℕ) (hq : (q : ℚ) ≠ 0) :
    ((qDiag (a := a) (b := b) q hq : (ℍ𝔸)ˣ) : ℍ𝔸) = algebraMap ℚ ℍ𝔸 (q : ℚ) := by
  rw [Algebra.TensorProduct.algebraMap_apply]; rfl

theorem qDiag_eq (q : ℕ) (hq : (q : ℚ) ≠ 0) : qDiag (a := a) (b := b) q hq = qDiag' q hq :=
  Units.ext (by rw [val_qDiag]; rfl)

theorem val_qDiag'_inv (q : ℕ) (hq : (q : ℚ) ≠ 0) :
    (((qDiag' (a := a) (b := b) q hq)⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = algebraMap ℚ ℍ𝔸 ((q : ℚ)⁻¹) := by
  rw [qDiag', Units.coe_map_inv]
  simp

theorem isOrder_meetOrder {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : QuaternionAlgebra.IsOrder R) (n : (ℍ𝔸)ˣ) :
    QuaternionAlgebra.IsOrder (CerednikDrinfeld.meetOrder R n) :=
  hR.inf (QuaternionAlgebra.IsOrder.conjByFiniteIdele R hR n)

theorem tmul_one_mem_box_iff {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) (z : ℍ[ℚ, a, b]) :
    z ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ) ∈ Submodule.finiteAdeleBox Λ ↔ z ∈ Λ := by
  obtain ⟨B, -, hB⟩ := QuaternionAlgebra.IsOrder.exists_basis_span_eq hΛ
  rw [← hB]
  exact AdelicSlice.s1_tmul_one_mem_finiteAdeleBox_iff B z

section norm

variable {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : QuaternionAlgebra.IsOrder R) (q : ℕ) (hq0 : (q : ℚ) ≠ 0)
  (v : HeightOneSpectrum (𝓞 ℚ)) (w : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ)
  (hsq : (w : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) * w = algebraMap ℚ (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) (q : ℚ))
  (n : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
  (hnv : Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v (n : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = w)
  (hnv' : ∀ v' ≠ v, Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v' (n : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1)

end norm

section sqprime

variable {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : QuaternionAlgebra.IsOrder R) (q : ℕ) (hq0 : (q : ℚ) ≠ 0)
  (v : HeightOneSpectrum (𝓞 ℚ)) (w : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ)
  (hsq : (w : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) * w = algebraMap ℚ (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) (q : ℚ))
  (n : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
  (hnv : Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v (n : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = w)
  (hnv' : ∀ v' ≠ v, Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v' (n : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1)

end sqprime

section eichler

variable {R Λ₁ Λ₂ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ₁ : QuaternionAlgebra.IsMaximalOrder Λ₁) (hΛ₂ : QuaternionAlgebra.IsMaximalOrder Λ₂)
  (hR12 : R = Λ₁ ⊓ Λ₂) {N : ℕ} (hidx : R.toAddSubgroup.relIndex Λ₁.toAddSubgroup = N)
  (q : ℕ) (hq0 : (q : ℚ) ≠ 0)
  (v : HeightOneSpectrum (𝓞 ℚ)) (w : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ)
  (hsq : (w : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) * w = algebraMap ℚ (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) (q : ℚ))

  (hmax₁ : Submodule.localBox Λ₁ v = Submodule.localBox R v) (hmax₂ : Submodule.localBox Λ₂ v = Submodule.localBox R v)

  (hdidx : ∀ O' : AddSubgroup (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ),
      (∀ x, x ∈ O' ↔ ((w⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : _) * x * (w : _) ∈ Submodule.localBox R v) →
      (Submodule.localBox R v ⊓ O').relIndex (Submodule.localBox R v) = q)
  (n : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
  (hnv : Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v (n : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = w)
  (hnv' : ∀ v' ≠ v, Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v' (n : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1)

theorem mem_localBox_conj_iff {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) (g : (ℍ𝔸)ˣ)
    (v' : HeightOneSpectrum (𝓞 ℚ)) (x : ℍ[ℚ, a, b] ⊗[ℚ] v'.adicCompletion ℚ) :
    x ∈ Submodule.localBox (Submodule.conjByFiniteIdele Λ g) v' ↔
      (ev v') ((g⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * x * (ev v') (g : ℍ𝔸) ∈ Submodule.localBox Λ v' := by
  rw [Submodule.mem_localBox_conjByFiniteIdele_iff (D := ℍ[ℚ, a, b]) Λ hΛ.fg hΛ.spanTop g v' x]
  have hgi : (ev v') ((g⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * (ev v') (g : ℍ𝔸) = 1 := by rw [← map_mul, Units.inv_mul, map_one]
  have hgi' : (ev v') (g : ℍ𝔸) * (ev v') ((g⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = 1 := by rw [← map_mul, Units.mul_inv, map_one]
  constructor
  · rintro ⟨y, hy, rfl⟩
    rw [← mul_assoc, ← mul_assoc, hgi, one_mul, mul_assoc, hgi, mul_one]; exact hy
  · intro h
    refine ⟨_, h, ?_⟩
    rw [← mul_assoc, ← mul_assoc, hgi', one_mul, mul_assoc, hgi', mul_one]

include hΛ₁ hΛ₂ hR12 in
theorem isOrder_R : QuaternionAlgebra.IsOrder R := by rw [hR12]; exact hΛ₁.isOrder.inf hΛ₂.isOrder

end eichler

noncomputable def placeOfPrime (q : ℕ) (hq : q.Prime) : HeightOneSpectrum (𝓞 ℚ) :=
  ⟨Ideal.span {(q : 𝓞 ℚ)}, (Nat.isMaximal_span_natCast_of_prime hq).isPrime, Nat.span_natCast_ne_bot hq.ne_zero⟩

theorem natCast_mem_placeOfPrime (q : ℕ) (hq : q.Prime) : ((q : ℕ) : 𝓞 ℚ) ∈ (placeOfPrime q hq).asIdeal :=
  Ideal.subset_span (Set.mem_singleton _)

end C8N
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"

namespace C8N
namespace LocalAtQ

variable (K : Type*) [Field K]

end C8N.LocalAtQ
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"

namespace C8N
namespace LocalAtQ

open Matrix

variable {a b : ℚ}

section Swap

variable {K : Type*} [Field K]

def swapMat (K : Type*) [Field K] : Matrix (Fin 2) (Fin 2) K := !![0, 1; 1, 0]

theorem swapMat_conj_apply (Y : Matrix (Fin 2) (Fin 2) K) :
    swapMat K * Y * swapMat K = !![Y 1 1, Y 1 0; Y 0 1, Y 0 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [swapMat, Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecMul, dotProduct]

theorem forall_swapMat_conj_mem_iff {σ : Type*} [SetLike σ K] (S : σ) (Y : Matrix (Fin 2) (Fin 2) K) :
    (∀ i j, (swapMat K * Y * swapMat K) i j ∈ S) ↔ ∀ i j, Y i j ∈ S := by
  rw [swapMat_conj_apply]
  constructor
  · intro h i j
    fin_cases i <;> fin_cases j
    · simpa using h 1 1
    · simpa using h 1 0
    · simpa using h 0 1
    · simpa using h 0 0
  · intro h i j
    fin_cases i <;> fin_cases j
    · simpa using h 1 1
    · simpa using h 1 0
    · simpa using h 0 1
    · simpa using h 0 0

end Swap
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"

section Local

variable (v : HeightOneSpectrum (𝓞 ℚ))

end Local
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"

end C8N.LocalAtQ
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"

namespace C8N
namespace LocalAtQ

open Matrix

variable {a b : ℚ} (v : HeightOneSpectrum (𝓞 ℚ))

end C8N.LocalAtQ
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"

namespace SharedQ

open C8N

variable {a b : ℚ}

local notation "ℍ𝔸" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "ev" v => Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v

section GenericMatrix
variable {K : Type*} [Field K]

end GenericMatrix
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"

theorem natCast_not_mem_of_prime_ne {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    {v : HeightOneSpectrum (𝓞 ℚ)} (hqv : ((q : ℕ) : 𝓞 ℚ) ∈ v.asIdeal) : ((p : ℕ) : 𝓞 ℚ) ∉ v.asIdeal := by
  intro hpv
  have h1 : v ∈ Nat.placesOf p := (Nat.mem_placesOf_iff hp.ne_zero v).mpr hpv
  have h2 : v ∈ Nat.placesOf q := (Nat.mem_placesOf_iff hq.ne_zero v).mpr hqv
  exact Nat.not_mem_placesOf_of_mem_placesOf_of_coprime hp.ne_zero hq.ne_zero ((Nat.coprime_primes hp hq).mpr hpq) h1 h2

theorem natCast_not_mem_of_not_dvd {q N : ℕ} (hq : q.Prime) (hN : N ≠ 0) (hqN : ¬ q ∣ N)
    {v : HeightOneSpectrum (𝓞 ℚ)} (hqv : ((q : ℕ) : 𝓞 ℚ) ∈ v.asIdeal) : ((N : ℕ) : 𝓞 ℚ) ∉ v.asIdeal := by
  intro hNv
  have h1 : v ∈ Nat.placesOf N := (Nat.mem_placesOf_iff hN v).mpr hNv
  have h2 : v ∈ Nat.placesOf q := (Nat.mem_placesOf_iff hq.ne_zero v).mpr hqv
  exact Nat.not_mem_placesOf_of_mem_placesOf_of_coprime hq.ne_zero hN ((Nat.Prime.coprime_iff_not_dvd hq).mpr hqN) h2 h1

end SharedQ
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField QuaternionAlgebra CerednikDrinfeld

namespace IseichT

open C8N SharedQ C8N.LocalAtQ Matrix

variable {a b : ℚ}

local notation "ℍ𝔸" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "ev" v => Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v

section Matrices
variable {K : Type*} [Field K]

theorem mul_apply_mem₂ (S : ValuationSubring K)
    (A B : Matrix (Fin 2) (Fin 2) K) (hA : ∀ i j, A i j ∈ S) (hB : ∀ i j, B i j ∈ S) (i j : Fin 2) :
    (A * B) i j ∈ S := by
  rw [Matrix.mul_apply, Fin.sum_univ_two]
  exact add_mem (mul_mem (hA _ _) (hB _ _)) (mul_mem (hA _ _) (hB _ _))

theorem swapMat_mul_swapMat : swapMat K * swapMat K = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [swapMat, Matrix.mul_apply, Fin.sum_univ_two]

theorem swapMat_apply_mem (S : ValuationSubring K)
    (i j : Fin 2) : swapMat K i j ∈ S := by
  fin_cases i <;> fin_cases j <;> simp [swapMat, zero_mem, one_mem]

theorem diagonal_one_eq (c : K) : Matrix.diagonal ![(1 : K), c] = !![1, 0; 0, c] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.diagonal_apply_eq, Matrix.diagonal_apply_ne]

theorem swapMat_mul_diagOne (c : K) (hc : c ≠ 0) :
    swapMat K * !![(1 : K), 0; 0, c] = c • (Matrix.diagonal ![(1 : K), c⁻¹] * swapMat K) := by
  rw [diagonal_one_eq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [swapMat, Matrix.mul_apply, Fin.sum_univ_two, hc]

theorem diagOneInv_mul_swapMat (c : K) (hc : c ≠ 0) :
    !![(1 : K), 0; 0, c⁻¹] * swapMat K = c⁻¹ • (swapMat K * Matrix.diagonal ![(1 : K), c]) := by
  rw [diagonal_one_eq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [swapMat, Matrix.mul_apply, Fin.sum_univ_two, hc]

theorem swap_conj_diag_sandwich (c : K) (hc : c ≠ 0) (k₀ k₀i Y : Matrix (Fin 2) (Fin 2) K) :
    swapMat K * (!![(1 : K), 0; 0, c] * k₀ * Y * (k₀i * !![(1 : K), 0; 0, c⁻¹])) * swapMat K =
      Matrix.diagonal ![(1 : K), c⁻¹] * (swapMat K * k₀) * Y * (k₀i * swapMat K) * Matrix.diagonal ![(1 : K), c] := by
  have e1 : swapMat K * (!![(1 : K), 0; 0, c] * k₀ * Y * (k₀i * !![(1 : K), 0; 0, c⁻¹])) * swapMat K =
      (swapMat K * !![(1 : K), 0; 0, c]) * k₀ * Y * k₀i * (!![(1 : K), 0; 0, c⁻¹] * swapMat K) := by
    simp only [Matrix.mul_assoc]
  rw [e1, swapMat_mul_diagOne c hc, diagOneInv_mul_swapMat c hc]
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul, mul_inv_cancel₀ hc, inv_mul_cancel₀ hc, one_smul, Matrix.mul_assoc]

end Matrices
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"

theorem relIndex_inf_eq_of_chart (v : HeightOneSpectrum (𝓞 ℚ)) (ℓ : ℕ) (hℓ : ℓ.Prime) (hℓv : ((ℓ : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    (φ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+* Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))
    (hφ : ∀ r : v.adicCompletion ℚ, φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] r) = r • (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)))
    (O : AddSubgroup (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ))
    (hO : ∀ x, x ∈ O ↔ ∀ i j, φ x i j ∈ v.adicCompletionIntegers ℚ)
    (k₀ k₀i : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))
    (hk₀ : ∀ i j, k₀ i j ∈ v.adicCompletionIntegers ℚ) (hk₀i : ∀ i j, k₀i i j ∈ v.adicCompletionIntegers ℚ)
    (hkk : k₀ * k₀i = 1) (hkk' : k₀i * k₀ = 1)
    (hv hvi : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)
    (hφh : φ hv = !![1, 0; 0, (ℓ : v.adicCompletion ℚ)] * k₀)
    (hφhi : φ hvi = k₀i * !![1, 0; 0, (ℓ : v.adicCompletion ℚ)⁻¹])
    (O' : AddSubgroup (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ))
    (hO' : ∀ x, x ∈ O' ↔ hv * x * hvi ∈ O) :
    (O ⊓ O').relIndex O = ℓ := by
  have hℓK : ((ℓ : ℕ) : v.adicCompletion ℚ) ≠ 0 := by
    rw [← map_natCast (algebraMap ℚ (v.adicCompletion ℚ))]
    exact (map_ne_zero _).mpr (by exact_mod_cast hℓ.ne_zero)

  have hPP : swapMat (v.adicCompletion ℚ) * swapMat (v.adicCompletion ℚ) = 1 := swapMat_mul_swapMat
  let gk : GL (Fin 2) (v.adicCompletion ℚ) := ⟨k₀i, k₀, hkk', hkk⟩
  let gP : GL (Fin 2) (v.adicCompletion ℚ) := ⟨swapMat _, swapMat _, hPP, hPP⟩
  let g : GL (Fin 2) (v.adicCompletion ℚ) := gk * gP
  have hg : ((g : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) = k₀i * swapMat _ := by
    show (((gk * gP : GL (Fin 2) (v.adicCompletion ℚ))) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) = _
    rw [Matrix.GeneralLinearGroup.coe_mul]
  have hgi : ((g⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) = swapMat _ * k₀ := by
    show ((((gk * gP)⁻¹ : GL (Fin 2) (v.adicCompletion ℚ))) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) = _
    rw [_root_.mul_inv_rev, Matrix.GeneralLinearGroup.coe_mul]
    rfl
  have hPint : ∀ i j, swapMat (v.adicCompletion ℚ) i j ∈ v.adicCompletionIntegers ℚ := swapMat_apply_mem _

  have hOg : ∀ x, x ∈ O ↔ ∀ i j,
      (((g⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) * φ x *
        (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))) i j ∈ v.adicCompletionIntegers ℚ := by
    intro x
    rw [hO x, hg, hgi]
    constructor
    · intro hx i j
      exact mul_apply_mem₂ _ _ _ (mul_apply_mem₂ _ _ _ (mul_apply_mem₂ _ _ _ hPint hk₀) hx) (mul_apply_mem₂ _ _ _ hk₀i hPint) i j
    · intro hx i j
      have e : (k₀i * swapMat _) * (swapMat _ * k₀ * φ x * (k₀i * swapMat _)) * (swapMat _ * k₀) = φ x := by
        rw [show (k₀i * swapMat _) * (swapMat _ * k₀ * φ x * (k₀i * swapMat _)) * (swapMat _ * k₀) =
            k₀i * (swapMat _ * swapMat _) * k₀ * φ x * (k₀i * (swapMat _ * swapMat _) * k₀) by simp only [Matrix.mul_assoc]]
        simp only [hPP, Matrix.mul_one, hkk', Matrix.one_mul]
      rw [← e]
      exact mul_apply_mem₂ _ _ _ (mul_apply_mem₂ _ _ _ (mul_apply_mem₂ _ _ _ hk₀i hPint) hx) (mul_apply_mem₂ _ _ _ hPint hk₀) i j

  have hO'g : ∀ x, x ∈ O' ↔ ∀ i j,
      (Matrix.diagonal ![(1 : v.adicCompletion ℚ), (((ℓ : ℕ) : v.adicCompletion ℚ) ^ 1)⁻¹] *
        ((g⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) * φ x *
        (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) *
        Matrix.diagonal ![(1 : v.adicCompletion ℚ), ((ℓ : ℕ) : v.adicCompletion ℚ) ^ 1]) i j ∈ v.adicCompletionIntegers ℚ := by
    intro x
    rw [hO' x, hO, map_mul, map_mul, hφh, hφhi, hg, hgi, pow_one,
      ← forall_swapMat_conj_mem_iff (v.adicCompletionIntegers ℚ) (!![1, 0; 0, ((ℓ : ℕ) : v.adicCompletion ℚ)] * k₀ * φ x * (k₀i * !![1, 0; 0, ((ℓ : ℕ) : v.adicCompletion ℚ)⁻¹])),
      swap_conj_diag_sandwich _ hℓK]
  have key := Matrix.relIndex_inf_conj_diagonal_pow_eq (a := a) (b := b) v ℓ hℓ hℓv φ hφ g 1 O O' hOg hO'g
  rw [key, pow_one]

theorem conj_eq_of_eq_qDiag_mul (ℓ : ℕ) (hℓ0 : (ℓ : ℚ) ≠ 0) (s h : (ℍ𝔸)ˣ) (hh : h = qDiag ℓ hℓ0 * s⁻¹)
    (w : HeightOneSpectrum (𝓞 ℚ)) (x : ℍ[ℚ, a, b] ⊗[ℚ] w.adicCompletion ℚ) :
    (ev w) ((s⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * x * (ev w) (s : ℍ𝔸) = (ev w) (h : ℍ𝔸) * x * (ev w) ((h⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) := by
  have es : s = h⁻¹ * qDiag ℓ hℓ0 := by rw [hh, _root_.mul_inv_rev, inv_inv, mul_assoc, inv_mul_cancel, mul_one]
  have esi : s⁻¹ = (qDiag ℓ hℓ0)⁻¹ * h := by rw [es, _root_.mul_inv_rev, inv_inv]
  have e1 : (ev w) (s : ℍ𝔸) = (ev w) ((h⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * algebraMap ℚ _ (ℓ : ℚ) := by
    rw [es, Units.val_mul, map_mul, val_qDiag, AlgHom.commutes]
  have e2 : (ev w) ((s⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = algebraMap ℚ _ ((ℓ : ℚ)⁻¹) * (ev w) (h : ℍ𝔸) := by
    rw [esi, Units.val_mul, map_mul, qDiag_eq, val_qDiag'_inv, AlgHom.commutes]
  rw [e1, e2]
  rw [show algebraMap ℚ _ ((ℓ : ℚ)⁻¹) * (ev w) (h : ℍ𝔸) * x * ((ev w) ((h⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * algebraMap ℚ _ (ℓ : ℚ)) =
      algebraMap ℚ _ ((ℓ : ℚ)⁻¹) * (((ev w) (h : ℍ𝔸) * x * (ev w) ((h⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸)) * algebraMap ℚ _ (ℓ : ℚ)) by
      simp only [mul_assoc],
    ← Algebra.commutes (ℓ : ℚ), ← mul_assoc, ← (algebraMap ℚ (ℍ[ℚ, a, b] ⊗[ℚ] w.adicCompletion ℚ)).map_mul, inv_mul_cancel₀ hℓ0, map_one, one_mul]

end IseichT
p2m_reactivate "P2MW.S_CerednikDrinfeld_CSTower_isEichlerOrder_meetOrder_of_finiteIdeleDiagonal_mul_inv_mem_primeHeckeSet_meetOrder.C8N"

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField QuaternionAlgebra CerednikDrinfeld

open C8N SharedQ C8N.LocalAtQ IseichT in

theorem solution
    {a b : ℚ} {N q q' : ℕ} [NeZero N] [Fact q.Prime] [Fact q'.Prime]
    (hdef : IsDefiniteRamifiedExactlyAt a b q')
    {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : IsEichlerOrder R N)
    (n : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) (hS : IsEichlerOrder (meetOrder R n) (N * q))
    (ℓ : ℕ) [Fact ℓ.Prime] (hℓ : ¬ ℓ ∣ N * q * q')
    (s : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (hs : Submodule.finiteIdeleDiagonal ℍ[ℚ, a, b]
        (Units.map (algebraMap ℚ ℍ[ℚ, a, b]).toMonoidHom
          (Units.mk0 (ℓ : ℚ) (Nat.cast_ne_zero.mpr (Fact.out : ℓ.Prime).ne_zero))) * s⁻¹ ∈
      primeHeckeSet (meetOrder R n) ℓ) :
    IsEichlerOrder (meetOrder R s) (N * ℓ) := by
  classical
  have hq : q.Prime := Fact.out
  have hq'p : q'.Prime := Fact.out
  have hℓP : ℓ.Prime := Fact.out
  have hℓ0 : (ℓ : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hℓP.ne_zero
  have hN0 : N ≠ 0 := NeZero.ne N
  have hNq0 : N * q ≠ 0 := mul_ne_zero hN0 hq.ne_zero
  have hℓq' : ℓ ≠ q' := by rintro rfl; exact hℓ (dvd_mul_left ℓ (N * q))
  have hℓNq : ¬ ℓ ∣ N * q := fun h => hℓ (dvd_mul_of_dvd_left h q')
  have hℓN : ¬ ℓ ∣ N := fun h => hℓNq (dvd_mul_of_dvd_left h q)

  obtain ⟨v, hℓv⟩ : ∃ v : HeightOneSpectrum (𝓞 ℚ), ((ℓ : ℕ) : 𝓞 ℚ) ∈ v.asIdeal :=
    ⟨placeOfPrime ℓ hℓP, natCast_mem_placeOfPrime ℓ hℓP⟩
  have hq'v : ((q' : ℕ) : 𝓞 ℚ) ∉ v.asIdeal := natCast_not_mem_of_prime_ne hq'p hℓP (fun h => hℓq' h.symm) hℓv
  have hNqv : ((N * q : ℕ) : 𝓞 ℚ) ∉ v.asIdeal := natCast_not_mem_of_not_dvd hℓP hNq0 hℓNq hℓv

  obtain ⟨h, hhdef⟩ : ∃ h : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ, h = qDiag ℓ hℓ0 * s⁻¹ := ⟨_, rfl⟩
  have hs' : h ∈ primeHeckeSet (meetOrder R n) ℓ := by rw [hhdef]; exact hs
  obtain ⟨hw, φ, hφ1, hφS, k₀, k₀i, hk₀, hk₀i, hkk, hkk', hφh, hφhi⟩ :=
    QuaternionAlgebra.exists_ringEquiv_localBox_iff_evalAt_eq_diagonal_mul_of_mem_primeHeckeSet hdef hS ℓ hℓP v hℓv hq'v hNqv h hs'

  have hRE := hR
  obtain ⟨Λ₁, Λ₂, hΛ₁, hΛ₂, hR12, hidx⟩ := hR
  have hRo : QuaternionAlgebra.IsOrder R := isOrder_R hΛ₁ hΛ₂ hR12
  have hSR : CerednikDrinfeld.meetOrder R n ≤ R := inf_le_left
  have hle₁ : R ≤ Λ₁ := by rw [hR12]; exact inf_le_left
  have hle₂ : R ≤ Λ₂ := by rw [hR12]; exact inf_le_right
  have hRc := QuaternionAlgebra.IsOrder.conjByFiniteIdele R hRo s
  have hΛ₂c := QuaternionAlgebra.IsOrder.conjByFiniteIdele Λ₂ hΛ₂.isOrder s
  have hR'o : QuaternionAlgebra.IsOrder (CerednikDrinfeld.meetOrder R s) := isOrder_meetOrder hRo s
  have hTo : QuaternionAlgebra.IsOrder (Λ₁ ⊓ Submodule.conjByFiniteIdele Λ₂ s) := hΛ₁.isOrder.inf hΛ₂c

  have hmax₁ := QuaternionAlgebra.IsEichlerOrder.localBox_eq_localBox_of_isMaximalOrder_of_le_of_not_dvd hq'p hdef hRE ℓ hℓP hℓq' hℓN v hℓv hΛ₁ hle₁
  have hmax₂ := QuaternionAlgebra.IsEichlerOrder.localBox_eq_localBox_of_isMaximalOrder_of_le_of_not_dvd hq'p hdef hRE ℓ hℓP hℓq' hℓN v hℓv hΛ₂ hle₂
  have hSmax := QuaternionAlgebra.IsEichlerOrder.localBox_eq_localBox_of_isMaximalOrder_of_le_of_not_dvd hq'p hdef hS ℓ hℓP hℓq' hℓNq v hℓv hΛ₁ (hSR.trans hle₁)
  have hSRv : Submodule.localBox (CerednikDrinfeld.meetOrder R n) v = Submodule.localBox R v := hSmax.symm.trans hmax₁
  have hφR : ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ,
      x ∈ Submodule.localBox R v ↔ ∀ i j, φ x i j ∈ v.adicCompletionIntegers ℚ := fun x => by rw [← hSRv]; exact hφS x

  have hconj := conj_eq_of_eq_qDiag_mul (a := a) (b := b) ℓ hℓ0 s h hhdef

  have hwR : ∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v →
      (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) ∈ Submodule.localBox R w ∧
      (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) ∈ Submodule.localBox R w :=
    fun w hwv => ⟨HeckeLocal.localBox_mono hSR w (hw w hwv).1, HeckeLocal.localBox_mono hSR w (hw w hwv).2⟩

  have hRl : ∀ w, Submodule.localBox R w = Submodule.localBox Λ₁ w ⊓ Submodule.localBox Λ₂ w := fun w => by
    conv_lhs => rw [hR12]
    exact Submodule.localBox_inf Λ₁ Λ₂ hΛ₁.isOrder.fg hΛ₁.isOrder.spanTop hΛ₂.isOrder.fg hΛ₂.isOrder.spanTop w
  have hoff : ∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v → ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] w.adicCompletion ℚ,
      (x ∈ Submodule.localBox R w ∧ (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : _) * x * (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _) ∈ Submodule.localBox R w) ↔
      x ∈ Submodule.localBox R w := by
    intro w hwv x
    constructor
    · exact fun hx => hx.1
    · intro hx
      exact ⟨hx, HeckeLocal.localBox_mul_mem hRo w (HeckeLocal.localBox_mul_mem hRo w (hwR w hwv).1 hx) (hwR w hwv).2⟩
  have hoff₂ : ∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v → ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] w.adicCompletion ℚ,
      (x ∈ Submodule.localBox Λ₁ w ∧ (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : _) * x * (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _) ∈ Submodule.localBox Λ₂ w) ↔
      x ∈ Submodule.localBox R w := by
    intro w hwv x
    have h1 := (hwR w hwv).1
    have h2 := (hwR w hwv).2
    have h1' : (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : _) ∈ Submodule.localBox Λ₂ w := HeckeLocal.localBox_mono hle₂ w h1
    have h2' : (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _) ∈ Submodule.localBox Λ₂ w := HeckeLocal.localBox_mono hle₂ w h2
    have hhi : (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _) * (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : _) = 1 := by
      rw [← map_mul, Units.inv_mul, map_one]
    constructor
    · rintro ⟨hx₁, hx₂⟩
      rw [hRl, AddSubgroup.mem_inf]
      refine ⟨hx₁, ?_⟩
      have e : x = (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _) *
          ((Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : _) * x * (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _)) * (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : _) := by
        rw [show (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _) *
            ((Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : _) * x * (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _)) * (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : _) =
            ((Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _) * (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : _)) * x *
            ((Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _) * (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (h : _)) by simp only [mul_assoc],
          hhi, one_mul, mul_one]
      rw [e]
      exact HeckeLocal.localBox_mul_mem hΛ₂.isOrder w (HeckeLocal.localBox_mul_mem hΛ₂.isOrder w h2' hx₂) h1'
    · intro hx
      refine ⟨HeckeLocal.localBox_mono hle₁ w hx, ?_⟩
      have hx₂ : x ∈ Submodule.localBox Λ₂ w := HeckeLocal.localBox_mono hle₂ w hx
      exact HeckeLocal.localBox_mul_mem hΛ₂.isOrder w (HeckeLocal.localBox_mul_mem hΛ₂.isOrder w h1' hx₂) h2'

  have hE1 : CerednikDrinfeld.meetOrder R s = Λ₁ ⊓ Submodule.conjByFiniteIdele Λ₂ s := by
    have hboxS := fun x => Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox (D := ℍ[ℚ, a, b]) _ hR'o.fg hR'o.spanTop x
    have hboxT := fun x => Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox (D := ℍ[ℚ, a, b]) _ hTo.fg hTo.spanTop x
    have hSl := fun w => Submodule.localBox_inf R _ hRo.fg hRo.spanTop hRc.fg hRc.spanTop w
    have hTl := fun w => Submodule.localBox_inf Λ₁ _ hΛ₁.isOrder.fg hΛ₁.isOrder.spanTop hΛ₂c.fg hΛ₂c.spanTop w
    ext z
    rw [← tmul_one_mem_box_iff hR'o, ← tmul_one_mem_box_iff hTo, hboxS, hboxT]
    refine forall_congr' fun w => ?_
    generalize (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w) (z ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ)) = x
    show x ∈ Submodule.localBox (CerednikDrinfeld.meetOrder R s) w ↔ x ∈ Submodule.localBox (Λ₁ ⊓ Submodule.conjByFiniteIdele Λ₂ s) w
    rw [show CerednikDrinfeld.meetOrder R s = R ⊓ Submodule.conjByFiniteIdele R s from rfl, hSl, hTl, AddSubgroup.mem_inf,
      AddSubgroup.mem_inf, mem_localBox_conj_iff hRo, mem_localBox_conj_iff hΛ₂.isOrder, hconj]
    by_cases hwv : w = v
    · subst hwv
      rw [hmax₁, hmax₂]
    · rw [hoff w hwv x, hoff₂ w hwv x]

  have hE2 : (CerednikDrinfeld.meetOrder R s).toAddSubgroup.relIndex Λ₁.toAddSubgroup = N * ℓ := by
    have hR'R : CerednikDrinfeld.meetOrder R s ≤ R := inf_le_left
    rw [← AddSubgroup.relIndex_mul_relIndex (CerednikDrinfeld.meetOrder R s).toAddSubgroup R.toAddSubgroup Λ₁.toAddSubgroup
      (Submodule.toAddSubgroup_mono hR'R) (Submodule.toAddSubgroup_mono hle₁), hidx, mul_comm]
    congr 1
    rw [Submodule.relIndex_toAddSubgroup_eq_finprod_relIndex_localBox R (CerednikDrinfeld.meetOrder R s) hRo.fg hRo.spanTop hR'o.fg hR'o.spanTop hR'R]
    have hSl := fun w => Submodule.localBox_inf R _ hRo.fg hRo.spanTop hRc.fg hRc.spanTop w
    rw [finprod_eq_single _ v]
    ·
      rw [show CerednikDrinfeld.meetOrder R s = R ⊓ Submodule.conjByFiniteIdele R s from rfl, hSl v]
      refine relIndex_inf_eq_of_chart v ℓ hℓP hℓv φ hφ1 (Submodule.localBox R v) hφR k₀ k₀i hk₀ hk₀i hkk hkk'
        ((Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v) (h : _)) ((Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v) ((h⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : _)) ?_ ?_ _ fun x => ?_
      · exact hφh
      · exact hφhi
      · rw [mem_localBox_conj_iff hRo, hconj]
    · intro w hwv
      have : Submodule.localBox (CerednikDrinfeld.meetOrder R s) w = Submodule.localBox R w := by
        rw [show CerednikDrinfeld.meetOrder R s = R ⊓ Submodule.conjByFiniteIdele R s from rfl, hSl w]
        refine le_antisymm inf_le_left (le_inf le_rfl fun x hx => ?_)
        rw [mem_localBox_conj_iff hRo, hconj]
        exact ((hoff w hwv x).mpr hx).2
      rw [this, AddSubgroup.relIndex_self]
  exact ⟨Λ₁, Submodule.conjByFiniteIdele Λ₂ s, hΛ₁, QuaternionAlgebra.IsMaximalOrder.conjByFiniteIdele hΛ₂ s, hE1, hE2⟩
