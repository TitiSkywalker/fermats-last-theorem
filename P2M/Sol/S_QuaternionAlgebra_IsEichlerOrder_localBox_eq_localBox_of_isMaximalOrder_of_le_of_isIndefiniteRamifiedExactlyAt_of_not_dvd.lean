module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import Definitions.Def_CerednikDrinfeld_ShimuraCurve
public import Theorems.Thm_Matrix_relIndex_inf_conj_diagonal_pow_eq
public import Theorems.Thm_QuaternionAlgebra_IsMaximalOrder_exists_localBox_iff_generalLinearGroup_conj_mem_adicCompletionIntegers
public import Theorems.Thm_QuaternionAlgebra_forall_tensorProduct_adicCompletion_isUnit_iff_forall_normForm_eq_zero
public import P2M.Sol.S_QuaternionAlgebra_forall_isUnit_iff_forall_normForm_eq_zero
public import P2M.Sol.S_QuaternionAlgebra_nonempty_algEquiv_matrix_of_normForm_eq_zero
public import P2M.Sol.S_QuaternionAlgebra_exists_ringEquiv_tensorProduct_forall_one_tmul_of_algEquiv
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_QuaternionAlgebra_IsEichlerOrder_localBox_eq_localBox_of_isMaximalOrder_of_le_of_isIndefiniteRamifiedExactlyAt_of_not_dvd
attribute [-instance] IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-simp] QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField

namespace HeckeLocal
variable {a b : ℚ}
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
end HeckeLocal

namespace C8N
namespace LocalAtQ

variable (K : Type*) [Field K]

end C8N.LocalAtQ

namespace C8N
namespace LocalAtQ

open Matrix

variable {a b : ℚ}

section Swap

variable {K : Type*} [Field K]

end Swap

section Local

variable (v : HeightOneSpectrum (𝓞 ℚ))

end Local

end C8N.LocalAtQ

namespace C8N
namespace LocalAtQ

open Matrix

variable {a b : ℚ} (v : HeightOneSpectrum (𝓞 ℚ))

end C8N.LocalAtQ

namespace C8N
namespace LocalAtQ

open Matrix

variable {a b : ℚ} (v : HeightOneSpectrum (𝓞 ℚ))

theorem natCast_notMem_of_prime_mem {P : Ideal (𝓞 ℚ)} (hP : P ≠ ⊤) (q : ℕ) (hqP : ((q : ℕ) : 𝓞 ℚ) ∈ P)
    (n : ℕ) (hn : Nat.Coprime q n) : ((n : ℕ) : 𝓞 ℚ) ∉ P := by
  intro hnP
  apply hP
  rw [Ideal.eq_top_iff_one]
  obtain ⟨u, w, huw⟩ := Nat.isCoprime_iff_coprime.mpr hn
  have : (1 : 𝓞 ℚ) = (u : 𝓞 ℚ) * (q : 𝓞 ℚ) + (w : 𝓞 ℚ) * (n : 𝓞 ℚ) := by
    have := congrArg (Int.cast : ℤ → 𝓞 ℚ) huw
    push_cast at this
    exact this.symm
  rw [this]
  exact P.add_mem (P.mul_mem_left _ hqP) (P.mul_mem_left _ hnP)

theorem inv_natCast_mem_adicCompletionIntegers (q : ℕ) (hqv : ((q : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    (n : ℕ) (hn : Nat.Coprime q n) :
    ((n : v.adicCompletion ℚ))⁻¹ ∈ v.adicCompletionIntegers ℚ := by
  have hnP := natCast_notMem_of_prime_mem v.isPrime.ne_top q hqv n hn
  have h1 : ((n : ℕ) : v.adicCompletion ℚ) = algebraMap (𝓞 ℚ) (v.adicCompletion ℚ) ((n : ℕ) : 𝓞 ℚ) := by rw [map_natCast]
  rw [HeightOneSpectrum.mem_adicCompletionIntegers, map_inv₀, h1]
  have h2 := HeightOneSpectrum.valuedAdicCompletion_eq_valuation (K := ℚ) v ((n : ℕ) : 𝓞 ℚ)
  erw [h2, (HeightOneSpectrum.valuation_eq_one_iff_notMem (K := ℚ) v).mpr hnP, inv_one]

theorem prime_natCast_ringOfIntegers {p : ℕ} (hp : p.Prime) : _root_.Prime (p : 𝓞 ℚ) := by
  have e : 𝓞 ℚ ≃+* ℤ := Rat.ringOfIntegersEquiv
  have hpZ : _root_.Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp
  have : (p : 𝓞 ℚ) = e.symm (p : ℤ) := by rw [map_natCast]
  rw [this]
  exact (MulEquiv.prime_iff (e.symm : ℤ ≃* 𝓞 ℚ)).mpr hpZ

noncomputable def placeOfPrime' (p : ℕ) (hp : p.Prime) : HeightOneSpectrum (𝓞 ℚ) :=
  ⟨Ideal.span {(p : 𝓞 ℚ)},
    (Ideal.span_singleton_prime (prime_natCast_ringOfIntegers hp).ne_zero).mpr (prime_natCast_ringOfIntegers hp), by
    rw [Ne, Ideal.span_singleton_eq_bot]; exact_mod_cast hp.ne_zero⟩

theorem natCast_mem_placeOfPrime' (p : ℕ) (hp : p.Prime) : ((p : ℕ) : 𝓞 ℚ) ∈ (placeOfPrime' p hp).asIdeal :=
  Ideal.subset_span (Set.mem_singleton _)

theorem ne_zero_and_ne_zero_of_isIndefiniteRamifiedExactlyAt {p₁ p₂ : ℕ} [Fact p₁.Prime] [Fact p₂.Prime]
    (hB : QuaternionAlgebra.IsIndefiniteRamifiedExactlyAt a b p₁ p₂) : a ≠ 0 ∧ b ≠ 0 := by
  have hdiv := (hB.2 (placeOfPrime' p₁ Fact.out)).mpr (Or.inl (natCast_mem_placeOfPrime' p₁ Fact.out))
  rw [QuaternionAlgebra.forall_tensorProduct_adicCompletion_isUnit_iff_forall_normForm_eq_zero] at hdiv
  constructor
  · intro ha0
    have h := hdiv 0 1 0 0 (by rw [ha0]; push_cast; ring)
    exact one_ne_zero h.2.1
  · intro hb0
    have h := hdiv 0 0 1 0 (by rw [hb0]; push_cast; ring)
    exact one_ne_zero h.2.2.1

theorem exists_splitting {p₁ p₂ : ℕ} [Fact p₁.Prime] [Fact p₂.Prime] (hB : QuaternionAlgebra.IsIndefiniteRamifiedExactlyAt a b p₁ p₂)
    (q : ℕ) (hq : q.Prime) (hq₁ : q ≠ p₁) (hq₂ : q ≠ p₂) (hqv : ((q : ℕ) : 𝓞 ℚ) ∈ v.asIdeal) :
    ∃ φ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+* Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ), ∀ r : v.adicCompletion ℚ, φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] r) = r • (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) := by
  haveI : CharZero (v.adicCompletion ℚ) := charZero_of_injective_algebraMap (algebraMap ℚ (v.adicCompletion ℚ)).injective

  have hp₁v : ((p₁ : ℕ) : 𝓞 ℚ) ∉ v.asIdeal :=
    natCast_notMem_of_prime_mem v.isPrime.ne_top q hqv p₁ ((Nat.coprime_primes hq Fact.out).mpr hq₁)
  have hp₂v : ((p₂ : ℕ) : 𝓞 ℚ) ∉ v.asIdeal :=
    natCast_notMem_of_prime_mem v.isPrime.ne_top q hqv p₂ ((Nat.coprime_primes hq Fact.out).mpr hq₂)

  have hnd : ¬ ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ, x ≠ 0 → IsUnit x := fun hall => by
    rcases (hB.2 v).mp hall with h | h
    · exact hp₁v h
    · exact hp₂v h
  rw [QuaternionAlgebra.forall_tensorProduct_adicCompletion_isUnit_iff_forall_normForm_eq_zero] at hnd
  push Not at hnd
  obtain ⟨x₀, x₁, x₂, x₃, h0, hx⟩ := hnd
  obtain ⟨ha0, hb0⟩ := ne_zero_and_ne_zero_of_isIndefiniteRamifiedExactlyAt (a := a) (b := b) hB
  have ha : (a : v.adicCompletion ℚ) ≠ 0 := by exact_mod_cast ha0
  have hb : (b : v.adicCompletion ℚ) ≠ 0 := by exact_mod_cast hb0
  have hx' : ¬ (x₀ = 0 ∧ x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0) := fun h => hx h.1 h.2.1 h.2.2.1 h.2.2.2
  obtain ⟨ψ⟩ := QuaternionAlgebra.nonempty_algEquiv_matrix_of_normForm_eq_zero (v.adicCompletion ℚ) two_ne_zero (a : v.adicCompletion ℚ) (b : v.adicCompletion ℚ)
    ha hb x₀ x₁ x₂ x₃ hx' h0
  obtain ⟨φ, hφ, -⟩ := QuaternionAlgebra.exists_ringEquiv_tensorProduct_forall_one_tmul_of_algEquiv
    (R := ℚ) (S := v.adicCompletion ℚ) (c₁ := a) (c₂ := (0 : ℚ)) (c₃ := b) (d₁ := (a : v.adicCompletion ℚ)) (d₂ := (0 : v.adicCompletion ℚ)) (d₃ := (b : v.adicCompletion ℚ))
    (eq_ratCast _ a) (by simp) (eq_ratCast _ b) ψ
  exact ⟨φ, hφ⟩

end C8N.LocalAtQ

namespace C8N
namespace LocalAtQ

open Matrix

variable {a b : ℚ} (v : HeightOneSpectrum (𝓞 ℚ))

theorem nsmul_mem_of_relIndex_eq {R Λ₁ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}
    (hN : R.toAddSubgroup.relIndex Λ₁.toAddSubgroup = N) {z : ℍ[ℚ, a, b]} (hz : z ∈ Λ₁) :
    N • z ∈ R := by
  have hcard : Nat.card (Λ₁.toAddSubgroup ⧸ R.toAddSubgroup.addSubgroupOf Λ₁.toAddSubgroup) = N := by
    rw [← AddSubgroup.index_eq_card]; exact hN
  have h0 : N • (QuotientAddGroup.mk (⟨z, hz⟩ : Λ₁.toAddSubgroup) :
      Λ₁.toAddSubgroup ⧸ R.toAddSubgroup.addSubgroupOf Λ₁.toAddSubgroup) = 0 := by
    rw [← hcard]; exact card_nsmul_eq_zero'
  rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_addSubgroupOf] at h0
  exact h0

theorem localBox_eq_of_relIndex_eq {R Λ₁ : Submodule ℤ ℍ[ℚ, a, b]} (hle : R ≤ Λ₁) {N : ℕ} (hN0 : N ≠ 0)
    (hN : R.toAddSubgroup.relIndex Λ₁.toAddSubgroup = N) (hNv : ((N : v.adicCompletion ℚ))⁻¹ ∈ v.adicCompletionIntegers ℚ) :
    Submodule.localBox R v = Submodule.localBox Λ₁ v := by
  refine le_antisymm (HeckeLocal.localBox_mono hle v) ?_
  intro x hx
  rw [HeckeLocal.mem_localBox_iff_span] at hx
  induction hx using Submodule.span_induction with
  | mem x hx' =>
    obtain ⟨z, hz, c, hc, rfl⟩ := hx'
    have hNK : ((N : v.adicCompletion ℚ)) ≠ 0 := by
      rw [← map_natCast (algebraMap ℚ (v.adicCompletion ℚ))]
      exact (map_ne_zero _).mpr (by exact_mod_cast hN0)

    have key : z ⊗ₜ[ℚ] c = ((N : ℤ) • z) ⊗ₜ[ℚ] (((N : v.adicCompletion ℚ))⁻¹ * c) := by
      rw [TensorProduct.smul_tmul, zsmul_eq_mul, Int.cast_natCast, ← mul_assoc, mul_inv_cancel₀ hNK, one_mul]
    rw [key]
    refine AddSubgroup.subset_closure ⟨(N : ℤ) • z, ?_, ((N : v.adicCompletion ℚ))⁻¹ * c, mul_mem hNv hc, rfl⟩
    rw [natCast_zsmul]
    exact nsmul_mem_of_relIndex_eq hN hz
  | zero => exact zero_mem _
  | add x y _ _ hx hy => exact add_mem hx hy
  | smul m x _ hx => exact zsmul_mem hx m

end C8N.LocalAtQ

namespace C8N
namespace LocalAtQ

open Matrix

variable {a b : ℚ} (v : HeightOneSpectrum (𝓞 ℚ))

section ScaledConj
variable {K : Type*} [Field K]
theorem scaled_conj_eq (e : K) (he0 : e ≠ 0) (gm gi Y : Matrix (Fin 2) (Fin 2) K) :
    (e • gi) * Y * (e⁻¹ • gm) = gi * Y * gm := by
  rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, mul_inv_cancel₀ he0, one_smul]
theorem scaled_conj_eq' (e : K) (he0 : e ≠ 0) (gm gi Y : Matrix (Fin 2) (Fin 2) K) :
    (e⁻¹ • gm) * Y * (e • gi) = gm * Y * gi := by
  rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, inv_mul_cancel₀ he0, one_smul]
end ScaledConj

section LocalMax

theorem mul_apply_mem_of_forall_mem {σ : Type*} [SetLike σ (v.adicCompletion ℚ)] [SubringClass σ (v.adicCompletion ℚ)] (O : σ)
    (A B : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) (hA : ∀ i j, A i j ∈ O) (hB : ∀ i j, B i j ∈ O) (i j : Fin 2) : (A * B) i j ∈ O := by
  rw [Matrix.mul_apply]
  exact sum_mem fun k _ => mul_mem (hA i k) (hB k j)

theorem inv_mul_single_mul_apply (g gi : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) (k i₀ i j₀ : Fin 2) :
    (gi * Matrix.single k i₀ (1 : v.adicCompletion ℚ) * g) i j₀ = gi i k * g i₀ j₀ := by
  rw [Matrix.mul_apply, Fin.sum_univ_two, Matrix.mul_apply, Matrix.mul_apply, Fin.sum_univ_two, Fin.sum_univ_two]
  fin_cases k <;> fin_cases i₀ <;> simp

theorem forall_conj_mem_of_forall_inv_conj_mem (g : GL (Fin 2) (v.adicCompletion ℚ))
    (hg : ∀ Y : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ), (∀ i j, Y i j ∈ v.adicCompletionIntegers ℚ) →
      ∀ i j, (((g⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) * Y * (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))) i j ∈ v.adicCompletionIntegers ℚ) :
    ∀ Y : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ), (∀ i j, Y i j ∈ v.adicCompletionIntegers ℚ) →
      ∀ i j, ((g : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) * Y * ((g⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))) i j ∈ v.adicCompletionIntegers ℚ := by
  set gm : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) with hgm
  set gi : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := ((g⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) with hgi
  have hmi : gm * gi = 1 := by
    rw [hgm, hgi, ← Matrix.GeneralLinearGroup.coe_mul, mul_inv_cancel, Matrix.GeneralLinearGroup.coe_one]
  have him : gi * gm = 1 := by
    rw [hgm, hgi, ← Matrix.GeneralLinearGroup.coe_mul, inv_mul_cancel, Matrix.GeneralLinearGroup.coe_one]

  obtain ⟨p, -, hp⟩ := Finset.exists_max_image (Finset.univ : Finset (Fin 2 × Fin 2))
    (fun p => Valued.v (gm p.1 p.2)) ⟨(0, 0), Finset.mem_univ _⟩
  set e : v.adicCompletion ℚ := gm p.1 p.2 with he
  have he0 : e ≠ 0 := by
    intro he0
    have hall : ∀ i j, gm i j = 0 := by
      intro i j
      have hle := hp (i, j) (Finset.mem_univ _)
      rw [he0, map_zero, le_zero_iff, map_eq_zero] at hle
      exact hle
    have hg0 : gm = 0 := by ext i j : 1; exact hall i j
    have : (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) = 0 := by rw [← hmi, hg0, zero_mul]
    exact one_ne_zero this

  set g₀ : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := e⁻¹ • gm with hg₀
  set g₀i : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := e • gi with hg₀i
  have hg₀int : ∀ i j, g₀ i j ∈ v.adicCompletionIntegers ℚ := by
    intro i j
    rw [hg₀, Matrix.smul_apply, smul_eq_mul, HeightOneSpectrum.mem_adicCompletionIntegers, map_mul, map_inv₀,
      inv_mul_le_iff₀ ((Valuation.pos_iff _).mpr he0), mul_one]
    exact hp (i, j) (Finset.mem_univ _)
  have hg₀p : g₀ p.1 p.2 = 1 := by
    rw [hg₀, Matrix.smul_apply, smul_eq_mul, ← he, inv_mul_cancel₀ he0]
  have hconj : ∀ Y : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ), g₀i * Y * g₀ = gi * Y * gm := fun Y =>
    scaled_conj_eq e he0 gm gi Y

  have hg₀iint : ∀ i k, g₀i i k ∈ v.adicCompletionIntegers ℚ := by
    intro i k
    have hY : ∀ i' j', (Matrix.single k p.1 (1 : v.adicCompletion ℚ)) i' j' ∈ v.adicCompletionIntegers ℚ := by
      intro i' j'
      by_cases h : k = i' ∧ p.1 = j'
      · obtain ⟨rfl, rfl⟩ := h
        rw [Matrix.single_apply_same]; exact one_mem _
      · rw [Matrix.single_apply_of_ne (h := h)]; exact zero_mem _
    have h1 := hg (Matrix.single k p.1 (1 : v.adicCompletion ℚ)) hY i p.2
    rw [← hconj, inv_mul_single_mul_apply, hg₀p, mul_one] at h1
    exact h1

  intro Y hY i j
  have hconj' : gm * Y * gi = g₀ * Y * g₀i := (scaled_conj_eq' e he0 gm gi Y).symm
  rw [hconj']
  exact mul_apply_mem_of_forall_mem v (v.adicCompletionIntegers ℚ) _ _
    (mul_apply_mem_of_forall_mem v (v.adicCompletionIntegers ℚ) _ _ hg₀int hY) hg₀iint i j

end LocalMax

end C8N.LocalAtQ

namespace C8N
namespace LocalAtQ

open Matrix

variable {a b : ℚ} (v : HeightOneSpectrum (𝓞 ℚ))

theorem localBox_eq_of_isMaximalOrder_of_le {p₁ p₂ : ℕ} [Fact p₁.Prime] [Fact p₂.Prime]
    (hB : QuaternionAlgebra.IsIndefiniteRamifiedExactlyAt a b p₁ p₂)
    {R : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} (hR : QuaternionAlgebra.IsEichlerOrder R N)
    (q : ℕ) (hq : q.Prime) (hq₁ : q ≠ p₁) (hq₂ : q ≠ p₂) (hqN : ¬ q ∣ N) (hqv : ((q : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    {Λ₂ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ₂ : QuaternionAlgebra.IsMaximalOrder Λ₂) (hle₂ : R ≤ Λ₂) :
    Submodule.localBox Λ₂ v = Submodule.localBox R v := by
  obtain ⟨φ, hφ⟩ := exists_splitting v hB q hq hq₁ hq₂ hqv
  obtain ⟨Λ₁, hΛ₁, hle, hN⟩ := hR.exists_le_isMaximalOrder
  have hN0 : N ≠ 0 := by rintro rfl; exact hqN (dvd_zero q)
  have hNv : ((N : v.adicCompletion ℚ))⁻¹ ∈ v.adicCompletionIntegers ℚ :=
    inv_natCast_mem_adicCompletionIntegers v q hqv N ((Nat.Prime.coprime_iff_not_dvd hq).mpr hqN)
  have hbox : Submodule.localBox R v = Submodule.localBox Λ₁ v := localBox_eq_of_relIndex_eq v hle hN0 hN hNv
  obtain ⟨h₁, hh₁⟩ := hΛ₁.exists_localBox_iff_generalLinearGroup_conj_mem_adicCompletionIntegers v φ hφ
  obtain ⟨h₂, hh₂⟩ := hΛ₂.exists_localBox_iff_generalLinearGroup_conj_mem_adicCompletionIntegers v φ hφ
  have hsub : Submodule.localBox R v ≤ Submodule.localBox Λ₂ v := HeckeLocal.localBox_mono hle₂ v
  refine le_antisymm ?_ hsub

  set hm₁ : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := (h₁ : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) with e1
  set hi₁ : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := ((h₁⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) with e2
  set hm₂ : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := (h₂ : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) with e3
  set hi₂ : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := ((h₂⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) with e4
  have hmi₁ : hm₁ * hi₁ = 1 := by
    rw [e1, e2, ← Matrix.GeneralLinearGroup.coe_mul, mul_inv_cancel, Matrix.GeneralLinearGroup.coe_one]
  have him₁ : hi₁ * hm₁ = 1 := by
    rw [e1, e2, ← Matrix.GeneralLinearGroup.coe_mul, inv_mul_cancel, Matrix.GeneralLinearGroup.coe_one]
  have hmi₂ : hm₂ * hi₂ = 1 := by
    rw [e3, e4, ← Matrix.GeneralLinearGroup.coe_mul, mul_inv_cancel, Matrix.GeneralLinearGroup.coe_one]
  have him₂ : hi₂ * hm₂ = 1 := by
    rw [e3, e4, ← Matrix.GeneralLinearGroup.coe_mul, inv_mul_cancel, Matrix.GeneralLinearGroup.coe_one]
  let g : GL (Fin 2) (v.adicCompletion ℚ) := h₁⁻¹ * h₂
  have hg : ((g : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) = hi₁ * hm₂ := by
    show (((h₁⁻¹ * h₂ : GL (Fin 2) (v.adicCompletion ℚ))) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) = _; rw [Matrix.GeneralLinearGroup.coe_mul]
  have hgi : ((g⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) = hi₂ * hm₁ := by
    show ((((h₁⁻¹ * h₂)⁻¹ : GL (Fin 2) (v.adicCompletion ℚ))) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) = _
    rw [_root_.mul_inv_rev, inv_inv, Matrix.GeneralLinearGroup.coe_mul]

  have hcore : ∀ Y : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ), (∀ i j, Y i j ∈ v.adicCompletionIntegers ℚ) →
      ∀ i j, (((g⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) * Y * (g : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))) i j ∈ v.adicCompletionIntegers ℚ := by
    intro Y hY

    have hx : φ.symm (hm₁ * Y * hi₁) ∈ Submodule.localBox Λ₂ v := by
      apply hsub
      rw [hbox, hh₁, RingEquiv.apply_symm_apply]
      intro i j
      rw [show hi₁ * (hm₁ * Y * hi₁) * hm₁ = (hi₁ * hm₁) * Y * (hi₁ * hm₁) by simp only [mul_assoc], him₁, one_mul, mul_one]
      exact hY i j
    rw [hh₂, RingEquiv.apply_symm_apply] at hx
    intro i j
    rw [hgi, hg, show hi₂ * hm₁ * Y * (hi₁ * hm₂) = hi₂ * (hm₁ * Y * hi₁) * hm₂ by simp only [mul_assoc]]
    exact hx i j
  have hconv := forall_conj_mem_of_forall_inv_conj_mem v g hcore

  intro x hx
  rw [hbox, hh₁]
  rw [hh₂] at hx
  intro i j
  have h1 := hconv (hi₂ * φ x * hm₂) hx i j
  rw [hg, hgi, show hi₁ * hm₂ * (hi₂ * φ x * hm₂) * (hi₂ * hm₁) = hi₁ * (hm₂ * hi₂) * φ x * (hm₂ * hi₂) * hm₁ by
    simp only [mul_assoc], hmi₂, mul_one, mul_one] at h1
  exact h1

end C8N.LocalAtQ

theorem solution
    {a b : ℚ} {q q' : ℕ} [Fact q.Prime] [Fact q'.Prime] (hB : QuaternionAlgebra.IsIndefiniteRamifiedExactlyAt a b q q')
    {R : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} (hR : QuaternionAlgebra.IsEichlerOrder R N)
    (ℓ : ℕ) (hℓ : ℓ.Prime) (hℓq : ℓ ≠ q) (hℓq' : ℓ ≠ q') (hℓN : ¬ ℓ ∣ N)
    (v : HeightOneSpectrum (𝓞 ℚ)) (hℓv : ((ℓ : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    {Λ₂ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ₂ : QuaternionAlgebra.IsMaximalOrder Λ₂) (hle₂ : R ≤ Λ₂) :
    Submodule.localBox Λ₂ v = Submodule.localBox R v :=
  C8N.LocalAtQ.localBox_eq_of_isMaximalOrder_of_le v hB hR ℓ hℓ hℓq hℓq' hℓN hℓv hΛ₂ hle₂
