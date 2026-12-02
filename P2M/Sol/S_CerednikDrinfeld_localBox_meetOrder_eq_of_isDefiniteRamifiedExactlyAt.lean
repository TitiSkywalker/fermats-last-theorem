import Mathlib
import Definitions.Def_QuaternionAlgebra_EichlerOrder
import Definitions.Def_QuaternionAlgebra_ClassSetHecke
import Definitions.Def_CerednikDrinfeld_ClassSetGraph
import Definitions.Def_Submodule_LocalBox
import Definitions.Def_Submodule_FiniteAdeleBox
import Theorems.Thm_QuaternionAlgebra_IsOrder_conjByFiniteIdele
import Theorems.Thm_Submodule_mem_localBox_conjByFiniteIdele_iff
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
namespace P2MW.S_CerednikDrinfeld_localBox_meetOrder_eq_of_isDefiniteRamifiedExactlyAt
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

end Places

section Box

variable {D : Type*} [Ring D] [Algebra ℚ D] (Λ : Submodule ℤ D) (v : HeightOneSpectrum (𝓞 ℚ))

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

variable {a b : ℚ}
variable (φ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+*
      ℍ[v.adicCompletion ℚ, algebraMap ℚ (v.adicCompletion ℚ) a, algebraMap ℚ (v.adicCompletion ℚ) b])
  (hφ : ∀ (z : ℍ[ℚ, a, b]) (r : v.adicCompletion ℚ),
      φ (z ⊗ₜ[ℚ] r) = r • (⟨algebraMap ℚ (v.adicCompletion ℚ) z.re, algebraMap ℚ (v.adicCompletion ℚ) z.imI,
        algebraMap ℚ (v.adicCompletion ℚ) z.imJ, algebraMap ℚ (v.adicCompletion ℚ) z.imK⟩ :
          ℍ[v.adicCompletion ℚ, algebraMap ℚ (v.adicCompletion ℚ) a, algebraMap ℚ (v.adicCompletion ℚ) b]))

def Θ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+*
    ℍ[ℚ_[pv], eK v (algebraMap ℚ (v.adicCompletion ℚ) a), eK v (algebraMap ℚ (v.adicCompletion ℚ) b)] :=
  φ.trans (qmapEquiv (eK v).toRingEquiv (algebraMap ℚ (v.adicCompletion ℚ) a) (algebraMap ℚ (v.adicCompletion ℚ) b))

theorem nrd_Θ (x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) : nrd (Θ v φ x) = eK v (nrd (φ x)) := by
  show nrd (qmapEquiv (eK v).toRingEquiv _ _ (φ x)) = _
  rw [nrd_qmapEquiv]; rfl

def N (x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) : ℝ := ‖nrd (Θ v φ x)‖

theorem N_mul (x y : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) : N v φ (x * y) = N v φ x * N v φ y := by
  unfold N; rw [map_mul, nrd_mul', norm_mul]

theorem N_one : N v φ 1 = 1 := by
  unfold N; rw [map_one, nrd_one, norm_one]

theorem N_val_mul_N_inv (u : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) :
    N v φ (u : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) * N v φ ((u⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : _) = 1 := by
  rw [← N_mul, Units.mul_inv, N_one]

theorem N_conj (u : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) (x : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) :
    N v φ ((u : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ) * x * ((u⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)ˣ) : _)) =
      N v φ x := by
  rw [N_mul, N_mul, mul_comm (N v φ (u : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ)), mul_assoc, N_val_mul_N_inv, mul_one]

end RamTransport
p2m_reactivate "P2MW.S_CerednikDrinfeld_localBox_meetOrder_eq_of_isDefiniteRamifiedExactlyAt.RamHecke.RamTransport"

namespace RamUnif

open QuaternionAlgebra

end RamUnif
p2m_reactivate "P2MW.S_CerednikDrinfeld_localBox_meetOrder_eq_of_isDefiniteRamifiedExactlyAt.RamHecke.RamTransport"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_localBox_meetOrder_eq_of_isDefiniteRamifiedExactlyAt.RamHecke.RamTransport"

section Coset

open QuaternionAlgebra CerednikDrinfeld

variable {a b : ℚ}

end Coset
p2m_reactivate "P2MW.S_CerednikDrinfeld_localBox_meetOrder_eq_of_isDefiniteRamifiedExactlyAt.RamHecke.RamTransport"

section Main

open QuaternionAlgebra CerednikDrinfeld RamTransport Rat.HeightOneSpectrum

local notation "𝔸f" => FiniteAdeleRing (𝓞 ℚ) ℚ

end Main
p2m_reactivate "P2MW.S_CerednikDrinfeld_localBox_meetOrder_eq_of_isDefiniteRamifiedExactlyAt.RamHecke.RamTransport"

end RamHecke
p2m_reactivate "P2MW.S_CerednikDrinfeld_localBox_meetOrder_eq_of_isDefiniteRamifiedExactlyAt.RamHecke.RamTransport P2MW.S_CerednikDrinfeld_localBox_meetOrder_eq_of_isDefiniteRamifiedExactlyAt.RamHecke"

open QuaternionAlgebra CerednikDrinfeld RamHecke RamHecke.RamTransport Rat.HeightOneSpectrum in
theorem solution
    {a b : ℚ} {p : ℕ} [Fact p.Prime] (hdef : QuaternionAlgebra.IsDefiniteRamifiedExactlyAt a b p)
    (R : Submodule ℤ ℍ[ℚ, a, b]) {M : ℕ} (hR : QuaternionAlgebra.IsEichlerOrder R M)
    (u : HeightOneSpectrum (𝓞 ℚ)) (hu : ((p : ℕ) : 𝓞 ℚ) ∈ u.asIdeal)
    (m : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
    Submodule.localBox (CerednikDrinfeld.meetOrder R m) u = Submodule.localBox R u := by
  have hRo : IsOrder R := hR.isOrder
  have hRfg := hRo.fg
  have hRsp := hRo.spanTop
  set K := u.adicCompletion ℚ with hKdef
  have hdiv : ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] K, x ≠ 0 → IsUnit x := (hdef.2.2 u).mpr hu
  obtain ⟨Λ₁, Λ₂, hΛ₁, hΛ₂, hR12, -⟩ := hR
  obtain ⟨φ, -, hφ⟩ := QuaternionAlgebra.exists_ringEquiv_tensorProduct_forall_one_tmul_of_algEquiv
    (R := ℚ) (S := K) (c₁ := a) (c₂ := (0 : ℚ)) (c₃ := b) (d₁ := algebraMap ℚ K a) (d₂ := (0 : K))
    (d₃ := algebraMap ℚ K b) rfl (map_zero _) rfl
    (AlgEquiv.refl : ℍ[K, algebraMap ℚ K a, algebraMap ℚ K b] ≃ₐ[K] ℍ[K, algebraMap ℚ K a, algebraMap ℚ K b])
  have hφ' : ∀ (z : ℍ[ℚ, a, b]) (r : K),
      φ (z ⊗ₜ[ℚ] r) = r • (⟨algebraMap ℚ K z.re, algebraMap ℚ K z.imI, algebraMap ℚ K z.imJ, algebraMap ℚ K z.imK⟩ :
        ℍ[K, algebraMap ℚ K a, algebraMap ℚ K b]) := by
    intro z r; rw [hφ]; rfl
  have hSv : ∀ x : ℍ[ℚ, a, b] ⊗[ℚ] K, x ∈ Submodule.localBox R u ↔ N u φ x ≤ 1 := by
    intro x
    rw [hR12, Submodule.localBox_inf Λ₁ Λ₂ hΛ₁.isOrder.fg hΛ₁.isOrder.spanTop hΛ₂.isOrder.fg hΛ₂.isOrder.spanTop u,
      ← QuaternionAlgebra.IsMaximalOrder.localBox_eq_localBox_of_forall_isUnit u hdiv hΛ₁ hΛ₂, inf_idem,
      QuaternionAlgebra.IsMaximalOrder.mem_localBox_iff_nrd_mem_adicCompletionIntegers_of_forall_isUnit hΛ₁ u hdiv
        φ hφ' x, ← eK_mem_iff, ← nrd_Θ]
    rfl
  have hc : IsOrder (Submodule.conjByFiniteIdele R m) := IsOrder.conjByFiniteIdele R hRo m
  rw [show meetOrder R m = R ⊓ Submodule.conjByFiniteIdele R m from rfl,
    Submodule.localBox_inf R (Submodule.conjByFiniteIdele R m) hRfg hRsp hc.fg hc.spanTop u]
  refine le_antisymm inf_le_left (le_inf le_rfl ?_)
  intro x hx
  rw [Submodule.mem_localBox_conjByFiniteIdele_iff R hRfg hRsp m u x]
  have i3 : Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u (m : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) *
      Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u ((m⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) = 1 := by rw [← map_mul, Units.mul_inv, map_one]
  refine ⟨Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u ((m⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) * x *
      Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u (m : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ), ?_, ?_⟩
  · rw [hSv]
    have e : N u φ (Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u ((m⁻¹ : (ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) * x *
        Submodule.finiteAdeleEvalAt ℍ[ℚ, a, b] u (m : ℍ[ℚ, a, b] ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ)) = N u φ x := by
      have := N_conj u φ ((unitAt u m)⁻¹) x
      rw [inv_inv, coe_inv_unitAt, coe_unitAt] at this
      exact this
    rw [e]; exact (hSv x).1 hx
  · rw [← mul_assoc, ← mul_assoc, i3, one_mul, mul_assoc, i3, mul_one]
