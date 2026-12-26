module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_ClassSetHecke
public import Definitions.Def_Submodule_LocalBox
public import Definitions.Def_CerednikDrinfeld_ClassSetGraph
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import Theorems.Thm_Submodule_finiteAdeleBox_conjByFiniteIdele
public import Theorems.Thm_Submodule_exists_units_finiteAdeleEvalAt_eq
public import Theorems.Thm_QuaternionAlgebra_IsOrder_conjByFiniteIdele
public import Theorems.Thm_QuaternionAlgebra_IsOrder_finite_setOf_exists_mem_quotientMk_eq_of_subset_primeHeckeSet
public import Theorems.Thm_Submodule_mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox
public import Theorems.Thm_QuaternionAlgebra_IsOrder_mem_finiteIdeleStabilizer_iff_forall_map_finiteAdeleEvalAt_mem_localBoxUnits
public import Theorems.Thm_Submodule_mem_localBox_conjByFiniteIdele_iff
public import Theorems.Thm_QuaternionAlgebra_IsOrder_exists_basis_span_eq
public import Theorems.Thm_QuaternionAlgebra_IsEichlerOrder_localBox_eq_localBox_of_isMaximalOrder_of_le_of_not_dvd
public import Theorems.Thm_Submodule_localBox_inf
public import Theorems.Thm_Submodule_ofFiniteIdele_eq_ofFiniteIdele_iff
public import Theorems.Thm_Submodule_ofFiniteIdele_diagonal_mul
public import Theorems.Thm_Submodule_mem_localBox_ofFiniteIdele_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_QuaternionAlgebra_exists_eq_finiteIdeleDiagonal_mul_mul_of_forall_classSet_eq_empty_or_eq_univ
attribute [-instance] IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-simp] QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace Nat
p2m_export "Nat" "prime_iff Coprime choose Prime prime_iff_prime_int isCoprime_iff_coprime eq_zero_or_pos cast_zero castRingHom all zero"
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
    simp [Submodule.finiteAdeleEvalAlgHom_apply]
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

end HeckeLocal

noncomputable section

namespace Ws47
namespace OrbitFactor

open QuaternionAlgebra CerednikDrinfeld

variable {a b : ℚ}

local notation "𝔸ℍ" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "ev" w => Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w

section InsertAt

open Classical in

def localFamily (v : HeightOneSpectrum (𝓞 ℚ)) (g : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) :
    ∀ w : HeightOneSpectrum (𝓞 ℚ), (ℍ[ℚ, a, b] ⊗[ℚ] w.adicCompletion ℚ)ˣ :=
  fun w => if h : w = v then cast (congrArg (fun u => (ℍ[ℚ, a, b] ⊗[ℚ] u.adicCompletion ℚ)ˣ) h.symm) g else 1

theorem localFamily_self (v : HeightOneSpectrum (𝓞 ℚ)) (g : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : localFamily v g v = g := by
  unfold localFamily; rw [dif_pos rfl]; rfl

def insertAt (v : HeightOneSpectrum (𝓞 ℚ)) (g : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : (𝔸ℍ)ˣ :=
  Classical.choose (Submodule.exists_units_finiteAdeleEvalAt_eq {v} (localFamily v g))

theorem finiteAdeleEvalAt_insertAt_self (v : HeightOneSpectrum (𝓞 ℚ)) (g : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) :
    (ev v) ((insertAt v g : (𝔸ℍ)ˣ) : 𝔸ℍ) = (g : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)) := by
  have h := (Classical.choose_spec (Submodule.exists_units_finiteAdeleEvalAt_eq {v} (localFamily v g))).1 v
    (Finset.mem_singleton_self v)
  rw [localFamily_self] at h
  exact h

theorem finiteAdeleEvalAt_insertAt_of_ne (v : HeightOneSpectrum (𝓞 ℚ)) (g : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ)
    {w : HeightOneSpectrum (𝓞 ℚ)} (hw : w ≠ v) :
    (ev w) ((insertAt v g : (𝔸ℍ)ˣ) : 𝔸ℍ) = 1 := by
  have h := (Classical.choose_spec (Submodule.exists_units_finiteAdeleEvalAt_eq {v} (localFamily v g))).2 w
    (by rwa [Finset.mem_singleton])
  exact h

theorem one_mem_localBoxUnits {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ)
    (v : HeightOneSpectrum (𝓞 ℚ)) : (1 : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) ∈ Submodule.localBoxUnits Λ v := by
  have h1 : ((1 : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)) ∈ (Submodule.localBox Λ v : Set (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)) := by
    rw [Units.val_one]
    exact AddSubgroup.subset_closure ⟨1, hΛ.one_mem, 1, one_mem _, rfl⟩
  exact ⟨h1, by rw [inv_one]; exact h1⟩

end InsertAt

theorem eq_of_natPrime_mem {r : ℕ} (hr : r.Prime) {v w : HeightOneSpectrum (𝓞 ℚ)}
    (hv : ((r : ℕ) : 𝓞 ℚ) ∈ v.asIdeal) (hw : ((r : ℕ) : 𝓞 ℚ) ∈ w.asIdeal) : w = v := by
  have hmax := Nat.isMaximal_span_natCast_of_prime hr
  have hv' : (Ideal.span {(r : 𝓞 ℚ)} : Ideal (𝓞 ℚ)) = v.asIdeal :=
    (hmax.eq_of_le v.isPrime.ne_top ((Ideal.span_singleton_le_iff_mem _).mpr hv))
  have hw' : (Ideal.span {(r : 𝓞 ℚ)} : Ideal (𝓞 ℚ)) = w.asIdeal :=
    (hmax.eq_of_le w.isPrime.ne_top ((Ideal.span_singleton_le_iff_mem _).mpr hw))
  exact HeightOneSpectrum.ext (hw'.symm.trans hv')

theorem not_mem_placesOf {r : ℕ} (hr : r.Prime) {v w : HeightOneSpectrum (𝓞 ℚ)}
    (hv : ((r : ℕ) : 𝓞 ℚ) ∈ v.asIdeal) (hw : w ≠ v) : w ∉ Nat.placesOf r := by
  intro h
  rw [Nat.mem_placesOf_iff hr.ne_zero] at h
  exact hw (eq_of_natPrime_mem hr hv h)

theorem mul_mem_localBoxUnits {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : IsOrder R) (w : HeightOneSpectrum (𝓞 ℚ))
    {x y : (ℍ[ℚ, a, b] ⊗[ℚ] w.adicCompletion ℚ)ˣ} (hx : x ∈ Submodule.localBoxUnits R w) (hy : y ∈ Submodule.localBoxUnits R w) :
    x * y ∈ Submodule.localBoxUnits R w := by
  rw [Submodule.mem_localBoxUnits_iff] at hx hy ⊢
  refine ⟨?_, ?_⟩
  · rw [Units.val_mul]; exact HeckeLocal.localBox_mul_mem hR w hx.1 hy.1
  · rw [mul_inv_rev, Units.val_mul]; exact HeckeLocal.localBox_mul_mem hR w hy.2 hx.2

theorem inv_mem_localBoxUnits {R : Submodule ℤ ℍ[ℚ, a, b]} (w : HeightOneSpectrum (𝓞 ℚ))
    {x : (ℍ[ℚ, a, b] ⊗[ℚ] w.adicCompletion ℚ)ˣ} (hx : x ∈ Submodule.localBoxUnits R w) :
    x⁻¹ ∈ Submodule.localBoxUnits R w := by
  rw [Submodule.mem_localBoxUnits_iff] at hx ⊢
  exact ⟨hx.2, by rw [inv_inv]; exact hx.1⟩

def Factor (R : Submodule ℤ ℍ[ℚ, a, b]) (v : HeightOneSpectrum (𝓞 ℚ)) (x : (𝔸ℍ)ˣ) : Prop :=
  ∃ (γ : (ℍ[ℚ, a, b])ˣ) (g u : (𝔸ℍ)ˣ),
    u ∈ Submodule.finiteIdeleStabilizer R ∧
    (∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v → (ev w) (g : 𝔸ℍ) = 1) ∧
    x = Submodule.finiteIdeleDiagonal ℍ[ℚ, a, b] γ * g * u

variable (R : Submodule ℤ ℍ[ℚ, a, b]) (v : HeightOneSpectrum (𝓞 ℚ))

theorem factor_one : Factor R v 1 :=
  ⟨1, 1, 1, one_mem _, fun w _ => by rw [Units.val_one, map_one], by rw [map_one, one_mul, one_mul]⟩

theorem factor_diagonal_mul {x : (𝔸ℍ)ˣ} (h : Factor R v x) (δ : (ℍ[ℚ, a, b])ˣ) :
    Factor R v (Submodule.finiteIdeleDiagonal ℍ[ℚ, a, b] δ * x) := by
  obtain ⟨γ, g, u, hu, hg, rfl⟩ := h
  exact ⟨δ * γ, g, u, hu, hg, by rw [map_mul]; simp only [mul_assoc]⟩

theorem factor_mul_of_mem {x : (𝔸ℍ)ˣ} (h : Factor R v x) {s : (𝔸ℍ)ˣ} (hs : s ∈ Submodule.finiteIdeleStabilizer R) :
    Factor R v (x * s) := by
  obtain ⟨γ, g, u, hu, hg, rfl⟩ := h
  exact ⟨γ, g, u * s, mul_mem hu hs, hg, by simp only [mul_assoc]⟩

theorem factor_of_mk_eq {x y : (𝔸ℍ)ˣ}
    (hxy : ClassSet.mk (Submodule.finiteIdeleStabilizer R) x = ClassSet.mk (Submodule.finiteIdeleStabilizer R) y)
    (h : Factor R v x) : Factor R v y := by
  obtain ⟨c, hc, s, hs, rfl⟩ := (DoubleCoset.eq _ _ _ _).mp hxy
  obtain ⟨δ, rfl⟩ := MonoidHom.mem_range.mp hc
  exact factor_mul_of_mem R v (factor_diagonal_mul R v h δ) hs

theorem exists_split (hR : IsOrder R) {u m : (𝔸ℍ)ˣ} (hu : u ∈ Submodule.finiteIdeleStabilizer R)
    (hm : ∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v →
      Units.map (ev w).toRingHom.toMonoidHom m ∈ Submodule.localBoxUnits R w) :
    ∃ g' u' : (𝔸ℍ)ˣ, u' ∈ Submodule.finiteIdeleStabilizer R ∧
      (∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v → (ev w) (g' : 𝔸ℍ) = 1) ∧ u * m = g' * u' := by
  let g' : (𝔸ℍ)ˣ := insertAt v (Units.map (ev v).toRingHom.toMonoidHom (u * m))
  refine ⟨g', g'⁻¹ * (u * m), ?_, fun w hw => finiteAdeleEvalAt_insertAt_of_ne v _ hw, by rw [mul_inv_cancel_left]⟩
  have hu' := (IsOrder.mem_finiteIdeleStabilizer_iff_forall_map_finiteAdeleEvalAt_mem_localBoxUnits R hR u).mp hu
  refine (IsOrder.mem_finiteIdeleStabilizer_iff_forall_map_finiteAdeleEvalAt_mem_localBoxUnits R hR _).mpr fun w => ?_
  rw [map_mul, map_inv]
  by_cases hw : w = v
  · subst hw
    have : Units.map (ev w).toRingHom.toMonoidHom g' = Units.map (ev w).toRingHom.toMonoidHom (u * m) :=
      Units.ext (finiteAdeleEvalAt_insertAt_self w _)
    rw [this, inv_mul_cancel]
    exact one_mem_localBoxUnits hR w
  · have : Units.map (ev w).toRingHom.toMonoidHom g' = 1 := Units.ext (finiteAdeleEvalAt_insertAt_of_ne v _ hw)
    rw [this, inv_one, one_mul, map_mul]
    exact mul_mem_localBoxUnits hR w (hu' w) (hm w hw)

theorem factor_mul (hR : IsOrder R) {x m : (𝔸ℍ)ˣ} (h : Factor R v x)
    (hm : ∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v →
      Units.map (ev w).toRingHom.toMonoidHom m ∈ Submodule.localBoxUnits R w) :
    Factor R v (x * m) := by
  obtain ⟨γ, g, u, hu, hg, rfl⟩ := h
  obtain ⟨g', u', hu', hg', hsplit⟩ := exists_split R v hR hu hm
  refine ⟨γ, g * g', u', hu', fun w hw => ?_, ?_⟩
  · rw [Units.val_mul, map_mul, hg w hw, hg' w hw, mul_one]
  · rw [mul_assoc (Submodule.finiteIdeleDiagonal ℍ[ℚ, a, b] γ * g) u m, hsplit]
    simp only [mul_assoc]

theorem heckeSet_local {r : ℕ} (hr : r.Prime) (hv : ((r : ℕ) : 𝓞 ℚ) ∈ v.asIdeal) {n : (𝔸ℍ)ˣ} (hn : n ∈ primeHeckeSet R r) :
    (∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v → Units.map (ev w).toRingHom.toMonoidHom n ∈ Submodule.localBoxUnits R w) ∧
    (∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v → Units.map (ev w).toRingHom.toMonoidHom n⁻¹ ∈ Submodule.localBoxUnits R w) := by
  have key : ∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v → Units.map (ev w).toRingHom.toMonoidHom n ∈ Submodule.localBoxUnits R w :=
    fun w hw => HeckeLocal.map_finiteAdeleEvalAt_mem_localBoxUnits_of_mem_primeHeckeSet r hn w
      (Nat.inv_natCast_mem_adicCompletionIntegers_of_not_mem_placesOf hr.ne_zero (not_mem_placesOf hr hv hw))
  exact ⟨key, fun w hw => by rw [map_inv]; exact inv_mem_localBoxUnits w (key w hw)⟩

theorem main (hR : IsOrder R)
    (r : ℕ) [Fact r.Prime] (hv : ((r : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    (n : (𝔸ℍ)ˣ) (hn : n ∈ primeHeckeSet R r)
    (hconn : ∀ P : Set (ClassSet (Submodule.finiteIdeleStabilizer R)),
      (∀ e : ClassSet (Submodule.finiteIdeleStabilizer (meetOrder R n)),
        (classSetDegeneracyData R n).a e ∈ P ↔ (classSetDegeneracyData R n).b e ∈ P) →
      P = ∅ ∨ P = Set.univ)
    (x : (𝔸ℍ)ˣ) : Factor R v x := by
  classical
  have hr : r.Prime := Fact.out
  obtain ⟨hn1, hn2⟩ := heckeSet_local R v hr hv hn
  let P : Set (ClassSet (Submodule.finiteIdeleStabilizer R)) :=
    {c | ∃ y : (𝔸ℍ)ˣ, ClassSet.mk (Submodule.finiteIdeleStabilizer R) y = c ∧ Factor R v y}
  have hclosed : ∀ e : ClassSet (Submodule.finiteIdeleStabilizer (meetOrder R n)),
      (classSetDegeneracyData R n).a e ∈ P ↔ (classSetDegeneracyData R n).b e ∈ P := by
    intro e
    show ClassSet.mk (Submodule.finiteIdeleStabilizer R) e.out ∈ P ↔ ClassSet.mk (Submodule.finiteIdeleStabilizer R) (e.out * n) ∈ P
    constructor
    · rintro ⟨y, hy, hfy⟩
      exact ⟨e.out * n, rfl, factor_mul R v hR (factor_of_mk_eq R v hy hfy) hn1⟩
    · rintro ⟨y, hy, hfy⟩
      refine ⟨e.out, rfl, ?_⟩
      have := factor_mul R v hR (factor_of_mk_eq R v hy hfy) hn2
      rwa [mul_inv_cancel_right] at this
  have h1 : ClassSet.mk (Submodule.finiteIdeleStabilizer R) 1 ∈ P := ⟨1, rfl, factor_one R v⟩
  rcases hconn P hclosed with hP | hP
  · exact absurd (hP ▸ h1 : ClassSet.mk (Submodule.finiteIdeleStabilizer R) 1 ∈ (∅ : Set _)) (Set.notMem_empty _)
  · have hx : ClassSet.mk (Submodule.finiteIdeleStabilizer R) x ∈ P := hP ▸ Set.mem_univ _
    obtain ⟨y, hy, hfy⟩ := hx
    exact factor_of_mk_eq R v hy hfy

end Ws47.OrbitFactor

end

open scoped TensorProduct Quaternion in
open IsDedekindDomain NumberField QuaternionAlgebra CerednikDrinfeld in

theorem solution
    {a b : ℚ} (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : IsOrder R)
    (r : ℕ) [Fact r.Prime] (v : HeightOneSpectrum (𝓞 ℚ)) (hv : ((r : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    (n : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) (hn : n ∈ primeHeckeSet R r)
    (hconn : ∀ P : Set (ClassSet (Submodule.finiteIdeleStabilizer R)),
      (∀ e : ClassSet (Submodule.finiteIdeleStabilizer (meetOrder R n)),
        (classSetDegeneracyData R n).a e ∈ P ↔ (classSetDegeneracyData R n).b e ∈ P) →
      P = ∅ ∨ P = Set.univ)
    (x : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    ∃ (γ : (ℍ[ℚ, a, b])ˣ) (g u : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ),
      u ∈ Submodule.finiteIdeleStabilizer R ∧
      (∀ w : HeightOneSpectrum (𝓞 ℚ), w ≠ v →
        Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] w (g : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1) ∧
      x = Submodule.finiteIdeleDiagonal ℍ[ℚ, a, b] γ * g * u :=
  Ws47.OrbitFactor.main R v hR r hv n hn hconn x
