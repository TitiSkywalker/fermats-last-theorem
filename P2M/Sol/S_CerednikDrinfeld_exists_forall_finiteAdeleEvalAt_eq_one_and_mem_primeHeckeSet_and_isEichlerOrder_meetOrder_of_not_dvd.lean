import Mathlib
import Definitions.Def_QuaternionAlgebra_ClassSetHecke
import Definitions.Def_QuaternionAlgebra_Order
import Definitions.Def_Submodule_LocalBox
import Definitions.Def_Submodule_FiniteAdeleBox
import Definitions.Def_CerednikDrinfeld_ClassSetGraph
import Definitions.Def_QuaternionAlgebra_EichlerOrder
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
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_exists_forall_finiteAdeleEvalAt_eq_one_and_mem_primeHeckeSet_and_isEichlerOrder_meetOrder_of_not_dvd
attribute [-instance] IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-simp] QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace Nat
p2m_export "Nat" "prime_iff cast_ne_zero coe_castRingHom cast_smul_eq_nsmul Coprime divisors Prime prime_iff_prime_int isCoprime_iff_coprime eq_zero_or_pos cast_zero castRingHom zero"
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

theorem inv_natCast_mem_adicCompletionIntegers_of_not_mem_placesOf {ℓ : ℕ} (hℓ : ℓ ≠ 0)
    {v : HeightOneSpectrum (𝓞 ℚ)} (hv : v ∉ placesOf ℓ) :
    algebraMap ℚ (v.adicCompletion ℚ) ((ℓ : ℚ)⁻¹) ∈ v.adicCompletionIntegers ℚ := by
  rw [mem_placesOf_iff hℓ] at hv
  rw [HeightOneSpectrum.mem_adicCompletionIntegers,
    show Valued.v (algebraMap ℚ (v.adicCompletion ℚ) ((ℓ : ℚ)⁻¹)) = v.valuation ℚ ((ℓ : ℚ)⁻¹) from
      HeightOneSpectrum.valuedAdicCompletion_eq_valuation' v _, map_inv₀]
  have h1 : v.valuation ℚ (ℓ : ℚ) = 1 := by
    have : (ℓ : ℚ) = algebraMap (𝓞 ℚ) ℚ (ℓ : 𝓞 ℚ) := by simp
    rw [this, HeightOneSpectrum.valuation_of_algebraMap]
    have hle := v.intValuation_le_one (ℓ : 𝓞 ℚ)
    have hnlt : ¬ v.intValuation (ℓ : 𝓞 ℚ) < 1 := by
      rw [HeightOneSpectrum.intValuation_lt_one_iff_mem]
      exact hv
    exact le_antisymm hle (not_lt.mp hnlt)
  rw [h1, inv_one]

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

theorem HeightOneSpectrum.eq_of_natCast_prime_mem {p : ℕ} (hp : p.Prime) {v v' : HeightOneSpectrum (𝓞 ℚ)}
    (hv : (p : 𝓞 ℚ) ∈ v.asIdeal) (hv' : (p : 𝓞 ℚ) ∈ v'.asIdeal) : v = v' := by
  have hmax := isMaximal_span_natCast_of_prime hp
  have h1 : v.asIdeal = Ideal.span {(p : 𝓞 ℚ)} :=
    (hmax.eq_of_le v.isPrime.ne_top ((Ideal.span_singleton_le_iff_mem _).mpr hv)).symm
  have h2 : v'.asIdeal = Ideal.span {(p : 𝓞 ℚ)} :=
    (hmax.eq_of_le v'.isPrime.ne_top ((Ideal.span_singleton_le_iff_mem _).mpr hv')).symm
  exact HeightOneSpectrum.ext (h1.trans h2.symm)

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

theorem one_mem_localBox {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) (v : HeightOneSpectrum (𝓞 ℚ)) :
    (1 : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) ∈ Submodule.localBox Λ v := by
  rw [mem_localBox_iff_span]
  exact Submodule.subset_span ⟨1, hΛ.one_mem, 1, one_mem _, rfl⟩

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

noncomputable def localData : ∀ v' : HeightOneSpectrum (𝓞 ℚ), (ℍ[ℚ, a, b] ⊗[ℚ] v'.adicCompletion ℚ)ˣ :=
  fun v' => if h : v' = v then h ▸ w else 1

theorem localData_self : localData v w v = w := by simp [localData]

theorem exists_idele : ∃ n : (ℍ𝔸)ˣ, (ev v) (n : ℍ𝔸) = w ∧ ∀ v' ≠ v, (ev v') (n : ℍ𝔸) = 1 := by
  obtain ⟨β, h1, h2⟩ := Submodule.exists_units_finiteAdeleEvalAt_eq (D := ℍ[ℚ, a, b]) {v} (localData v w)
  refine ⟨β, ?_, fun v' hv' => ?_⟩
  · rw [h1 v (Finset.mem_singleton_self v), localData_self]
  · rw [h2 v' (by simpa using hv')]

end idele

theorem ev_inv (v' : HeightOneSpectrum (𝓞 ℚ)) (n : (ℍ𝔸)ˣ) :
    (ev v') ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = ((Units.map (ev v').toRingHom.toMonoidHom n)⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v'.adicCompletion ℚ)ˣ) :=
  (Units.coe_map_inv _ _).symm

theorem mem_primeHeckeSet {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : QuaternionAlgebra.IsOrder R) (q : ℕ)
    (v : HeightOneSpectrum (𝓞 ℚ)) (w : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) (hw : LocalAL R q v w)

    (hqv : ∀ v' : HeightOneSpectrum (𝓞 ℚ), v' ≠ v → algebraMap ℚ (v'.adicCompletion ℚ) ((q : ℚ)⁻¹) ∈ v'.adicCompletionIntegers ℚ)
    (n : (ℍ𝔸)ˣ) (hnv : (ev v) (n : ℍ𝔸) = w) (hnv' : ∀ v' ≠ v, (ev v') (n : ℍ𝔸) = 1) :
    n ∈ QuaternionAlgebra.primeHeckeSet R q := by
  have hbox := fun x => Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox (D := ℍ[ℚ, a, b]) R hR.fg hR.spanTop x

  have hnu : ∀ v', Units.map (ev v').toRingHom.toMonoidHom n = (if h : v' = v then h ▸ w else 1 : (ℍ[ℚ, a, b] ⊗[ℚ] v'.adicCompletion ℚ)ˣ) := by
    intro v'
    ext
    by_cases h : v' = v
    · subst h; simp [hnv]
    · simp [hnv' v' h, h]
  refine ⟨?_, ?_, ?_, ?_⟩
  ·
    rw [hbox]
    intro v'
    by_cases h : v' = v
    · subst h; rw [hnv]; exact hw.mem
    · rw [hnv' v' h]; exact HeckeLocal.one_mem_localBox hR v'
  ·
    rw [hbox]
    intro v'
    rw [map_smul, ev_inv, hnu]
    by_cases h : v' = v
    · subst h; simpa using hw.qinv_mem
    · simp only [h, ↓reduceDIte, inv_one, Units.val_one]
      rw [Nat.cast_smul_eq_nsmul]
      exact AddSubgroup.nsmul_mem _ (HeckeLocal.one_mem_localBox hR v') q
  ·
    intro hmem
    rw [hbox] at hmem
    have := hmem v
    rw [ev_inv, hnu] at this
    simp at this
    exact hw.inv_notMem this
  ·
    intro hmem
    rw [hbox] at hmem
    have := hmem v
    rw [map_smul, hnv] at this
    exact hw.qinv_notMem this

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

include hΛ₁ hΛ₂ hR12 hq0 hsq hmax₁ hmax₂ hnv hnv' in

theorem meetOrder_eq_inf_conj : CerednikDrinfeld.meetOrder R n = Λ₁ ⊓ Submodule.conjByFiniteIdele Λ₂ n := by
  have hRo : QuaternionAlgebra.IsOrder R := isOrder_R hΛ₁ hΛ₂ hR12
  have hSo : QuaternionAlgebra.IsOrder (CerednikDrinfeld.meetOrder R n) := isOrder_meetOrder hRo n
  have hRc := QuaternionAlgebra.IsOrder.conjByFiniteIdele R hRo n
  have hΛ₂c := QuaternionAlgebra.IsOrder.conjByFiniteIdele Λ₂ hΛ₂.isOrder n
  have hTo : QuaternionAlgebra.IsOrder (Λ₁ ⊓ Submodule.conjByFiniteIdele Λ₂ n) := hΛ₁.isOrder.inf hΛ₂c
  have hboxS := fun x => Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox (D := ℍ[ℚ, a, b]) _ hSo.fg hSo.spanTop x
  have hboxT := fun x => Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox (D := ℍ[ℚ, a, b]) _ hTo.fg hTo.spanTop x

  have hS := fun v' => Submodule.localBox_inf R _ hRo.fg hRo.spanTop hRc.fg hRc.spanTop v'
  have hT := fun v' => Submodule.localBox_inf Λ₁ _ hΛ₁.isOrder.fg hΛ₁.isOrder.spanTop hΛ₂c.fg hΛ₂c.spanTop v'
  have hRl : ∀ v', Submodule.localBox R v' = Submodule.localBox Λ₁ v' ⊓ Submodule.localBox Λ₂ v' := fun v' => by
    conv_lhs => rw [hR12]
    exact Submodule.localBox_inf Λ₁ Λ₂ hΛ₁.isOrder.fg hΛ₁.isOrder.spanTop hΛ₂.isOrder.fg hΛ₂.isOrder.spanTop v'
  ext z
  rw [← tmul_one_mem_box_iff hSo, ← tmul_one_mem_box_iff hTo, hboxS, hboxT]
  refine forall_congr' fun v' => ?_

  generalize (ev v') (z ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ)) = x
  show x ∈ Submodule.localBox (CerednikDrinfeld.meetOrder R n) v' ↔ x ∈ Submodule.localBox (Λ₁ ⊓ Submodule.conjByFiniteIdele Λ₂ n) v'
  rw [show CerednikDrinfeld.meetOrder R n = R ⊓ Submodule.conjByFiniteIdele R n from rfl, hS, hT, AddSubgroup.mem_inf, AddSubgroup.mem_inf,
    mem_localBox_conj_iff hRo, mem_localBox_conj_iff hΛ₂.isOrder]
  by_cases h : v' = v
  · subst h

    rw [hmax₁, hmax₂]
  ·
    have h1 : (ev v') (n : ℍ𝔸) = 1 := hnv' v' h
    have h2 : (ev v') ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = 1 := by
      rw [ev_inv]; have : Units.map (ev v').toRingHom.toMonoidHom n = 1 := by ext; simpa using h1
      rw [this, inv_one, Units.val_one]
    rw [h1, h2, one_mul, mul_one, hRl, AddSubgroup.mem_inf]
    tauto

include hΛ₁ hΛ₂ hR12 hidx hdidx hnv hnv' in

theorem relIndex_meetOrder : (CerednikDrinfeld.meetOrder R n).toAddSubgroup.relIndex Λ₁.toAddSubgroup = N * q := by
  have hRo : QuaternionAlgebra.IsOrder R := isOrder_R hΛ₁ hΛ₂ hR12
  have hSo : QuaternionAlgebra.IsOrder (CerednikDrinfeld.meetOrder R n) := isOrder_meetOrder hRo n
  have hRc := QuaternionAlgebra.IsOrder.conjByFiniteIdele R hRo n
  have hSR : CerednikDrinfeld.meetOrder R n ≤ R := inf_le_left
  have hRΛ : R ≤ Λ₁ := by rw [hR12]; exact inf_le_left

  rw [← AddSubgroup.relIndex_mul_relIndex (CerednikDrinfeld.meetOrder R n).toAddSubgroup R.toAddSubgroup Λ₁.toAddSubgroup
    (Submodule.toAddSubgroup_mono hSR) (Submodule.toAddSubgroup_mono hRΛ), hidx, mul_comm]
  congr 1

  rw [Submodule.relIndex_toAddSubgroup_eq_finprod_relIndex_localBox R (CerednikDrinfeld.meetOrder R n) hRo.fg hRo.spanTop hSo.fg hSo.spanTop hSR]
  rw [finprod_eq_single _ v]
  ·
    rw [show CerednikDrinfeld.meetOrder R n = R ⊓ Submodule.conjByFiniteIdele R n from rfl,
      Submodule.localBox_inf R _ hRo.fg hRo.spanTop hRc.fg hRc.spanTop v]
    refine hdidx _ fun x => ?_
    rw [mem_localBox_conj_iff hRo, ev_inv, hnv]
    have e : (Units.map (ev v).toRingHom.toMonoidHom n)⁻¹ = w⁻¹ := by rw [inv_inj]; ext; simpa using hnv
    rw [e]
  · intro v' hv'

    have h1 : (ev v') (n : ℍ𝔸) = 1 := hnv' v' hv'
    have h2 : (ev v') ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = 1 := by
      rw [ev_inv]; have : Units.map (ev v').toRingHom.toMonoidHom n = 1 := by ext; simpa using h1
      rw [this, inv_one, Units.val_one]
    have : Submodule.localBox (CerednikDrinfeld.meetOrder R n) v' = Submodule.localBox R v' := by
      rw [show CerednikDrinfeld.meetOrder R n = R ⊓ Submodule.conjByFiniteIdele R n from rfl,
        Submodule.localBox_inf R _ hRo.fg hRo.spanTop hRc.fg hRc.spanTop v']
      refine le_antisymm inf_le_left (le_inf le_rfl fun x hx => ?_)
      rw [mem_localBox_conj_iff hRo, h1, h2, one_mul, mul_one]; exact hx
    rw [this, AddSubgroup.relIndex_self]

include hΛ₁ hΛ₂ hR12 hidx hq0 hsq hmax₁ hmax₂ hdidx hnv hnv' in

theorem isEichlerOrder_meetOrder : QuaternionAlgebra.IsEichlerOrder (CerednikDrinfeld.meetOrder R n) (N * q) :=
  ⟨Λ₁, Submodule.conjByFiniteIdele Λ₂ n, hΛ₁, QuaternionAlgebra.IsMaximalOrder.conjByFiniteIdele hΛ₂ n,
    meetOrder_eq_inf_conj hΛ₁ hΛ₂ hR12 q hq0 v w hsq hmax₁ hmax₂ n hnv hnv',
    relIndex_meetOrder hΛ₁ hΛ₂ hR12 hidx q v w hdidx n hnv hnv'⟩

end eichler

noncomputable def placeOfPrime (q : ℕ) (hq : q.Prime) : HeightOneSpectrum (𝓞 ℚ) :=
  ⟨Ideal.span {(q : 𝓞 ℚ)}, (Nat.isMaximal_span_natCast_of_prime hq).isPrime, Nat.span_natCast_ne_bot hq.ne_zero⟩

theorem natCast_mem_placeOfPrime (q : ℕ) (hq : q.Prime) : ((q : ℕ) : 𝓞 ℚ) ∈ (placeOfPrime q hq).asIdeal :=
  Ideal.subset_span (Set.mem_singleton _)

end C8N
p2m_reactivate "P2MW.S_CerednikDrinfeld_exists_forall_finiteAdeleEvalAt_eq_one_and_mem_primeHeckeSet_and_isEichlerOrder_meetOrder_of_not_dvd.C8N"

namespace C8N

variable {a b : ℚ}

local notation "ℍ𝔸" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "ev" v => Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v

section storey

variable {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : QuaternionAlgebra.IsOrder R)

end storey
p2m_reactivate "P2MW.S_CerednikDrinfeld_exists_forall_finiteAdeleEvalAt_eq_one_and_mem_primeHeckeSet_and_isEichlerOrder_meetOrder_of_not_dvd.C8N"

end C8N
p2m_reactivate "P2MW.S_CerednikDrinfeld_exists_forall_finiteAdeleEvalAt_eq_one_and_mem_primeHeckeSet_and_isEichlerOrder_meetOrder_of_not_dvd.C8N"

open C8N in

theorem solution
    {a b : ℚ} {q' : ℕ} (hq' : q'.Prime) (hB : QuaternionAlgebra.IsDefiniteRamifiedExactlyAt a b q')
    {R : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} (hR : QuaternionAlgebra.IsEichlerOrder R N)
    (ℓ : ℕ) [Fact ℓ.Prime] (hℓq' : ℓ ≠ q') (hℓN : ¬ ℓ ∣ N) :
    ∃ s : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ,
      (∀ v : HeightOneSpectrum (𝓞 ℚ), ((ℓ : ℕ) : 𝓞 ℚ) ∉ v.asIdeal →
        Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v (s : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1) ∧
      s ∈ QuaternionAlgebra.primeHeckeSet R ℓ ∧
      QuaternionAlgebra.IsEichlerOrder (CerednikDrinfeld.meetOrder R s) (N * ℓ) := by
  have hℓ : ℓ.Prime := Fact.out
  have hℓ0 : (ℓ : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hℓ.ne_zero

  set v := placeOfPrime ℓ hℓ with hv
  have hℓv : ((ℓ : ℕ) : 𝓞 ℚ) ∈ v.asIdeal := natCast_mem_placeOfPrime ℓ hℓ
  obtain ⟨w, ⟨ha1, -, ha3, -⟩, ⟨hs1, hs2⟩, hb, hd⟩ :=
    QuaternionAlgebra.IsEichlerOrder.exists_units_localBox_atkinLehner_of_prime_of_not_dvd
      hq' hB hR ℓ hℓ hℓq' hℓN v hℓv
  have hAL : LocalAL R ℓ v w := ⟨ha1, hs1, ha3, hs2, hb⟩

  have hℓv' : ∀ v' : HeightOneSpectrum (𝓞 ℚ), v' ≠ v →
      algebraMap ℚ (v'.adicCompletion ℚ) ((ℓ : ℚ)⁻¹) ∈ v'.adicCompletionIntegers ℚ := by
    intro v' hne
    refine Nat.inv_natCast_mem_adicCompletionIntegers_of_not_mem_placesOf hℓ.ne_zero fun hmem => hne ?_
    rw [Nat.mem_placesOf_iff hℓ.ne_zero] at hmem
    exact Nat.HeightOneSpectrum.eq_of_natCast_prime_mem hℓ hmem hℓv

  obtain ⟨s, hsv, hsv'⟩ := exists_idele v w

  obtain ⟨Λ₁, Λ₂, hΛ₁, hΛ₂, hR12, hidx⟩ := hR
  have hRo : QuaternionAlgebra.IsOrder R := isOrder_R hΛ₁ hΛ₂ hR12
  have hRE : QuaternionAlgebra.IsEichlerOrder R N := ⟨Λ₁, Λ₂, hΛ₁, hΛ₂, hR12, hidx⟩
  have hle₁ : R ≤ Λ₁ := by rw [hR12]; exact inf_le_left
  have hle₂ : R ≤ Λ₂ := by rw [hR12]; exact inf_le_right
  have hmax₁ := QuaternionAlgebra.IsEichlerOrder.localBox_eq_localBox_of_isMaximalOrder_of_le_of_not_dvd
    hq' hB hRE ℓ hℓ hℓq' hℓN v hℓv hΛ₁ hle₁
  have hmax₂ := QuaternionAlgebra.IsEichlerOrder.localBox_eq_localBox_of_isMaximalOrder_of_le_of_not_dvd
    hq' hB hRE ℓ hℓ hℓq' hℓN v hℓv hΛ₂ hle₂
  refine ⟨s, ?_, ?_, ?_⟩
  · intro v₀ hv₀
    refine hsv' v₀ fun h => hv₀ ?_
    rw [h]; exact hℓv
  · exact mem_primeHeckeSet hRo ℓ v w hAL hℓv' s hsv hsv'
  · exact isEichlerOrder_meetOrder hΛ₁ hΛ₂ hR12 hidx ℓ hℓ0 v w hb hmax₁ hmax₂ hd s hsv hsv'
