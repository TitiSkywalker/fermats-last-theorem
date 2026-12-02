import Mathlib
import Definitions.Def_QuaternionAlgebra_EichlerOrder
import Definitions.Def_QuaternionAlgebra_ClassSetHecke
import Definitions.Def_CerednikDrinfeld_ClassSetGraph
import Definitions.Def_Submodule_FiniteAdeleBox
import Definitions.Def_Submodule_LocalBox
import Theorems.Thm_QuaternionAlgebra_IsMaximalOrder_localBoxUnits_and_exists_eq_mul_diagonal_mul_of_relIndex_inf_conjByFiniteIdele_eq
import Theorems.Thm_Submodule_mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox
import Theorems.Thm_Submodule_localBox_inf
import Theorems.Thm_Submodule_finiteAdeleBox_ofFiniteIdele
import Theorems.Thm_Submodule_mem_localBox_conjByFiniteIdele_iff
import Theorems.Thm_QuaternionAlgebra_IsOrder_conjByFiniteIdele
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_LevelU_not_le_of_mem_levelHeckeUSet
attribute [-instance] IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-simp] QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false
open scoped Quaternion TensorProduct NumberField Pointwise
open QuaternionAlgebra CerednikDrinfeld IsDedekindDomain

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace Nat
p2m_export "Nat" "Primes exists_eq_succ_of_ne_zero prime_iff cast_ne_zero prime_dvd_prime_iff_eq Coprime Prime prime_iff_prime_int isCoprime_iff_coprime eq_zero_or_pos cast_zero castRingHom all zero"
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

end Nat

set_option autoImplicit false

open scoped TensorProduct Quaternion Pointwise
open IsDedekindDomain NumberField

namespace HeckeLocal

variable {a b : ℚ}

local notation "𝔸f" => FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "ℍ𝔸" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ

def boxGen (Λ : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ𝔸 :=
  {x | ∃ z ∈ Λ, ∃ c : FiniteAdeleRing (𝓞 ℚ) ℚ,
      (∀ v : HeightOneSpectrum (𝓞 ℚ), c v ∈ v.adicCompletionIntegers ℚ) ∧ x = z ⊗ₜ[ℚ] c}

theorem box_eq_span (Λ : Submodule ℤ ℍ[ℚ, a, b]) :
    Submodule.finiteAdeleBox Λ = (Submodule.span ℤ (boxGen Λ)).toAddSubgroup := by
  rw [Submodule.span_int_eq_addSubgroupClosure]; rfl

theorem mem_box_iff {Λ : Submodule ℤ ℍ[ℚ, a, b]} {x : ℍ𝔸} :
    x ∈ Submodule.finiteAdeleBox Λ ↔ x ∈ Submodule.span ℤ (boxGen Λ) := by
  rw [box_eq_span]; rfl

theorem one_mem_box {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) :
    (1 : ℍ𝔸) ∈ Submodule.finiteAdeleBox Λ := by
  unfold Submodule.finiteAdeleBox
  refine AddSubgroup.subset_closure ⟨1, hΛ.one_mem, 1, fun v => ?_, ?_⟩
  · have e : (1 : FiniteAdeleRing (𝓞 ℚ) ℚ) v = 1 := rfl
    rw [e]; exact one_mem _
  · rfl

theorem box_mono {Λ Λ' : Submodule ℤ ℍ[ℚ, a, b]} (h : Λ ≤ Λ') :
    Submodule.finiteAdeleBox Λ ≤ Submodule.finiteAdeleBox Λ' := by
  unfold Submodule.finiteAdeleBox
  refine AddSubgroup.closure_mono ?_
  rintro x ⟨z, hz, c, hc, rfl⟩
  exact ⟨z, h hz, c, hc, rfl⟩

def localBoxGen (Λ : Submodule ℤ ℍ[ℚ, a, b]) (v : HeightOneSpectrum (𝓞 ℚ)) : Set (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) :=
  {x | ∃ z ∈ Λ, ∃ c : v.adicCompletion ℚ, c ∈ v.adicCompletionIntegers ℚ ∧ x = z ⊗ₜ[ℚ] c}

theorem mem_localBox_iff_span {Λ : Submodule ℤ ℍ[ℚ, a, b]} {v : HeightOneSpectrum (𝓞 ℚ)} {x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ} :
    x ∈ Submodule.localBox Λ v ↔ x ∈ Submodule.span ℤ (localBoxGen Λ v) := by
  have : Submodule.localBox Λ v = (Submodule.span ℤ (localBoxGen Λ v)).toAddSubgroup := by
    rw [Submodule.span_int_eq_addSubgroupClosure]; rfl
  rw [this]; rfl

theorem finiteAdeleEvalAt_mem_localBox {Λ : Submodule ℤ ℍ[ℚ, a, b]} (v : HeightOneSpectrum (𝓞 ℚ))
    {x : ℍ𝔸} (hx : x ∈ Submodule.finiteAdeleBox Λ) :
    Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v x ∈ Submodule.localBox Λ v := by
  rw [mem_box_iff] at hx
  rw [mem_localBox_iff_span]
  induction hx using Submodule.span_induction with
  | mem x hx' =>
    obtain ⟨z, hz, c, hc, rfl⟩ := hx'
    refine Submodule.subset_span ⟨z, hz, c v, hc v, ?_⟩
    simp [Submodule.finiteAdeleEvalAt, Submodule.finiteAdeleEvalAlgHom_apply]
  | zero => rw [map_zero]; exact zero_mem _
  | add x₁ x₂ _ _ h₁ h₂ => rw [map_add]; exact add_mem h₁ h₂
  | smul m x₁ _ h₁ => rw [map_zsmul]; exact Submodule.smul_mem _ _ h₁

theorem tmul_one_mul_mem_localBox {Λ : Submodule ℤ ℍ[ℚ, a, b]} (v : HeightOneSpectrum (𝓞 ℚ))
    {c : v.adicCompletion ℚ} (hc : c ∈ v.adicCompletionIntegers ℚ)
    {x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ} (hx : x ∈ Submodule.localBox Λ v) :
    ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] c) * x ∈ Submodule.localBox Λ v := by
  rw [mem_localBox_iff_span] at hx ⊢
  induction hx using Submodule.span_induction with
  | mem x hx' =>
    obtain ⟨z, hz, c', hc', rfl⟩ := hx'
    refine Submodule.subset_span ⟨z, hz, c * c', mul_mem hc hc', ?_⟩
    rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul]
  | zero => rw [mul_zero]; exact zero_mem _
  | add x₁ x₂ _ _ h₁ h₂ => rw [mul_add]; exact add_mem h₁ h₂
  | smul m x₁ _ h₁ => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ h₁

theorem map_finiteAdeleEvalAt_mem_localBoxUnits_of_mem_primeHeckeSet {Λ : Submodule ℤ ℍ[ℚ, a, b]}
    (ℓ : ℕ) {h : (ℍ𝔸)ˣ} (hh : h ∈ QuaternionAlgebra.primeHeckeSet Λ ℓ)
    (v : HeightOneSpectrum (𝓞 ℚ)) (hℓv : algebraMap ℚ (v.adicCompletion ℚ) ((ℓ : ℚ)⁻¹) ∈ v.adicCompletionIntegers ℚ) :
    Units.map (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v).toRingHom.toMonoidHom h ∈ Submodule.localBoxUnits Λ v := by
  obtain ⟨h1, h2, -, h4⟩ := hh
  rcases Nat.eq_zero_or_pos ℓ with rfl | hℓpos
  · exfalso; apply h4
    rw [Nat.cast_zero, inv_zero, zero_smul]; exact zero_mem _
  have hℓ0 : (ℓ : ℚ) ≠ 0 := by exact_mod_cast hℓpos.ne'
  rw [Submodule.mem_localBoxUnits_iff]
  refine ⟨finiteAdeleEvalAt_mem_localBox v h1, ?_⟩

  set f := Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v with hf
  have e1 : (((Units.map f.toRingHom.toMonoidHom h)⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)
      = f ((h⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) := Units.coe_map_inv _ _
  have e2 : f ((h⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) =
      ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] algebraMap ℚ (v.adicCompletion ℚ) ((ℓ : ℚ)⁻¹)) * f ((ℓ : ℚ) • ((h⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸)) := by
    rw [map_smul, ← Algebra.TensorProduct.algebraMap_apply', ← Algebra.smul_def, smul_smul, inv_mul_cancel₀ hℓ0, one_smul]
  show (((Units.map f.toRingHom.toMonoidHom h)⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) ∈ _
  rw [e1, e2]
  exact tmul_one_mul_mem_localBox v hℓv (finiteAdeleEvalAt_mem_localBox v h2)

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

theorem tmul_one_mem_localBox {Λ : Submodule ℤ ℍ[ℚ, a, b]} {z : ℍ[ℚ, a, b]} (hz : z ∈ Λ) (v : HeightOneSpectrum (𝓞 ℚ)) :
    z ⊗ₜ[ℚ] (1 : v.adicCompletion ℚ) ∈ Submodule.localBox Λ v := by
  rw [mem_localBox_iff_span]
  exact Submodule.subset_span ⟨z, hz, 1, one_mem _, rfl⟩

end HeckeLocal

noncomputable section

namespace LevelU4

scoped macro "fsr" : tactic => `(tactic| first | (ring; done) | (field_simp; done) | (field_simp; ring; done) | (simp; done) | (simp; ring; done))

theorem natCast_ne_zero_adicCompletion {p : ℕ} (hp : p ≠ 0) (v : HeightOneSpectrum (𝓞 ℚ)) :
    ((p : ℕ) : v.adicCompletion ℚ) ≠ 0 := by
  rw [← map_natCast (algebraMap ℚ (v.adicCompletion ℚ))]
  exact (map_ne_zero _).mpr (Nat.cast_ne_zero.mpr hp)

namespace L2Lift
end L2Lift

section Mat

variable (v : HeightOneSpectrum (𝓞 ℚ))

local notation "K" => v.adicCompletion ℚ
local notation "O" => v.adicCompletionIntegers ℚ
local notation "M2" => Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)

def IsInt (M : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) : Prop :=
  ∀ i j, M i j ∈ v.adicCompletionIntegers ℚ

variable {v}

theorem mat_eq {a₁ a₂ a₃ a₄ b₁ b₂ b₃ b₄ : K} (h₁ : a₁ = b₁) (h₂ : a₂ = b₂) (h₃ : a₃ = b₃) (h₄ : a₄ = b₄) :
    (!![a₁, a₂; a₃, a₄] : M2) = !![b₁, b₂; b₃, b₄] := by
  rw [h₁, h₂, h₃, h₄]

theorem IsInt.mul {A B : M2} (hA : IsInt v A) (hB : IsInt v B) : IsInt v (A * B) := by
  intro i j
  rw [Matrix.mul_apply, Fin.sum_univ_two]
  exact add_mem (mul_mem (hA i 0) (hB 0 j)) (mul_mem (hA i 1) (hB 1 j))

theorem isInt_of_entries {a b c d : K} (ha : a ∈ O) (hb : b ∈ O) (hc : c ∈ O) (hd : d ∈ O) :
    IsInt v !![a, b; c, d] := by
  intro i j
  fin_cases i <;> fin_cases j <;> simpa

def S (c : v.adicCompletion ℚ) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := !![c, 0; 0, c]

theorem S_comm (c : K) (Y : M2) : S (v := v) c * Y = Y * S c := by
  unfold S
  rw [Matrix.eta_fin_two Y, Matrix.mul_fin_two, Matrix.mul_fin_two]
  exact mat_eq (by ring) (by ring) (by ring) (by ring)

theorem isInt_conj_iff {u ui : M2} (hu : IsInt v u) (hui : IsInt v ui) (h1 : u * ui = 1) (Y : M2) :
    IsInt v (ui * Y * u) ↔ IsInt v Y := by
  constructor
  · intro h
    have e : Y = u * (ui * Y * u) * ui := by
      rw [← mul_assoc, ← mul_assoc, h1, one_mul, mul_assoc, h1, mul_one]
    rw [e]
    exact (hu.mul h).mul hui
  · intro h
    exact (hui.mul h).mul hu

theorem inv_unique {k ki kI : M2} (hki : ki * k = 1) (hkI : k * kI = 1) : ki = kI := by
  calc ki = ki * (k * kI) := by rw [hkI, mul_one]
    _ = kI := by rw [← mul_assoc, hki, one_mul]

variable {p : ℕ}

theorem diag_eq (c d : K) : Matrix.diagonal ![c, d] = !![c, 0; 0, d] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem diag_inv (p : K) (hp : p ≠ 0) :
    Matrix.diagonal ![(1 : K), p] * Matrix.diagonal ![(1 : K), p⁻¹] = 1 := by
  rw [diag_eq, diag_eq, Matrix.mul_fin_two, Matrix.one_fin_two]
  exact mat_eq (by fsr) (by fsr) (by fsr) (by fsr)

end Mat

section Mat4

variable {v : HeightOneSpectrum (𝓞 ℚ)}

local notation "K" => v.adicCompletion ℚ
local notation "O" => v.adicCompletionIntegers ℚ
local notation "M2" => Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)

variable {p : ℕ}

end Mat4

section Loc

variable {a b : ℚ}

local notation "𝔸ℍ" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ

theorem localBox_mono' {Λ Λ' : Submodule ℤ ℍ[ℚ, a, b]} (h : Λ ≤ Λ') (v : HeightOneSpectrum (𝓞 ℚ)) :
    Submodule.localBox Λ v ≤ Submodule.localBox Λ' v := by
  unfold Submodule.localBox
  refine AddSubgroup.closure_mono ?_
  rintro x ⟨z, hz, c, hc, rfl⟩
  exact ⟨z, h hz, c, hc, rfl⟩

theorem mem_conjByFiniteIdele_iff' (Λ : Submodule ℤ ℍ[ℚ, a, b]) (g : (𝔸ℍ)ˣ) (z : ℍ[ℚ, a, b]) :
    z ∈ Submodule.conjByFiniteIdele Λ g ↔
      ((g⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ) * (z ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ)) * (g : 𝔸ℍ) ∈ Submodule.finiteAdeleBox Λ := by
  show z ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ) ∈ (Submodule.finiteAdeleBox Λ).map _ ↔ _
  rw [AddSubgroup.mem_map]
  constructor
  · rintro ⟨u, hu, h⟩
    rw [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft, AddMonoidHom.coe_mulRight] at h
    have : ((g⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ) * (z ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ)) * (g : 𝔸ℍ) = u := by
      rw [← h, ← mul_assoc, ← mul_assoc, Units.inv_mul, one_mul, mul_assoc, Units.inv_mul, mul_one]
    rw [this]; exact hu
  · intro h
    refine ⟨_, h, ?_⟩
    rw [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft, AddMonoidHom.coe_mulRight]
    show (g : 𝔸ℍ) * (((g⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ) * (z ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ)) * (g : 𝔸ℍ)) * ((g⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ) = _
    rw [← mul_assoc, ← mul_assoc, Units.mul_inv, one_mul, mul_assoc, Units.mul_inv, mul_one]

theorem mem_localBox_meetOrder_iff {R : Submodule ℤ ℍ[ℚ, a, b]} (hRo : QuaternionAlgebra.IsOrder R)
    (n : (𝔸ℍ)ˣ) (v : HeightOneSpectrum (𝓞 ℚ)) (z : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) :
    z ∈ Submodule.localBox (CerednikDrinfeld.meetOrder R n) v ↔
      z ∈ Submodule.localBox R v ∧
        Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v ((n⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ) * z *
          Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v (n : 𝔸ℍ) ∈ Submodule.localBox R v := by
  have hC : QuaternionAlgebra.IsOrder (Submodule.conjByFiniteIdele R n) := QuaternionAlgebra.IsOrder.conjByFiniteIdele R hRo n
  show z ∈ Submodule.localBox (R ⊓ Submodule.conjByFiniteIdele R n) v ↔ _
  rw [Submodule.localBox_inf R _ hRo.fg hRo.spanTop hC.fg hC.spanTop v, AddSubgroup.mem_inf,
    Submodule.mem_localBox_conjByFiniteIdele_iff R hRo.fg hRo.spanTop n v z]
  have e1 : Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v ((n⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ) *
      Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v (n : 𝔸ℍ) = 1 := by
    rw [← map_mul, Units.inv_mul, map_one]
  have e2 : Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v (n : 𝔸ℍ) *
      Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v ((n⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ) = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  refine and_congr_right fun _ => ⟨?_, ?_⟩
  · rintro ⟨y, hy, rfl⟩
    rw [show ∀ A B Y : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ, B * (A * Y * B) * A = (B * A) * Y * (B * A) from
      fun A B Y => by simp only [mul_assoc], e1, one_mul, mul_one]
    exact hy
  · intro h
    refine ⟨_, h, ?_⟩
    rw [show ∀ A B Y : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ, A * (B * Y * A) * B = (A * B) * Y * (A * B) from
      fun A B Y => by simp only [mul_assoc], e2, one_mul, mul_one]

variable {v : HeightOneSpectrum (𝓞 ℚ)} {p : ℕ}

end Loc

section Main

variable {a b : ℚ}

local notation "𝔸ℍ" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "ev" w => Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w

end Main

section MatFwd

variable {v : HeightOneSpectrum (𝓞 ℚ)}

local notation "K" => v.adicCompletion ℚ
local notation "O" => v.adicCompletionIntegers ℚ
local notation "M2" => Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)

theorem IsInt.add {A B : M2} (hA : IsInt v A) (hB : IsInt v B) : IsInt v (A + B) := by
  intro i j
  rw [Matrix.add_apply]
  exact add_mem (hA i j) (hB i j)

theorem isInt_S {c : K} (hc : c ∈ O) : IsInt v (S c) :=
  isInt_of_entries hc (zero_mem _) (zero_mem _) hc

theorem isInt_conj_of_isInt_inv_mul_diagonal {d : K} (hd : d ≠ 0)
    (G Gi : M2) (hG : IsInt v G) (hGiG : Gi * G = 1)
    (hGiD : IsInt v (Gi * Matrix.diagonal ![(1 : K), d]))
    (Y : M2) (hY : IsInt v Y)
    (hYD : IsInt v (Matrix.diagonal ![(1 : K), d⁻¹] * Y * Matrix.diagonal ![(1 : K), d])) :
    IsInt v (Gi * Y * G) := by
  set c : K := Y 1 1 with hcdef
  have hc : c ∈ O := hY 1 1

  have h10 : d⁻¹ * Y 1 0 ∈ O := by
    have := hYD 1 0
    rw [diag_eq, diag_eq, Matrix.eta_fin_two Y, Matrix.mul_fin_two, Matrix.mul_fin_two] at this
    simpa using this

  have hint : IsInt v (Matrix.diagonal ![(1 : K), d⁻¹] * (Y - S c)) := by
    rw [diag_eq, Matrix.eta_fin_two Y]
    unfold S
    rw [show (!![Y 0 0, Y 0 1; Y 1 0, Y 1 1] : M2) - !![c, 0; 0, c] = !![Y 0 0 - c, Y 0 1; Y 1 0, Y 1 1 - c] by
      ext i j; fin_cases i <;> fin_cases j <;> simp, Matrix.mul_fin_two]
    refine isInt_of_entries ?_ ?_ ?_ ?_
    · simpa using sub_mem (hY 0 0) hc
    · simpa using hY 0 1
    · simpa using h10
    · simp [hcdef]
  have hDDi : Matrix.diagonal ![(1 : K), d] * Matrix.diagonal ![(1 : K), d⁻¹] = 1 := diag_inv d hd
  have e1 : Gi * Y * G = (Gi * Matrix.diagonal ![(1 : K), d]) * (Matrix.diagonal ![(1 : K), d⁻¹] * (Y - S c)) * G +
      S c := by
    have e2 : Gi * Y * G = Gi * (Y - S c) * G + Gi * S c * G := by noncomm_ring
    have e3 : Gi * S c * G = S c := by rw [Matrix.mul_assoc, S_comm, ← Matrix.mul_assoc, hGiG, Matrix.one_mul]
    rw [e2, e3]
    congr 1
    calc Gi * (Y - S c) * G = Gi * 1 * (Y - S c) * G := by rw [Matrix.mul_one]
      _ = _ := by rw [← hDDi]; simp only [Matrix.mul_assoc]
  rw [e1]
  exact ((hGiD.mul hint).mul hG).add (isInt_S hc)

end MatFwd

section LocFwd

variable {a b : ℚ} {v : HeightOneSpectrum (𝓞 ℚ)} {p : ℕ}

theorem local_step_fwd (hp : p.Prime) {e : ℕ}
    (φ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+* Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))
    (Λv Rv : AddSubgroup (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ))
    (hΛv : ∀ z, z ∈ Λv ↔ IsInt v (φ z))
    (K₁ K₁i K₂ K₂i : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))
    (hK₁ : K₁ * K₁i = 1) (hK₁' : K₁i * K₁ = 1) (hK₂ : K₂ * K₂i = 1) (hK₂' : K₂i * K₂ = 1)
    (iK₁ : IsInt v K₁) (iK₁i : IsInt v K₁i) (iK₂ : IsInt v K₂) (iK₂i : IsInt v K₂i)
    (mv mvi : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) (hmm' : mvi * mv = 1) (hm'm : mv * mvi = 1)
    (hmv : φ mv = K₁ * Matrix.diagonal ![(1 : v.adicCompletion ℚ), ((p : ℕ) : v.adicCompletion ℚ) ^ e] * K₂)
    (hRv : ∀ z, z ∈ Rv ↔ z ∈ Λv ∧ mvi * z * mv ∈ Λv)
    (hv hvi : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) (hhh : hv * hvi = 1) (hhh' : hvi * hv = 1)
    (h1 : hv ∈ Λv) (hstep : hvi * mv ∈ Λv) :
    ∀ r ∈ Rv, hvi * r * hv ∈ Λv := by
  intro r hr
  have hp0 : ((p : ℕ) : v.adicCompletion ℚ) ≠ 0 := natCast_ne_zero_adicCompletion hp.ne_zero v
  have hpe0 : ((p : ℕ) : v.adicCompletion ℚ) ^ e ≠ 0 := pow_ne_zero _ hp0
  set D : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) :=
    Matrix.diagonal ![(1 : v.adicCompletion ℚ), ((p : ℕ) : v.adicCompletion ℚ) ^ e] with hD
  set Di : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) :=
    Matrix.diagonal ![(1 : v.adicCompletion ℚ), (((p : ℕ) : v.adicCompletion ℚ) ^ e)⁻¹] with hDi
  have hDDi : D * Di = 1 := diag_inv _ hpe0
  have hDiD : Di * D = 1 := by
    rw [hD, hDi, diag_eq, diag_eq, Matrix.mul_fin_two, Matrix.one_fin_two]
    exact mat_eq (by fsr) (by fsr) (by simp) (by fsr)
  have hHHi : φ hv * φ hvi = 1 := by rw [← map_mul, hhh, map_one]
  have hHiH : φ hvi * φ hv = 1 := by rw [← map_mul, hhh', map_one]
  have hH1 : IsInt v (φ hv) := (hΛv _).mp h1

  have hM : φ mv * (K₂i * Di * K₁i) = 1 := by
    rw [hmv]
    calc K₁ * D * K₂ * (K₂i * Di * K₁i) = K₁ * (D * (K₂ * K₂i) * Di) * K₁i := by simp only [Matrix.mul_assoc]
      _ = 1 := by rw [hK₂, Matrix.mul_one, hDDi, Matrix.mul_one, hK₁]
  have hMi : φ mvi = K₂i * Di * K₁i := by
    have h1' : φ mvi * φ mv = 1 := by rw [← map_mul, hmm', map_one]
    exact inv_unique h1' hM

  have hGiG : (φ hvi * K₁) * (K₁i * φ hv) = 1 := by
    rw [show φ hvi * K₁ * (K₁i * φ hv) = φ hvi * (K₁ * K₁i) * φ hv by simp only [Matrix.mul_assoc], hK₁,
      Matrix.mul_one, hHiH]
  have hG : IsInt v (K₁i * φ hv) := iK₁i.mul hH1
  have hGiD : IsInt v (φ hvi * K₁ * D) := by
    have hs := (hΛv _).mp hstep
    rw [map_mul, hmv] at hs
    have : φ hvi * K₁ * D = φ hvi * (K₁ * D * K₂) * K₂i := by
      rw [show φ hvi * (K₁ * D * K₂) * K₂i = φ hvi * K₁ * D * (K₂ * K₂i) by simp only [Matrix.mul_assoc], hK₂,
        Matrix.mul_one]
    rw [this]
    exact hs.mul iK₂i

  obtain ⟨hrΛ, hrm⟩ := (hRv r).mp hr
  have hY : IsInt v (K₁i * φ r * K₁) := (iK₁i.mul ((hΛv _).mp hrΛ)).mul iK₁
  have hYD : IsInt v (Di * (K₁i * φ r * K₁) * D) := by
    have h2 := (hΛv _).mp hrm
    rw [map_mul, map_mul, hMi, hmv] at h2

    have e1 : K₂i * Di * K₁i * φ r * (K₁ * D * K₂) = K₂i * (Di * (K₁i * φ r * K₁) * D) * K₂ := by
      simp only [Matrix.mul_assoc]
    rw [e1] at h2
    exact (isInt_conj_iff iK₂ iK₂i hK₂ _).mp h2
  have key := isInt_conj_of_isInt_inv_mul_diagonal hpe0 (K₁i * φ hv) (φ hvi * K₁) hG hGiG hGiD
    (K₁i * φ r * K₁) hY hYD
  rw [hΛv, map_mul, map_mul]
  have e2 : φ hvi * K₁ * (K₁i * φ r * K₁) * (K₁i * φ hv) = φ hvi * (K₁ * K₁i) * φ r * (K₁ * K₁i) * φ hv := by
    simp only [Matrix.mul_assoc]
  rw [e2, hK₁, Matrix.mul_one, Matrix.mul_one] at key
  exact key

end LocFwd

section MainL2

variable {a b : ℚ}

local notation "𝔸ℍ" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "ev" w => Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w

theorem mem_finiteAdeleBox_of_ofFiniteIdele_le {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ)
    {g g' : (𝔸ℍ)ˣ} (h : Submodule.ofFiniteIdele Λ g ≤ Submodule.ofFiniteIdele Λ g') :
    ((g'⁻¹ * g : (𝔸ℍ)ˣ) : 𝔸ℍ) ∈ Submodule.finiteAdeleBox Λ := by
  have hb := HeckeLocal.box_mono h
  rw [Submodule.finiteAdeleBox_ofFiniteIdele Λ hΛ.fg hΛ.spanTop g,
    Submodule.finiteAdeleBox_ofFiniteIdele Λ hΛ.fg hΛ.spanTop g'] at hb
  have h1 : (g : 𝔸ℍ) ∈ (Submodule.finiteAdeleBox Λ).map (AddMonoidHom.mulLeft (g : 𝔸ℍ)) :=
    ⟨1, HeckeLocal.one_mem_box hΛ, by rw [AddMonoidHom.coe_mulLeft, mul_one]⟩
  obtain ⟨w, hw, hwg⟩ := hb h1
  rw [AddMonoidHom.coe_mulLeft] at hwg
  have : ((g'⁻¹ * g : (𝔸ℍ)ˣ) : 𝔸ℍ) = w := by
    rw [Units.val_mul, ← hwg, ← mul_assoc, Units.inv_mul, one_mul]
  rw [this]; exact hw

theorem mainL2 (hab : a ≠ 0 ∧ b ≠ 0) {Λ₁ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ₁ : QuaternionAlgebra.IsMaximalOrder Λ₁)
    (N : ℕ) [NeZero N]
    (m : (𝔸ℍ)ˣ)
    (hm₁ : ((m : (𝔸ℍ)ˣ) : 𝔸ℍ) ∈ Submodule.finiteAdeleBox Λ₁)
    (hmN : ((N : ℕ) : ℚ) • ((m⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ) ∈ Submodule.finiteAdeleBox Λ₁)
    (hRN : (CerednikDrinfeld.meetOrder Λ₁ m).toAddSubgroup.relIndex Λ₁.toAddSubgroup = N)
    {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓN : ℓ ∣ N)
    {h : (𝔸ℍ)ˣ}
    (hh : h ∈ CerednikDrinfeld.levelHeckeUSet Λ₁ (CerednikDrinfeld.meetOrder Λ₁ m) ℓ)
    (x : (𝔸ℍ)ˣ) :
    ¬ Submodule.ofFiniteIdele Λ₁ (x * m) ≤ Submodule.ofFiniteIdele Λ₁ (x * h) := by
  classical
  intro hle
  have hO₁ : QuaternionAlgebra.IsOrder Λ₁ := hΛ₁.isOrder
  haveI : Fact ℓ.Prime := ⟨hℓ⟩
  obtain ⟨hhR, -, hc3⟩ := hh
  apply hc3
  have hRo : QuaternionAlgebra.IsOrder (CerednikDrinfeld.meetOrder Λ₁ m) :=
    hO₁.inf (QuaternionAlgebra.IsOrder.conjByFiniteIdele Λ₁ hO₁ m)
  have hRle : CerednikDrinfeld.meetOrder Λ₁ m ≤ Λ₁ := inf_le_left

  have hbox : ((h⁻¹ * m : (𝔸ℍ)ˣ) : 𝔸ℍ) ∈ Submodule.finiteAdeleBox Λ₁ := by
    have := mem_finiteAdeleBox_of_ofFiniteIdele_le hO₁ hle
    rwa [show (x * h)⁻¹ * (x * m) = h⁻¹ * m by group] at this
  have hboxw := (Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox Λ₁ hO₁.fg hO₁.spanTop _).mp hbox

  obtain ⟨hR1, hR2, hR3, hR4⟩ := hhR
  have hT1 : (h : 𝔸ℍ) ∈ Submodule.finiteAdeleBox Λ₁ := HeckeLocal.box_mono hRle hR1
  have hT1w := (Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox Λ₁ hO₁.fg hO₁.spanTop _).mp hT1

  intro z hz
  rw [mem_conjByFiniteIdele_iff' Λ₁ h z,
    Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox Λ₁ hO₁.fg hO₁.spanTop]
  intro w
  rw [map_mul, map_mul]
  have hzw : (ev w) (z ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ)) ∈
      Submodule.localBox (CerednikDrinfeld.meetOrder Λ₁ m) w := by
    have := HeckeLocal.tmul_one_mem_localBox hz w
    convert this using 1
    rfl
  by_cases hw : ((ℓ : ℕ) : 𝓞 ℚ) ∈ w.asIdeal
  ·
    obtain ⟨-, hframe⟩ :=
      QuaternionAlgebra.IsMaximalOrder.localBoxUnits_and_exists_eq_mul_diagonal_mul_of_relIndex_inf_conjByFiniteIdele_eq
        hab hΛ₁ N m hm₁ hmN hRN
    obtain ⟨-, φ, hφ, hΛv, k₁, k₂, hk1, hk1i, hk2, hk2i, hmv⟩ := hframe w ℓ hℓ hw hℓN
    have hstep : (ev w) ((h⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ) * (ev w) (m : 𝔸ℍ) ∈ Submodule.localBox Λ₁ w := by
      have := hboxw w
      rwa [Units.val_mul, map_mul] at this
    exact local_step_fwd hℓ φ (Submodule.localBox Λ₁ w) (Submodule.localBox (CerednikDrinfeld.meetOrder Λ₁ m) w)
      (fun z => hΛv z) (k₁ : Matrix (Fin 2) (Fin 2) (w.adicCompletion ℚ))
      ((k₁⁻¹ : GL (Fin 2) (w.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (w.adicCompletion ℚ))
      (k₂ : Matrix (Fin 2) (Fin 2) (w.adicCompletion ℚ))
      ((k₂⁻¹ : GL (Fin 2) (w.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (w.adicCompletion ℚ))
      (Units.mul_inv k₁) (Units.inv_mul k₁) (Units.mul_inv k₂) (Units.inv_mul k₂) hk1 hk1i hk2 hk2i
      ((ev w) (m : 𝔸ℍ)) ((ev w) ((m⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ)) (by rw [← map_mul, Units.inv_mul, map_one])
      (by rw [← map_mul, Units.mul_inv, map_one]) hmv
      (fun z => mem_localBox_meetOrder_iff hO₁ m w z)
      ((ev w) (h : 𝔸ℍ)) ((ev w) ((h⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ))
      (by rw [← map_mul, Units.mul_inv, map_one]) (by rw [← map_mul, Units.inv_mul, map_one])
      (hT1w w) hstep _ hzw
  ·
    have hint : algebraMap ℚ (w.adicCompletion ℚ) ((ℓ : ℚ)⁻¹) ∈ w.adicCompletionIntegers ℚ :=
      Nat.inv_natCast_mem_adicCompletionIntegers_of_not_mem_placesOf hℓ.ne_zero
        (fun hm => hw ((Nat.mem_placesOf_iff hℓ.ne_zero w).mp hm))
    have hu := HeckeLocal.map_finiteAdeleEvalAt_mem_localBoxUnits_of_mem_primeHeckeSet ℓ ⟨hR1, hR2, hR3, hR4⟩ w hint
    rw [Submodule.mem_localBoxUnits_iff] at hu
    have hinv : (ev w) ((h⁻¹ : (𝔸ℍ)ˣ) : 𝔸ℍ) ∈ Submodule.localBox (CerednikDrinfeld.meetOrder Λ₁ m) w := by
      have := hu.2
      rwa [Units.coe_map_inv] at this
    have hvR : (ev w) (h : 𝔸ℍ) ∈ Submodule.localBox (CerednikDrinfeld.meetOrder Λ₁ m) w := by
      have := hu.1
      exact this
    exact localBox_mono' hRle w
      (HeckeLocal.localBox_mul_mem hRo w (HeckeLocal.localBox_mul_mem hRo w hinv hzw) hvR)

end MainL2

end LevelU4
p2m_reactivate "P2MW.S_CerednikDrinfeld_LevelU_not_le_of_mem_levelHeckeUSet.LevelU4"

end
p2m_reactivate "P2MW.S_CerednikDrinfeld_LevelU_not_le_of_mem_levelHeckeUSet.LevelU4"

open LevelU4 in
theorem solution
    {a b : ℚ} (hab : a ≠ 0 ∧ b ≠ 0) {Λ₁ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ₁ : QuaternionAlgebra.IsMaximalOrder Λ₁)
    (N : ℕ) [NeZero N]
    (m : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (hm₁ : ((m : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
      (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)) ∈ Submodule.finiteAdeleBox Λ₁)
    (hmN : ((N : ℕ) : ℚ) • ((m⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
      (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)) ∈ Submodule.finiteAdeleBox Λ₁)
    (hRN : (CerednikDrinfeld.meetOrder Λ₁ m).toAddSubgroup.relIndex Λ₁.toAddSubgroup = N)
    {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓN : ℓ ∣ N)
    {h : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ}
    (hh : h ∈ CerednikDrinfeld.levelHeckeUSet Λ₁ (CerednikDrinfeld.meetOrder Λ₁ m) ℓ)
    (x : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    ¬ Submodule.ofFiniteIdele Λ₁ (x * m) ≤ Submodule.ofFiniteIdele Λ₁ (x * h) :=
  mainL2 hab hΛ₁ N m hm₁ hmN hRN hℓ hℓN hh x
