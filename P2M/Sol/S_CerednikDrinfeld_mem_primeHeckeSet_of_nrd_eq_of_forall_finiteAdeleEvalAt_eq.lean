import Mathlib
import Definitions.Def_QuaternionAlgebra_EichlerOrder
import Definitions.Def_QuaternionAlgebra_ClassSetHecke
import Definitions.Def_CerednikDrinfeld_ClassSetGraph
import Definitions.Def_Submodule_LocalBox
import Definitions.Def_Submodule_FiniteAdeleBox
import Definitions.Def_CerednikDrinfeld_CosetGraphAtPrime
import Definitions.Def_QuaternionAlgebra_ReducedNorm
import Theorems.Thm_Padic_exists_ternary_isotropic_of_norm_eq_one_of_ne_two
import Theorems.Thm_Padic_exists_ternary_isotropic_iff_of_norm_eq_one_two
import Theorems.Thm_QuaternionAlgebra_exists_ringEquiv_tensorProduct_forall_one_tmul_of_algEquiv
import Theorems.Thm_QuaternionAlgebra_IsMaximalOrder_mem_localBox_iff_nrd_mem_adicCompletionIntegers_of_forall_isUnit
import Theorems.Thm_QuaternionAlgebra_IsMaximalOrder_localBox_eq_localBox_of_forall_isUnit
import Theorems.Thm_Submodule_localBox_inf
import Theorems.Thm_Submodule_mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox
import Theorems.Thm_Submodule_ofFiniteIdele_one
import Theorems.Thm_QuaternionAlgebra_IsOrder_mem_finiteIdeleStabilizer_iff_forall_map_finiteAdeleEvalAt_mem_localBoxUnits
import Theorems.Thm_Submodule_exists_units_finiteAdeleEvalAt_eq_of_forall_ne
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_mem_primeHeckeSet_of_nrd_eq_of_forall_finiteAdeleEvalAt_eq
attribute [-simp] QuaternionAlgebra.baseChangeRight_tmul QuaternionAlgebra.mapOfAlgebraMapEq_apply QuaternionAlgebra.baseChange_tmul

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.style.multiGoal false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

open scoped TensorProduct Quaternion Pointwise
open IsDedekindDomain NumberField

noncomputable section

namespace RamHecke

section Places

def place (q : ℕ) (hq : q.Prime) : HeightOneSpectrum (𝓞 ℚ) :=
  (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm ⟨q, hq⟩

variable (q : ℕ) (hq : q.Prime)

theorem primesEquiv_place : Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ) (place q hq) = ⟨q, hq⟩ := by
  simp [place]

theorem natGenerator_place : Rat.HeightOneSpectrum.natGenerator (place q hq) = q :=
  congrArg Subtype.val (primesEquiv_place q hq)

theorem natCast_mem_asIdeal_iff (w : HeightOneSpectrum (𝓞 ℚ)) (n : ℕ) :
    (n : 𝓞 ℚ) ∈ w.asIdeal ↔ Rat.HeightOneSpectrum.natGenerator w ∣ n := by
  rw [Rat.HeightOneSpectrum.natGenerator_dvd_iff,
    ← map_natCast (Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)) n, Ideal.apply_mem_of_equiv_iff]

theorem q_mem_asIdeal : (q : 𝓞 ℚ) ∈ (place q hq).asIdeal := by
  rw [natCast_mem_asIdeal_iff, natGenerator_place]

theorem eq_place_of_mem (w : HeightOneSpectrum (𝓞 ℚ)) (hw : (q : 𝓞 ℚ) ∈ w.asIdeal) : w = place q hq := by
  rw [natCast_mem_asIdeal_iff] at hw
  have : Rat.HeightOneSpectrum.natGenerator w = q :=
    (Nat.prime_dvd_prime_iff_eq (Rat.HeightOneSpectrum.prime_natGenerator w) hq).mp hw
  apply (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).injective
  rw [primesEquiv_place]
  exact Subtype.ext this

theorem valued_algebraMap (w : HeightOneSpectrum (𝓞 ℚ)) (r : ℚ) :
    Valued.v (algebraMap ℚ (w.adicCompletion ℚ) r) = w.valuation ℚ r := by
  rw [HeightOneSpectrum.algebraMap_adicCompletion]
  exact HeightOneSpectrum.valuedAdicCompletion_eq_valuation' w r

theorem natCast_valuation_le_one (w : HeightOneSpectrum (𝓞 ℚ)) (n : ℕ) : w.valuation ℚ (n : ℚ) ≤ 1 := by
  rw [show (n : ℚ) = algebraMap (𝓞 ℚ) ℚ n from (map_natCast _ _).symm]
  exact HeightOneSpectrum.valuation_le_one w _

end Places

section Box

variable {D : Type*} [Ring D] [Algebra ℚ D] (Λ : Submodule ℤ D) (v : HeightOneSpectrum (𝓞 ℚ))

theorem tmul_mem_localBox {z : D} (hz : z ∈ Λ) {c : v.adicCompletion ℚ} (hc : c ∈ v.adicCompletionIntegers ℚ) :
    z ⊗ₜ[ℚ] c ∈ Submodule.localBox Λ v :=
  AddSubgroup.subset_closure ⟨z, hz, c, hc, rfl⟩

theorem tmul_one_mem_localBox {z : D} (hz : z ∈ Λ) :
    z ⊗ₜ[ℚ] (1 : v.adicCompletion ℚ) ∈ Submodule.localBox Λ v :=
  tmul_mem_localBox Λ v hz (one_mem _)

theorem one_tmul_mul_mem_localBox {x : D ⊗[ℚ] v.adicCompletion ℚ} (hx : x ∈ Submodule.localBox Λ v)
    {c : v.adicCompletion ℚ} (hc : c ∈ v.adicCompletionIntegers ℚ) :
    ((1 : D) ⊗ₜ[ℚ] c) * x ∈ Submodule.localBox Λ v := by
  induction hx using AddSubgroup.closure_induction with
  | mem y hy =>
    obtain ⟨z, hz, c', hc', rfl⟩ := hy
    rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul]
    exact tmul_mem_localBox Λ v hz (mul_mem hc hc')
  | zero => rw [mul_zero]; exact zero_mem _
  | add x y _ _ hx hy => rw [mul_add]; exact add_mem hx hy
  | neg x _ hx => exact (mul_neg _ x).symm ▸ neg_mem hx

omit Λ in
theorem ratCast_smul_eq_one_tmul_mul (r : ℚ) (x : D ⊗[ℚ] v.adicCompletion ℚ) :
    r • x = ((1 : D) ⊗ₜ[ℚ] (algebraMap ℚ (v.adicCompletion ℚ) r)) * x := by
  induction x using TensorProduct.induction_on with
  | zero => rw [smul_zero, mul_zero]
  | tmul z c =>
    rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, TensorProduct.smul_tmul', TensorProduct.smul_tmul,
      Algebra.smul_def]
  | add x y hx hy => rw [smul_add, mul_add, hx, hy]

theorem ratCast_smul_mem_localBox {x : D ⊗[ℚ] v.adicCompletion ℚ} (hx : x ∈ Submodule.localBox Λ v) (r : ℚ)
    (hr : v.valuation ℚ r ≤ 1) : r • x ∈ Submodule.localBox Λ v := by
  rw [ratCast_smul_eq_one_tmul_mul]
  refine one_tmul_mul_mem_localBox Λ v hx ?_
  rw [HeightOneSpectrum.mem_adicCompletionIntegers, valued_algebraMap]
  exact hr

theorem mem_finiteAdeleBox_iff (hfg : Λ.FG) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (x : D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) :
    x ∈ Submodule.finiteAdeleBox Λ ↔ ∀ w : HeightOneSpectrum (𝓞 ℚ),
      Submodule.finiteAdeleEvalAt D w x ∈ Submodule.localBox Λ w :=
  Submodule.mem_finiteAdeleBox_iff_forall_finiteAdeleEvalAt_mem_localBox Λ hfg hspan x

abbrev unitAt (w : HeightOneSpectrum (𝓞 ℚ)) (g : (D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    (D ⊗[ℚ] w.adicCompletion ℚ)ˣ :=
  Units.map (Submodule.finiteAdeleEvalAt D w).toRingHom.toMonoidHom g

omit Λ in
theorem coe_unitAt (w : HeightOneSpectrum (𝓞 ℚ)) (g : (D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    ((unitAt w g : (D ⊗[ℚ] w.adicCompletion ℚ)ˣ) : D ⊗[ℚ] w.adicCompletion ℚ) =
      Submodule.finiteAdeleEvalAt D w (g : D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) := rfl

omit Λ in
theorem coe_inv_unitAt (w : HeightOneSpectrum (𝓞 ℚ)) (g : (D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    ((unitAt w g)⁻¹ : (D ⊗[ℚ] w.adicCompletion ℚ)ˣ) =
      Submodule.finiteAdeleEvalAt D w ((g⁻¹ : (D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
        D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) := by
  rw [← map_inv]; rfl

end Box

section Q

open QuaternionAlgebra

variable {K L : Type*} [CommRing K] [CommRing L]

def qmapEquiv (e : K ≃+* L) (α β : K) : ℍ[K, α, β] ≃+* ℍ[L, e α, e β] where
  toFun x := ⟨e x.re, e x.imI, e x.imJ, e x.imK⟩
  invFun y := ⟨e.symm y.re, e.symm y.imI, e.symm y.imJ, e.symm y.imK⟩
  left_inv x := by ext <;> simp
  right_inv y := by ext <;> simp
  map_mul' x y := by
    obtain ⟨x₀, x₁, x₂, x₃⟩ := x; obtain ⟨y₀, y₁, y₂, y₃⟩ := y
    ext <;> simp [map_add, map_sub, map_mul]
  map_add' x y := by ext <;> simp

theorem qmapEquiv_apply (e : K ≃+* L) (α β : K) (x : ℍ[K, α, β]) :
    qmapEquiv e α β x = ⟨e x.re, e x.imI, e x.imJ, e x.imK⟩ := rfl

theorem nrd_qmapEquiv (e : K ≃+* L) (α β : K) (x : ℍ[K, α, β]) :
    nrd (qmapEquiv e α β x) = e (nrd x) := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x
  simp [qmapEquiv_apply, nrd_mk, map_add, map_sub, map_mul, map_pow]

theorem nrd_mul' {α β : K} (x y : ℍ[K, α, β]) : nrd (x * y) = nrd x * nrd y := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x; obtain ⟨y₀, y₁, y₂, y₃⟩ := y
  simp only [QuaternionAlgebra.mk_mul_mk, nrd_mk]; ring

theorem nrd_smul' {α β : K} (c : K) (x : ℍ[K, α, β]) : nrd (c • x) = c ^ 2 * nrd x := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x
  simp only [QuaternionAlgebra.smul_mk, nrd_mk, smul_eq_mul]; ring

end Q

namespace RamTransport

open Rat.HeightOneSpectrum QuaternionAlgebra

variable (v : HeightOneSpectrum (𝓞 ℚ))

local notation "pv" => (primesEquiv (R := 𝓞 ℚ) v : ℕ)

scoped instance factPrime : Fact (Nat.Prime pv) := ⟨(primesEquiv (R := 𝓞 ℚ) v).2⟩

def eK : v.adicCompletion ℚ ≃ₐ[ℚ] ℚ_[pv] := (adicCompletion.padicEquiv (R := 𝓞 ℚ) v).toAlgEquiv

theorem eK_mem_iff (x : v.adicCompletion ℚ) : ‖eK v x‖ ≤ 1 ↔ x ∈ v.adicCompletionIntegers ℚ := by
  have hb := adicCompletion.padicEquiv_bijOn (R := 𝓞 ℚ) v
  constructor
  · intro hx
    obtain ⟨y, hy, hyx⟩ := hb.surjOn (show eK v x ∈ PadicInt.subring pv from hx)
    have : y = x := (adicCompletion.padicEquiv (R := 𝓞 ℚ) v).injective hyx
    rw [← this]; exact hy
  · intro hx
    exact hb.mapsTo hx

theorem eK_algebraMap (r : ℚ) : eK v (algebraMap ℚ (v.adicCompletion ℚ) r) = (r : ℚ_[pv]) := by
  rw [AlgEquiv.commutes, eq_ratCast]

variable {a b : ℚ}
variable (φ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+*
      ℍ[v.adicCompletion ℚ, algebraMap ℚ (v.adicCompletion ℚ) a, algebraMap ℚ (v.adicCompletion ℚ) b])
  (hφ : ∀ (z : ℍ[ℚ, a, b]) (r : v.adicCompletion ℚ),
      φ (z ⊗ₜ[ℚ] r) = r • (⟨algebraMap ℚ (v.adicCompletion ℚ) z.re, algebraMap ℚ (v.adicCompletion ℚ) z.imI,
        algebraMap ℚ (v.adicCompletion ℚ) z.imJ, algebraMap ℚ (v.adicCompletion ℚ) z.imK⟩ :
          ℍ[v.adicCompletion ℚ, algebraMap ℚ (v.adicCompletion ℚ) a, algebraMap ℚ (v.adicCompletion ℚ) b]))

include hφ in
theorem φ_one_tmul (c : v.adicCompletion ℚ) :
    φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] c) =
      c • (1 : ℍ[v.adicCompletion ℚ, algebraMap ℚ (v.adicCompletion ℚ) a, algebraMap ℚ (v.adicCompletion ℚ) b]) := by
  rw [hφ]; congr 1

include hφ in
theorem nrd_φ_tmul (z : ℍ[ℚ, a, b]) (c : v.adicCompletion ℚ) :
    nrd (φ (z ⊗ₜ[ℚ] c)) = c ^ 2 * algebraMap ℚ (v.adicCompletion ℚ) (nrd z) := by
  rw [hφ, nrd_smul']
  congr 1
  obtain ⟨z₀, z₁, z₂, z₃⟩ := z
  simp only [nrd_mk, map_add, map_sub, map_mul, map_pow]

def Θ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+*
    ℍ[ℚ_[pv], eK v (algebraMap ℚ (v.adicCompletion ℚ) a), eK v (algebraMap ℚ (v.adicCompletion ℚ) b)] :=
  φ.trans (qmapEquiv (eK v).toRingEquiv (algebraMap ℚ (v.adicCompletion ℚ) a) (algebraMap ℚ (v.adicCompletion ℚ) b))

theorem nrd_Θ (x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) : nrd (Θ v φ x) = eK v (nrd (φ x)) := by
  show nrd (qmapEquiv (eK v).toRingEquiv _ _ (φ x)) = _
  rw [nrd_qmapEquiv]; rfl

include hφ in
theorem Θ_one_tmul (c : v.adicCompletion ℚ) :
    Θ v φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] c) =
      (eK v c) • (1 : ℍ[ℚ_[pv], eK v (algebraMap ℚ (v.adicCompletion ℚ) a), eK v (algebraMap ℚ (v.adicCompletion ℚ) b)]) := by
  show qmapEquiv (eK v).toRingEquiv _ _ (φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] c)) = _
  rw [φ_one_tmul v φ hφ, qmapEquiv_apply]
  ext <;> simp

def N (x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) : ℝ := ‖nrd (Θ v φ x)‖

theorem N_mul (x y : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) : N v φ (x * y) = N v φ x * N v φ y := by
  unfold N; rw [map_mul, nrd_mul', norm_mul]

theorem N_one : N v φ 1 = 1 := by
  unfold N; rw [map_one, nrd_one, norm_one]

theorem N_val_mul_N_inv (u : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) :
    N v φ (u : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) * N v φ ((u⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : _) = 1 := by
  rw [← N_mul, Units.mul_inv, N_one]

theorem N_inv (u : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) :
    N v φ ((u⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : _) = (N v φ (u : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ))⁻¹ :=
  eq_inv_of_mul_eq_one_right (N_val_mul_N_inv v φ u)

include hφ in
theorem N_one_tmul (c : v.adicCompletion ℚ) : N v φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] c) = ‖eK v c‖ ^ 2 := by
  unfold N; rw [Θ_one_tmul v φ hφ, nrd_smul', nrd_one, mul_one, norm_pow]

include hφ in
theorem N_ratCast_smul (r : ℚ) (x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) :
    N v φ (r • x) = ‖(r : ℚ_[pv])‖ ^ 2 * N v φ x := by
  rw [ratCast_smul_eq_one_tmul_mul, N_mul, N_one_tmul v φ hφ, eK_algebraMap]

include hφ in
theorem N_tmul_one (z : ℍ[ℚ, a, b]) : N v φ (z ⊗ₜ[ℚ] (1 : v.adicCompletion ℚ)) = ‖((nrd z : ℚ) : ℚ_[pv])‖ := by
  unfold N; rw [nrd_Θ, nrd_φ_tmul v φ hφ, one_pow, one_mul, eK_algebraMap]

end RamTransport
p2m_reactivate "P2MW.S_CerednikDrinfeld_mem_primeHeckeSet_of_nrd_eq_of_forall_finiteAdeleEvalAt_eq.RamHecke.RamTransport"

namespace RamUnif

open QuaternionAlgebra

end RamUnif
p2m_reactivate "P2MW.S_CerednikDrinfeld_mem_primeHeckeSet_of_nrd_eq_of_forall_finiteAdeleEvalAt_eq.RamHecke.RamTransport"

section Frame

open QuaternionAlgebra RamTransport Rat.HeightOneSpectrum

variable {a b : ℚ} (v : HeightOneSpectrum (𝓞 ℚ))
  (φ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+*
      ℍ[v.adicCompletion ℚ, algebraMap ℚ (v.adicCompletion ℚ) a, algebraMap ℚ (v.adicCompletion ℚ) b])
  (hφ : ∀ (z : ℍ[ℚ, a, b]) (r : v.adicCompletion ℚ),
      φ (z ⊗ₜ[ℚ] r) = r • (⟨algebraMap ℚ (v.adicCompletion ℚ) z.re, algebraMap ℚ (v.adicCompletion ℚ) z.imI,
        algebraMap ℚ (v.adicCompletion ℚ) z.imJ, algebraMap ℚ (v.adicCompletion ℚ) z.imK⟩ :
          ℍ[v.adicCompletion ℚ, algebraMap ℚ (v.adicCompletion ℚ) a, algebraMap ℚ (v.adicCompletion ℚ) b]))
  (hdiv : ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ, x ≠ 0 → IsUnit x)
  (S : Submodule ℤ ℍ[ℚ, a, b])
  (hSv : ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ, x ∈ Submodule.localBox S v ↔ N v φ x ≤ 1)

end Frame
p2m_reactivate "P2MW.S_CerednikDrinfeld_mem_primeHeckeSet_of_nrd_eq_of_forall_finiteAdeleEvalAt_eq.RamHecke.RamTransport"

section Coset

open QuaternionAlgebra CerednikDrinfeld

variable {a b : ℚ}

end Coset
p2m_reactivate "P2MW.S_CerednikDrinfeld_mem_primeHeckeSet_of_nrd_eq_of_forall_finiteAdeleEvalAt_eq.RamHecke.RamTransport"

section Main

open QuaternionAlgebra CerednikDrinfeld RamTransport Rat.HeightOneSpectrum

local notation "𝔸f" => FiniteAdeleRing (𝓞 ℚ) ℚ

end Main
p2m_reactivate "P2MW.S_CerednikDrinfeld_mem_primeHeckeSet_of_nrd_eq_of_forall_finiteAdeleEvalAt_eq.RamHecke.RamTransport"

end RamHecke
p2m_reactivate "P2MW.S_CerednikDrinfeld_mem_primeHeckeSet_of_nrd_eq_of_forall_finiteAdeleEvalAt_eq.RamHecke.RamTransport P2MW.S_CerednikDrinfeld_mem_primeHeckeSet_of_nrd_eq_of_forall_finiteAdeleEvalAt_eq.RamHecke"

open QuaternionAlgebra CerednikDrinfeld RamHecke RamHecke.RamTransport Rat.HeightOneSpectrum in
theorem solution
    {a b : ℚ} {p : ℕ} [Fact p.Prime] (hdef : QuaternionAlgebra.IsDefiniteRamifiedExactlyAt a b p)
    (O : Submodule ℤ ℍ[ℚ, a, b]) {M : ℕ} (hO : QuaternionAlgebra.IsEichlerOrder O M) (hpM : ¬ p ∣ M)
    (q : ℕ) [Fact q.Prime] (hqp : q ≠ p) (v : HeightOneSpectrum (𝓞 ℚ)) (hv : ((q : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    (w : (ℍ[ℚ, a, b])ˣ) (hnrd : QuaternionAlgebra.nrd (w : ℍ[ℚ, a, b]) = (p : ℚ))
    (hunit : ∀ u : HeightOneSpectrum (𝓞 ℚ), u ≠ v → ((p : ℕ) : 𝓞 ℚ) ∉ u.asIdeal →
      CerednikDrinfeld.CosetGraph.toLoc u w ∈ Submodule.localBoxUnits O u)
    (t : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (ht : ∀ u : HeightOneSpectrum (𝓞 ℚ), ((q : ℕ) : 𝓞 ℚ) ∉ u.asIdeal →
      Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u (t : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = (w : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (1 : u.adicCompletion ℚ))
    (htv : ∀ u : HeightOneSpectrum (𝓞 ℚ), ((q : ℕ) : 𝓞 ℚ) ∈ u.asIdeal → Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u (t : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1) :
    t ∈ QuaternionAlgebra.primeHeckeSet O p := by
  have hp : p.Prime := Fact.out
  have hq : q.Prime := Fact.out
  have hOo : IsOrder O := hO.isOrder

  set vp : HeightOneSpectrum (𝓞 ℚ) := place p hp with hvpdef
  have hpvp : ((p : ℕ) : 𝓞 ℚ) ∈ vp.asIdeal := q_mem_asIdeal p hp
  have hpv : (primesEquiv (R := 𝓞 ℚ) vp : ℕ) = p := natGenerator_place p hp
  haveI : Fact (Nat.Prime (primesEquiv (R := 𝓞 ℚ) vp : ℕ)) := ⟨(primesEquiv (R := 𝓞 ℚ) vp).2⟩
  have hv_eq : v = place q hq := eq_place_of_mem q hq v hv
  have hq_vp : ((q : ℕ) : 𝓞 ℚ) ∉ vp.asIdeal := by
    intro h
    have e1 := natGenerator_place p hp
    rw [show place p hp = place q hq from eq_place_of_mem q hq _ h, natGenerator_place] at e1
    exact hqp e1
  have hvp_ne_v : vp ≠ v := fun h => hq_vp (h ▸ hv)
  have hp_of_ne : ∀ u : HeightOneSpectrum (𝓞 ℚ), ((p : ℕ) : 𝓞 ℚ) ∈ u.asIdeal → u = vp := fun u hu => eq_place_of_mem p hp u hu

  set K := vp.adicCompletion ℚ with hKdef
  have hdiv : ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] K, x ≠ 0 → IsUnit x := (hdef.2.2 vp).mpr hpvp
  obtain ⟨Λ₁, Λ₂, hΛ₁, hΛ₂, hO12, -⟩ := hO
  obtain ⟨φ, -, hφ⟩ := QuaternionAlgebra.exists_ringEquiv_tensorProduct_forall_one_tmul_of_algEquiv
    (R := ℚ) (S := K) (c₁ := a) (c₂ := (0 : ℚ)) (c₃ := b) (d₁ := algebraMap ℚ K a) (d₂ := (0 : K))
    (d₃ := algebraMap ℚ K b) rfl (map_zero _) rfl
    (AlgEquiv.refl : ℍ[K, algebraMap ℚ K a, algebraMap ℚ K b] ≃ₐ[K] ℍ[K, algebraMap ℚ K a, algebraMap ℚ K b])
  have hφ' : ∀ (z : ℍ[ℚ, a, b]) (r : K),
      φ (z ⊗ₜ[ℚ] r) = r • (⟨algebraMap ℚ K z.re, algebraMap ℚ K z.imI, algebraMap ℚ K z.imJ, algebraMap ℚ K z.imK⟩ :
        ℍ[K, algebraMap ℚ K a, algebraMap ℚ K b]) := by
    intro z r; rw [hφ]; rfl
  have hSv : ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] K, x ∈ Submodule.localBox O vp ↔ N vp φ x ≤ 1 := by
    intro x
    rw [hO12, Submodule.localBox_inf Λ₁ Λ₂ hΛ₁.isOrder.fg hΛ₁.isOrder.spanTop hΛ₂.isOrder.fg hΛ₂.isOrder.spanTop vp,
      ← QuaternionAlgebra.IsMaximalOrder.localBox_eq_localBox_of_forall_isUnit vp hdiv hΛ₁ hΛ₂, inf_idem,
      QuaternionAlgebra.IsMaximalOrder.mem_localBox_iff_nrd_mem_adicCompletionIntegers_of_forall_isUnit hΛ₁ vp hdiv
        φ hφ' x, ← eK_mem_iff, ← nrd_Θ]
    rfl
  set P : ℝ := ((primesEquiv (R := 𝓞 ℚ) vp : ℕ) : ℝ) with hPdef
  have hP1 : (1 : ℝ) < P := by rw [hPdef]; exact_mod_cast (Fact.out : Nat.Prime (primesEquiv (R := 𝓞 ℚ) vp : ℕ)).one_lt
  have hP0 : (0 : ℝ) < P := by linarith
  have hcast : ((p : ℕ) : ℚ_[(primesEquiv (R := 𝓞 ℚ) vp : ℕ)]) = ((primesEquiv (R := 𝓞 ℚ) vp : ℕ) : ℚ_[(primesEquiv (R := 𝓞 ℚ) vp : ℕ)]) :=
    congrArg (Nat.cast : ℕ → ℚ_[(primesEquiv (R := 𝓞 ℚ) vp : ℕ)]) hpv.symm
  have normp : ‖((p : ℚ) : ℚ_[(primesEquiv (R := 𝓞 ℚ) vp : ℕ)])‖ = P⁻¹ := by rw [Rat.cast_natCast, hcast, Padic.norm_p]
  have normpi : ‖(((p : ℚ)⁻¹ : ℚ) : ℚ_[(primesEquiv (R := 𝓞 ℚ) vp : ℕ)])‖ = P := by rw [Rat.cast_inv, norm_inv, normp, inv_inv]

  have hNw : N vp φ ((w : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (1 : K)) = P⁻¹ := by rw [N_tmul_one vp φ hφ', hnrd, normp]
  have htvp : Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] vp (t : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = (w : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (1 : K) := ht vp hq_vp
  have hUvp : ((unitAt vp t : (ℍ[ℚ, a, b] ⊗[ℚ] K)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] K) = (w : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (1 : K) := by
    rw [coe_unitAt]; exact htvp
  have hNti : N vp φ (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] vp ((t⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)) = P := by
    rw [← coe_inv_unitAt, N_inv, hUvp, hNw, inv_inv]

  have mem_box : ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ, x ∈ Submodule.finiteAdeleBox O ↔
      ∀ u, Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u x ∈ Submodule.localBox O u :=
    fun x => mem_finiteAdeleBox_iff O hOo.fg hOo.spanTop x

  have hunit' : ∀ u : HeightOneSpectrum (𝓞 ℚ), ((p : ℕ) : 𝓞 ℚ) ∉ u.asIdeal → ((q : ℕ) : 𝓞 ℚ) ∉ u.asIdeal →
      Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u (t : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) ∈ Submodule.localBox O u ∧
      Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u ((t⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) ∈ Submodule.localBox O u := by
    intro u hpu hqu
    have hne : u ≠ v := fun h => hqu (h ▸ hv)
    have hw := hunit u hne hpu
    rw [Submodule.mem_localBoxUnits_iff] at hw
    have e1 : Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u (t : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = ((CosetGraph.toLoc u w : (CosetGraph.Loc a b u)ˣ) : CosetGraph.Loc a b u) := by
      rw [ht u hqu]; rfl
    have eU : unitAt u t = CosetGraph.toLoc u w := Units.ext (by rw [coe_unitAt]; exact e1)
    refine ⟨by rw [e1]; exact hw.1, ?_⟩
    rw [← coe_inv_unitAt, eU]; exact hw.2
  have hone' : ∀ u : HeightOneSpectrum (𝓞 ℚ), ((q : ℕ) : 𝓞 ℚ) ∈ u.asIdeal →
      Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u (t : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1 ∧
      Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u ((t⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1 := by
    intro u hqu
    refine ⟨htv u hqu, ?_⟩
    have h := congrArg (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u) (show (t : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) * ((t⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1 from Units.mul_inv t)
    rwa [map_mul, map_one, htv u hqu, one_mul] at h
  have hone_mem : ∀ u : HeightOneSpectrum (𝓞 ℚ), (1 : ℍ[ℚ, a, b] ⊗[ℚ] HeightOneSpectrum.adicCompletion ℚ u) ∈ Submodule.localBox O u := fun u => by
    rw [Algebra.TensorProduct.one_def]; exact tmul_one_mem_localBox O u hOo.one_mem
  have hp_le : ∀ u : HeightOneSpectrum (𝓞 ℚ), u.valuation ℚ (p : ℚ) ≤ 1 := fun u => natCast_valuation_le_one u p
  rw [QuaternionAlgebra.mem_primeHeckeSet_iff]
  refine ⟨?_, ?_, ?_, ?_⟩
  ·
    rw [mem_box]; intro u
    by_cases hpu : ((p : ℕ) : 𝓞 ℚ) ∈ u.asIdeal
    · rw [hp_of_ne u hpu, hSv, htvp, hNw]; exact inv_le_one_of_one_le₀ hP1.le
    · by_cases hqu : ((q : ℕ) : 𝓞 ℚ) ∈ u.asIdeal
      · rw [(hone' u hqu).1]; exact hone_mem u
      · exact (hunit' u hpu hqu).1
  ·
    rw [mem_box]; intro u
    rw [map_smul]
    by_cases hpu : ((p : ℕ) : 𝓞 ℚ) ∈ u.asIdeal
    · rw [hp_of_ne u hpu, hSv, N_ratCast_smul vp φ hφ', hNti, normp]
      have : P⁻¹ ^ 2 * P = P⁻¹ := by field_simp
      rw [this]; exact inv_le_one_of_one_le₀ hP1.le
    · refine ratCast_smul_mem_localBox O u ?_ (p : ℚ) (hp_le u)
      by_cases hqu : ((q : ℕ) : 𝓞 ℚ) ∈ u.asIdeal
      · rw [(hone' u hqu).2]; exact hone_mem u
      · exact (hunit' u hpu hqu).2
  ·
    intro H
    have h := (mem_box _).1 H vp
    rw [hSv, hNti] at h
    linarith
  ·
    intro H
    have h := (mem_box _).1 H vp
    rw [map_smul, hSv, N_ratCast_smul vp φ hφ', htvp, hNw, normpi] at h
    have : P ^ 2 * P⁻¹ = P := by field_simp
    rw [this] at h
    linarith
