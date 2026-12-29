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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_conj_mem_levelHeckeUSet_iff_of_mem_primeHeckeSet

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace Nat
p2m_export "Nat" "prime_iff coe_castRingHom cast_smul_eq_nsmul Coprime choose Prime prime_iff_prime_int isCoprime_iff_coprime eq_zero_or_pos cast_zero castRingHom zero"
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

theorem disjoint_placesOf_of_coprime {ℓ ℓ' : ℕ} (hℓ : ℓ ≠ 0) (hℓ' : ℓ' ≠ 0) (h : ℓ.Coprime ℓ') :
    Disjoint (placesOf ℓ) (placesOf ℓ') := by
  rw [Finset.disjoint_left]
  intro v hv hv'
  rw [mem_placesOf_iff hℓ] at hv
  rw [mem_placesOf_iff hℓ'] at hv'
  have hcop : IsCoprime (ℓ : 𝓞 ℚ) (ℓ' : 𝓞 ℚ) := by
    have := (Nat.isCoprime_iff_coprime.mpr h : IsCoprime (ℓ : ℤ) (ℓ' : ℤ))
    exact this.map (Int.castRingHom (𝓞 ℚ))
  obtain ⟨x, y, hxy⟩ := hcop
  apply v.isPrime.ne_top
  rw [Ideal.eq_top_iff_one, ← hxy]
  exact Ideal.add_mem _ (Ideal.mul_mem_left _ _ hv) (Ideal.mul_mem_left _ _ hv')

theorem not_mem_placesOf_of_mem_placesOf_of_coprime {ℓ ℓ' : ℕ} (hℓ : ℓ ≠ 0) (hℓ' : ℓ' ≠ 0) (h : ℓ.Coprime ℓ')
    {v : HeightOneSpectrum (𝓞 ℚ)} (hv : v ∈ placesOf ℓ) : v ∉ placesOf ℓ' :=
  Finset.disjoint_left.mp (disjoint_placesOf_of_coprime hℓ hℓ' h) hv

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

open scoped TensorProduct Quaternion Pointwise
open IsDedekindDomain NumberField

namespace GOODEQ

variable {a b : ℚ}

local notation "ℍ𝔸" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "ev" v => Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v

def IsSupportedOn (S : Finset (HeightOneSpectrum (𝓞 ℚ))) (β : (ℍ𝔸)ˣ) : Prop :=
  ∀ v ∉ S, (ev v) (β : ℍ𝔸) = 1

theorem IsSupportedOn.inv {S : Finset (HeightOneSpectrum (𝓞 ℚ))} {β : (ℍ𝔸)ˣ} (h : IsSupportedOn S β) :
    IsSupportedOn S β⁻¹ := fun v hv => by
  have e : (ev v) ((β⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * (ev v) (β : ℍ𝔸) = 1 := by rw [← map_mul, Units.inv_mul, map_one]
  rw [h v hv, mul_one] at e
  exact e

private theorem IsSupportedOn.mul {S : Finset (HeightOneSpectrum (𝓞 ℚ))} {β γ : (ℍ𝔸)ˣ} (hβ : IsSupportedOn S β)
    (hγ : IsSupportedOn S γ) : IsSupportedOn S (β * γ) := fun v hv => by
  rw [Units.val_mul, map_mul, hβ v hv, hγ v hv, mul_one]

theorem IsSupportedOn.conj {S : Finset (HeightOneSpectrum (𝓞 ℚ))} {β : (ℍ𝔸)ˣ} (hβ : IsSupportedOn S β) (n : (ℍ𝔸)ˣ) :
    IsSupportedOn S (n⁻¹ * β * n) := fun v hv => by
  rw [Units.val_mul, Units.val_mul, map_mul, map_mul, hβ v hv, mul_one, ← map_mul, Units.inv_mul, map_one]

theorem ev_smul (v : HeightOneSpectrum (𝓞 ℚ)) (c : ℚ) (x : ℍ𝔸) : (ev v) (c • x) = c • (ev v) x := map_smul _ _ _

theorem conj_mem_localBox_iff {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : QuaternionAlgebra.IsOrder R) (v : HeightOneSpectrum (𝓞 ℚ))
    {m : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ} (hm : m ∈ Submodule.localBoxUnits R v)
    (x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) :
    ((m⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) * x * m ∈ Submodule.localBox R v ↔
      x ∈ Submodule.localBox R v := by
  rw [Submodule.mem_localBoxUnits_iff] at hm
  constructor
  · intro h
    have := HeckeLocal.localBox_mul_mem hR v (HeckeLocal.localBox_mul_mem hR v hm.1 h) hm.2
    rwa [← mul_assoc, ← mul_assoc, Units.mul_inv, one_mul, mul_assoc, Units.mul_inv, mul_one] at this
  · intro h
    exact HeckeLocal.localBox_mul_mem hR v (HeckeLocal.localBox_mul_mem hR v hm.2 h) hm.1

theorem unitsMap_mem_localBoxUnits_of_mem_primeHeckeSet {R : Submodule ℤ ℍ[ℚ, a, b]} {q : ℕ} (hq : q ≠ 0) {n : (ℍ𝔸)ˣ}
    (hn : n ∈ QuaternionAlgebra.primeHeckeSet R q) {v : HeightOneSpectrum (𝓞 ℚ)} (hv : v ∉ Nat.placesOf q) :
    Units.map (ev v).toRingHom.toMonoidHom n ∈ Submodule.localBoxUnits R v :=
  HeckeLocal.map_finiteAdeleEvalAt_mem_localBoxUnits_of_mem_primeHeckeSet q hn v
    (Nat.inv_natCast_mem_adicCompletionIntegers_of_not_mem_placesOf hq hv)

theorem smul_conj_mem_box_iff {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : QuaternionAlgebra.IsOrder R) {q : ℕ} (hq : q ≠ 0)
    {n : (ℍ𝔸)ˣ} (hn : n ∈ QuaternionAlgebra.primeHeckeSet R q)
    (S : Finset (HeightOneSpectrum (𝓞 ℚ))) (hS : Disjoint S (Nat.placesOf q))
    {β : (ℍ𝔸)ˣ} (hβ : IsSupportedOn S β) (c : ℚ) :
    c • (((n⁻¹ * β * n : (ℍ𝔸)ˣ)) : ℍ𝔸) ∈ Submodule.finiteAdeleBox R ↔ c • (β : ℍ𝔸) ∈ Submodule.finiteAdeleBox R := by
  rw [Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox R hR.fg hR.spanTop,
    Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox R hR.fg hR.spanTop]
  refine forall_congr' fun v => ?_
  by_cases hv : v ∈ Nat.placesOf q
  ·
    have hvS : v ∉ S := fun h => Finset.disjoint_left.mp hS h hv
    rw [ev_smul, ev_smul, Units.val_mul, Units.val_mul, map_mul, map_mul, hβ v hvS, mul_one, ← map_mul, Units.inv_mul,
      map_one]
  ·
    have hu := unitsMap_mem_localBoxUnits_of_mem_primeHeckeSet hq hn hv
    rw [ev_smul, ev_smul, Units.val_mul, Units.val_mul, map_mul, map_mul, ← smul_mul_assoc, ← mul_smul_comm]
    have e1 : (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) =
        (((Units.map (ev v).toRingHom.toMonoidHom n)⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) :
          ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) := (Units.coe_map_inv _ _).symm
    have e2 : (ev v) (n : ℍ𝔸) = ((Units.map (ev v).toRingHom.toMonoidHom n : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) :
          ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) := rfl
    rw [e1, e2]
    exact conj_mem_localBox_iff hR v hu _

theorem conj_mem_primeHeckeSet_iff {R : Submodule ℤ ℍ[ℚ, a, b]} (hR : QuaternionAlgebra.IsOrder R) {q ℓ : ℕ} (hq : q ≠ 0)
    (hℓ : ℓ ≠ 0) (hcop : ℓ.Coprime q) {n : (ℍ𝔸)ˣ} (hn : n ∈ QuaternionAlgebra.primeHeckeSet R q)
    {β : (ℍ𝔸)ˣ} (hβ : IsSupportedOn (Nat.placesOf ℓ) β) :
    n⁻¹ * β * n ∈ QuaternionAlgebra.primeHeckeSet R ℓ ↔ β ∈ QuaternionAlgebra.primeHeckeSet R ℓ := by
  have hS := Nat.disjoint_placesOf_of_coprime hℓ hq hcop
  have A := smul_conj_mem_box_iff hR hq hn _ hS hβ 1
  have B := smul_conj_mem_box_iff hR hq hn _ hS hβ.inv (ℓ : ℚ)
  have C := smul_conj_mem_box_iff hR hq hn _ hS hβ.inv 1
  have D := smul_conj_mem_box_iff hR hq hn _ hS hβ ((ℓ : ℚ)⁻¹)
  simp only [one_smul] at A C
  have einv : (n⁻¹ * β * n)⁻¹ = n⁻¹ * β⁻¹ * n := by rw [mul_inv_rev, mul_inv_rev, inv_inv, mul_assoc]
  simp only [QuaternionAlgebra.primeHeckeSet, Set.mem_setOf_eq, einv]
  rw [A, B, C, D]

end GOODEQ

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

namespace GOODEQ
namespace LOC

variable {a b : ℚ}

local notation "ℍ𝔸" => ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ
local notation "ev" v => Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v

theorem tmul_one_mem_box_iff {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) (z : ℍ[ℚ, a, b]) :
    z ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ) ∈ Submodule.finiteAdeleBox Λ ↔ z ∈ Λ := by
  obtain ⟨B, -, hB⟩ := QuaternionAlgebra.IsOrder.exists_basis_span_eq hΛ
  rw [← hB]
  exact AdelicSlice.s1_tmul_one_mem_finiteAdeleBox_iff B z

theorem mem_iff_forall_localBox {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) (z : ℍ[ℚ, a, b]) :
    z ∈ Λ ↔ ∀ v : HeightOneSpectrum (𝓞 ℚ), (ev v) (z ⊗ₜ[ℚ] (1 : FiniteAdeleRing (𝓞 ℚ) ℚ)) ∈ Submodule.localBox Λ v := by
  rw [← tmul_one_mem_box_iff hΛ, Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox Λ hΛ.fg hΛ.spanTop]

theorem le_of_forall_localBox_le {X Y : Submodule ℤ ℍ[ℚ, a, b]} (hX : QuaternionAlgebra.IsOrder X) (hY : QuaternionAlgebra.IsOrder Y)
    (h : ∀ v, Submodule.localBox X v ≤ Submodule.localBox Y v) : X ≤ Y := fun z hz => by
  rw [mem_iff_forall_localBox hY]; rw [mem_iff_forall_localBox hX] at hz
  exact fun v => h v (hz v)

theorem eq_of_forall_localBox_eq {X Y : Submodule ℤ ℍ[ℚ, a, b]} (hX : QuaternionAlgebra.IsOrder X) (hY : QuaternionAlgebra.IsOrder Y)
    (h : ∀ v, Submodule.localBox X v = Submodule.localBox Y v) : X = Y :=
  le_antisymm (le_of_forall_localBox_le hX hY fun v => (h v).le) (le_of_forall_localBox_le hY hX fun v => (h v).ge)

theorem mem_localBox_conj_iff {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) (g : (ℍ𝔸)ˣ)
    (v : HeightOneSpectrum (𝓞 ℚ)) (x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) :
    x ∈ Submodule.localBox (Submodule.conjByFiniteIdele Λ g) v ↔
      (ev v) ((g⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * x * (ev v) (g : ℍ𝔸) ∈ Submodule.localBox Λ v := by
  rw [Submodule.mem_localBox_conjByFiniteIdele_iff (D := ℍ[ℚ, a, b]) Λ hΛ.fg hΛ.spanTop g v x]
  have hgi : (ev v) ((g⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * (ev v) (g : ℍ𝔸) = 1 := by rw [← map_mul, Units.inv_mul, map_one]
  have hgi' : (ev v) (g : ℍ𝔸) * (ev v) ((g⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = 1 := by rw [← map_mul, Units.mul_inv, map_one]
  constructor
  · rintro ⟨y, hy, rfl⟩
    rw [← mul_assoc, ← mul_assoc, hgi, one_mul, mul_assoc, hgi, mul_one]; exact hy
  · intro h
    exact ⟨_, h, by rw [← mul_assoc, ← mul_assoc, hgi', one_mul, mul_assoc, hgi', mul_one]⟩

theorem ev_inv_eq_one_of_not_mem {P : Finset (HeightOneSpectrum (𝓞 ℚ))} {β : (ℍ𝔸)ˣ} (hβ : GOODEQ.IsSupportedOn P β)
    {v : HeightOneSpectrum (𝓞 ℚ)} (hv : v ∉ P) : (ev v) ((β⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = 1 :=
  hβ.inv v hv

theorem conjByFiniteIdele_eq_self_iff {X : Submodule ℤ ℍ[ℚ, a, b]} (hX : QuaternionAlgebra.IsOrder X)
    {P : Finset (HeightOneSpectrum (𝓞 ℚ))} {β : (ℍ𝔸)ˣ} (hβ : GOODEQ.IsSupportedOn P β) :
    Submodule.conjByFiniteIdele X β = X ↔
      ∀ v ∈ P, ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ,
        (ev v) ((β⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * x * (ev v) (β : ℍ𝔸) ∈ Submodule.localBox X v ↔ x ∈ Submodule.localBox X v := by
  have hXc := QuaternionAlgebra.IsOrder.conjByFiniteIdele X hX β
  constructor
  · intro h v _ x
    rw [← mem_localBox_conj_iff hX, h]
  · intro h
    refine eq_of_forall_localBox_eq hXc hX fun v => ?_
    ext x
    rw [mem_localBox_conj_iff hX]
    by_cases hv : v ∈ P
    · exact h v hv x
    · rw [hβ v hv, ev_inv_eq_one_of_not_mem hβ hv, one_mul, mul_one]

theorem le_conjByFiniteIdele_iff {X Λ : Submodule ℤ ℍ[ℚ, a, b]} (hX : QuaternionAlgebra.IsOrder X) (hΛ : QuaternionAlgebra.IsOrder Λ)
    (hXΛ : X ≤ Λ) {P : Finset (HeightOneSpectrum (𝓞 ℚ))} {β : (ℍ𝔸)ˣ} (hβ : GOODEQ.IsSupportedOn P β) :
    X ≤ Submodule.conjByFiniteIdele Λ β ↔
      ∀ v ∈ P, ∀ x ∈ Submodule.localBox X v,
        (ev v) ((β⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * x * (ev v) (β : ℍ𝔸) ∈ Submodule.localBox Λ v := by
  have hΛc := QuaternionAlgebra.IsOrder.conjByFiniteIdele Λ hΛ β
  constructor
  · intro h v _ x hx
    rw [← mem_localBox_conj_iff hΛ]
    exact HeckeLocal.localBox_mono h v hx
  · intro h
    refine le_of_forall_localBox_le hX hΛc fun v x hx => ?_
    rw [mem_localBox_conj_iff hΛ]
    by_cases hv : v ∈ P
    · exact h v hv x hx
    · rw [hβ v hv, ev_inv_eq_one_of_not_mem hβ hv, one_mul, mul_one]
      exact HeckeLocal.localBox_mono hXΛ v hx

set_option maxHeartbeats 1600000 in
theorem conj_mem_levelHeckeUSet_iff {Λ R : Submodule ℤ ℍ[ℚ, a, b]}
    (hΛ : QuaternionAlgebra.IsOrder Λ) (hR : QuaternionAlgebra.IsOrder R) (hRΛ : R ≤ Λ)
    {q ℓ : ℕ} (hq : q ≠ 0) (hℓ : ℓ ≠ 0) (hcop : ℓ.Coprime q)
    {n : (ℍ𝔸)ˣ} (hn : n ∈ QuaternionAlgebra.primeHeckeSet R q)
    {β : (ℍ𝔸)ˣ} (hβ : GOODEQ.IsSupportedOn (Nat.placesOf ℓ) β) :
    n⁻¹ * β * n ∈ CerednikDrinfeld.levelHeckeUSet Λ R ℓ ↔ β ∈ CerednikDrinfeld.levelHeckeUSet Λ R ℓ := by
  have hγ : GOODEQ.IsSupportedOn (Nat.placesOf ℓ) (n⁻¹ * β * n) := hβ.conj n
  simp only [CerednikDrinfeld.levelHeckeUSet, Set.mem_setOf_eq]
  rw [GOODEQ.conj_mem_primeHeckeSet_iff hR hq hℓ hcop hn hβ]

  have hu : ∀ v ∈ Nat.placesOf ℓ, Units.map (ev v).toRingHom.toMonoidHom n ∈ Submodule.localBoxUnits R v :=
    fun v hv => GOODEQ.unitsMap_mem_localBoxUnits_of_mem_primeHeckeSet hq hn
      (Nat.not_mem_placesOf_of_mem_placesOf_of_coprime hℓ hq hcop hv)
  have huΛ : ∀ v ∈ Nat.placesOf ℓ, Units.map (ev v).toRingHom.toMonoidHom n ∈ Submodule.localBoxUnits Λ v := by
    intro v hv
    have h := hu v hv
    rw [Submodule.mem_localBoxUnits_iff] at h ⊢
    exact ⟨HeckeLocal.localBox_mono hRΛ v h.1, HeckeLocal.localBox_mono hRΛ v h.2⟩

  have evγ : ∀ v, (ev v) ((n⁻¹ * β * n : (ℍ𝔸)ˣ) : ℍ𝔸) = (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * (ev v) (β : ℍ𝔸) * (ev v) (n : ℍ𝔸) := by
    intro v; rw [Units.val_mul, Units.val_mul, map_mul, map_mul]
  have evγi : ∀ v, (ev v) (((n⁻¹ * β * n)⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * (ev v) ((β⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * (ev v) (n : ℍ𝔸) := by
    intro v; rw [mul_inv_rev, mul_inv_rev, inv_inv, ← mul_assoc, Units.val_mul, Units.val_mul, map_mul, map_mul]

  generalize n⁻¹ * β * n = γ at hγ evγ evγi ⊢
  have key : ∀ v ∈ Nat.placesOf ℓ, ∀ (Y : Submodule ℤ ℍ[ℚ, a, b]), QuaternionAlgebra.IsOrder Y →
      Units.map (ev v).toRingHom.toMonoidHom n ∈ Submodule.localBoxUnits Y v →
      ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ,
        ((ev v) ((γ⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * x * (ev v) (γ : ℍ𝔸) ∈ Submodule.localBox Y v ↔
          (ev v) ((β⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * ((ev v) (n : ℍ𝔸) * x * (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸)) * (ev v) (β : ℍ𝔸)
            ∈ Submodule.localBox Y v) := by
    intro v hv Y hY huY x
    rw [evγ, evγi]
    have e : (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * (ev v) ((β⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * (ev v) (n : ℍ𝔸) * x *
        ((ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * (ev v) (β : ℍ𝔸) * (ev v) (n : ℍ𝔸))
        = (((Units.map (ev v).toRingHom.toMonoidHom n)⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : _) *
          ((ev v) ((β⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * ((ev v) (n : ℍ𝔸) * x * (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸)) * (ev v) (β : ℍ𝔸)) *
          (Units.map (ev v).toRingHom.toMonoidHom n : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) := by
      rw [Units.coe_map_inv, Units.coe_map]
      simp only [RingHom.toMonoidHom_eq_coe, AlgHom.toRingHom_eq_coe, MonoidHom.coe_coe, RingHom.coe_coe, mul_assoc]
    rw [e, GOODEQ.conj_mem_localBox_iff hY v huY]

  have hperm : ∀ v ∈ Nat.placesOf ℓ, ∀ (Y : Submodule ℤ ℍ[ℚ, a, b]), QuaternionAlgebra.IsOrder Y →
      Units.map (ev v).toRingHom.toMonoidHom n ∈ Submodule.localBoxUnits Y v →
      ∀ x, ((ev v) (n : ℍ𝔸) * x * (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) ∈ Submodule.localBox Y v ↔ x ∈ Submodule.localBox Y v) := by
    intro v hv Y hY huY x
    have huY' : (Units.map (ev v).toRingHom.toMonoidHom n)⁻¹ ∈ Submodule.localBoxUnits Y v := by
      rw [Submodule.mem_localBoxUnits_iff] at huY ⊢; rw [inv_inv]; exact ⟨huY.2, huY.1⟩
    have h := GOODEQ.conj_mem_localBox_iff hY v huY' x
    rw [inv_inv, Units.coe_map, Units.coe_map_inv] at h
    simpa only [RingHom.toMonoidHom_eq_coe, AlgHom.toRingHom_eq_coe, MonoidHom.coe_coe, RingHom.coe_coe] using h

  have hgi : ∀ v, (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * (ev v) (n : ℍ𝔸) = 1 := fun v => by rw [← map_mul, Units.inv_mul, map_one]
  have hgi' : ∀ v, (ev v) (n : ℍ𝔸) * (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = 1 := fun v => by rw [← map_mul, Units.mul_inv, map_one]
  have round : ∀ v (y : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ),
      (ev v) (n : ℍ𝔸) * ((ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * y * (ev v) (n : ℍ𝔸)) * (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) = y := by
    intro v y; rw [← mul_assoc, ← mul_assoc, hgi', one_mul, mul_assoc, hgi', mul_one]
  refine and_congr_right fun _ => and_congr (not_congr ?_) (not_congr ?_)
  ·
    rw [conjByFiniteIdele_eq_self_iff hR hγ, conjByFiniteIdele_eq_self_iff hR hβ]
    refine forall₂_congr fun v hv => ?_
    constructor
    · intro h y
      have h' := h ((ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * y * (ev v) (n : ℍ𝔸))
      rw [key v hv R hR (hu v hv), round, ← hperm v hv R hR (hu v hv) ((ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * y * (ev v) (n : ℍ𝔸)), round] at h'
      exact h'
    · intro h x
      rw [key v hv R hR (hu v hv), h, hperm v hv R hR (hu v hv)]
  ·
    rw [le_conjByFiniteIdele_iff hR hΛ hRΛ hγ, le_conjByFiniteIdele_iff hR hΛ hRΛ hβ]
    refine forall₂_congr fun v hv => ?_
    constructor
    · intro h y hy
      have hy' : (ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * y * (ev v) (n : ℍ𝔸) ∈ Submodule.localBox R v := by
        rw [← hperm v hv R hR (hu v hv) ((ev v) ((n⁻¹ : (ℍ𝔸)ˣ) : ℍ𝔸) * y * (ev v) (n : ℍ𝔸)), round]; exact hy
      have h' := h _ hy'
      rw [key v hv Λ hΛ (huΛ v hv), round] at h'
      exact h'
    · intro h x hx
      rw [key v hv Λ hΛ (huΛ v hv)]
      exact h _ ((hperm v hv R hR (hu v hv) x).mpr hx)

theorem isSupportedOn_of_forall {ℓ : ℕ} (hℓ : ℓ ≠ 0) {β : (ℍ𝔸)ˣ}
    (hβ : ∀ v : HeightOneSpectrum (𝓞 ℚ), ((ℓ : ℕ) : 𝓞 ℚ) ∉ v.asIdeal → (ev v) (β : ℍ𝔸) = 1) :
    GOODEQ.IsSupportedOn (Nat.placesOf ℓ) β := fun v hv =>
  hβ v fun h => hv ((Nat.mem_placesOf_iff hℓ v).mpr h)

end GOODEQ.LOC

open GOODEQ.LOC in
theorem solution
    {a b : ℚ} {Λ R : Submodule ℤ ℍ[ℚ, a, b]}
    (hΛ : QuaternionAlgebra.IsOrder Λ) (hR : QuaternionAlgebra.IsOrder R) (hRΛ : R ≤ Λ)
    {q ℓ : ℕ} (hq : q ≠ 0) (hℓ : ℓ ≠ 0) (hcop : ℓ.Coprime q)
    {n : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ} (hn : n ∈ QuaternionAlgebra.primeHeckeSet R q)
    {β : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ}
    (hβ : ∀ v : HeightOneSpectrum (𝓞 ℚ), ((ℓ : ℕ) : 𝓞 ℚ) ∉ v.asIdeal →
      Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] v (β : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1) :
    n⁻¹ * β * n ∈ CerednikDrinfeld.levelHeckeUSet Λ R ℓ ↔ β ∈ CerednikDrinfeld.levelHeckeUSet Λ R ℓ :=
  conj_mem_levelHeckeUSet_iff hΛ hR hRΛ hq hℓ hcop hn (isSupportedOn_of_forall hℓ hβ)
