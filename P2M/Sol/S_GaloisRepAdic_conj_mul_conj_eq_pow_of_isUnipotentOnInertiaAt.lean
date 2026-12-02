import Definitions.Def_GaloisRep_DeformationRingData
import Definitions.Def_GaloisRep_LocalConditions
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.RingTheory.Length
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Valuation.ValuationRing
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.RingTheory.Filtration
import Mathlib.Tactic.Group
import Definitions.Def_GaloisRep_Adic
import Definitions.Def_FLTPrelim_Ramification
import Mathlib.RingTheory.DiscreteValuationRing.Basic
import P2M.Util
namespace P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt

set_option autoImplicit false

open GaloisRep Module

namespace COTGlue

noncomputable abbrev adZero {A : Type} [CommRing A] [IsLocalRing A] (ρ : GaloisRepAdic A) :
    Submodule A (Module.End A ρ.V) :=
  LinearMap.ker (LinearMap.trace A ρ.V)

variable {A : Type} [CommRing A] [IsLocalRing A] (ρ : GaloisRepAdic A) (b : Basis (Fin 2) A ρ.V)

noncomputable abbrev endToMatrix : Module.End A ρ.V ≃ₐ[A] Matrix (Fin 2) (Fin 2) A :=
  LinearMap.toMatrixAlgEquiv b

end COTGlue

namespace WCOTGlueBCore
variable {R : Type} [CommRing R]
def conjAdj (F : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R →ₗ[R] Matrix (Fin 2) (Fin 2) R where
  toFun X := F * X * F.adjugate
  map_add' X Y := by rw [Matrix.mul_add, Matrix.add_mul]
  map_smul' c X := by rw [Matrix.mul_smul, Matrix.smul_mul, RingHom.id_apply]
@[scoped simp] theorem conjAdj_apply (F X : Matrix (Fin 2) (Fin 2) R) : conjAdj F X = F * X * F.adjugate := rfl
end WCOTGlueBCore
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

namespace COTGlue
open WCOTGlueBCore
variable {A : Type} [CommRing A] [IsLocalRing A] (ρ : GaloisRepAdic A) (b : Basis (Fin 2) A ρ.V)

end COTGlue
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

namespace WCOTGlueBCore

variable {R : Type} [CommRing R]

private def _root_.WCOTGlueBCore.sl2M (s t u : R) : Matrix (Fin 2) (Fin 2) R := Matrix.of ![![s, t], ![u, -s]]

p2m_export "WCOTGlueBCore" "sl2M"
end WCOTGlueBCore
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

namespace WCOTGlueBCore

open Polynomial

variable {R : Type} [CommRing R]

theorem sub_one_mul_sub_one_eq_zero_of_charpoly (M : Matrix (Fin 2) (Fin 2) R)
    (h : M.charpoly = (X - 1) ^ 2) : (M - 1) * (M - 1) = 0 := by
  have h0 := M.aeval_self_charpoly
  rw [h, map_pow, map_sub, aeval_X, map_one] at h0
  simpa [sq] using h0

theorem trace_eq_two_of_charpoly (M : Matrix (Fin 2) (Fin 2) R)
    (h : M.charpoly = (X - 1) ^ 2) : M.trace = 2 := by
  have ht := Matrix.trace_eq_neg_charpoly_coeff M
  rw [h] at ht
  have hc : ((X - 1 : Polynomial R) ^ 2).coeff 1 = -2 := by
    rw [sub_sq, mul_one, one_pow]
    simp [coeff_X_pow, coeff_one]
  simp only [Fintype.card_fin] at ht
  rw [hc] at ht
  rw [ht]
  ring

example : (Matrix.of ![![(1 : ℤ), 1], ![0, 1]]).charpoly = (X - 1) ^ 2 := by
  rw [Matrix.charpoly_fin_two]
  simp [Matrix.trace_fin_two, Matrix.det_fin_two]
  ring

end WCOTGlueBCore
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

namespace WCOTDevB6

variable {R : Type} [CommRing R] [NoZeroDivisors R]

private def _root_.WCOTDevB6.sl2M (s t u : R) : Matrix (Fin 2) (Fin 2) R := Matrix.of ![![s, t], ![u, -s]]

p2m_export "WCOTDevB6" "sl2M"

theorem trace_eq_zero_of_mul_self_eq_zero (N : Matrix (Fin 2) (Fin 2) R) (hN : N * N = 0) : N.trace = 0 := by
  have h00 : N 0 0 * N 0 0 + N 0 1 * N 1 0 = 0 := by
    have := congrFun (congrFun hN 0) 0; simpa [Matrix.mul_apply, Fin.sum_univ_two] using this
  have h01 : N 0 0 * N 0 1 + N 0 1 * N 1 1 = 0 := by
    have := congrFun (congrFun hN 0) 1; simpa [Matrix.mul_apply, Fin.sum_univ_two] using this
  have h10 : N 1 0 * N 0 0 + N 1 1 * N 1 0 = 0 := by
    have := congrFun (congrFun hN 1) 0; simpa [Matrix.mul_apply, Fin.sum_univ_two] using this
  have h11 : N 1 0 * N 0 1 + N 1 1 * N 1 1 = 0 := by
    have := congrFun (congrFun hN 1) 1; simpa [Matrix.mul_apply, Fin.sum_univ_two] using this
  rw [Matrix.trace_fin_two]
  by_contra h
  have hb : N 0 1 = 0 := by
    have : N 0 1 * (N 0 0 + N 1 1) = 0 := by rw [← h01]; ring
    exact (mul_eq_zero.mp this).resolve_right h
  have hc : N 1 0 = 0 := by
    have : N 1 0 * (N 0 0 + N 1 1) = 0 := by rw [← h10]; ring
    exact (mul_eq_zero.mp this).resolve_right h
  have ha : N 0 0 = 0 := by
    have : N 0 0 * N 0 0 = 0 := by rw [← h00, hb]; ring
    exact (mul_self_eq_zero.mp this)
  have hd : N 1 1 = 0 := by
    have : N 1 1 * N 1 1 = 0 := by rw [← h11, hc]; ring
    exact (mul_self_eq_zero.mp this)
  exact h (by rw [ha, hd, add_zero])

theorem eq_line_of_unipotent_mul (t : R) (ht : t ≠ 0) (N : Matrix (Fin 2) (Fin 2) R) (hN : N * N = 0)
    (hu : ((1 + sl2M 0 t 0) * (1 + N)).trace = 2) : N = sl2M 0 (N 0 1) 0 := by
  have htrN : N 0 0 + N 1 1 = 0 := by rw [← Matrix.trace_fin_two]; exact trace_eq_zero_of_mul_self_eq_zero N hN
  have htr : ((1 + sl2M 0 t 0) * (1 + N)).trace = 2 + (N 0 0 + N 1 1) + t * N 1 0 := by
    simp [Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two, sl2M, Matrix.one_apply]
    ring
  have hc : N 1 0 = 0 := by
    have : t * N 1 0 = 0 := by
      have h2 := hu; rw [htr, htrN, add_zero] at h2
      simpa using h2
    exact (mul_eq_zero.mp this).resolve_left ht
  have h00 : N 0 0 * N 0 0 + N 0 1 * N 1 0 = 0 := by
    have := congrFun (congrFun hN 0) 0; simpa [Matrix.mul_apply, Fin.sum_univ_two] using this
  have ha : N 0 0 = 0 := by
    have : N 0 0 * N 0 0 = 0 := by rw [← h00, hc]; ring
    exact mul_self_eq_zero.mp this
  have hd : N 1 1 = 0 := by rw [ha, zero_add] at htrN; exact htrN
  ext i j
  fin_cases i <;> fin_cases j <;> simp [sl2M, ha, hc, hd]

end WCOTDevB6
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

namespace WCOTGlueBAdapt

variable {R : Type} [CommRing R]

private def _root_.WCOTGlueBAdapt.sl2M (s t u : R) : Matrix (Fin 2) (Fin 2) R := Matrix.of ![![s, t], ![u, -s]]

p2m_export "WCOTGlueBAdapt" "sl2M"

theorem trace_eq_zero_of_mul_self_eq_zero [NoZeroDivisors R] (N : Matrix (Fin 2) (Fin 2) R) (hN : N * N = 0) :
    N.trace = 0 := by
  have h00 : N 0 0 * N 0 0 + N 0 1 * N 1 0 = 0 := by
    have := congrFun (congrFun hN 0) 0; simpa [Matrix.mul_apply, Fin.sum_univ_two] using this
  have h01 : N 0 0 * N 0 1 + N 0 1 * N 1 1 = 0 := by
    have := congrFun (congrFun hN 0) 1; simpa [Matrix.mul_apply, Fin.sum_univ_two] using this
  have h10 : N 1 0 * N 0 0 + N 1 1 * N 1 0 = 0 := by
    have := congrFun (congrFun hN 1) 0; simpa [Matrix.mul_apply, Fin.sum_univ_two] using this
  have h11 : N 1 0 * N 0 1 + N 1 1 * N 1 1 = 0 := by
    have := congrFun (congrFun hN 1) 1; simpa [Matrix.mul_apply, Fin.sum_univ_two] using this
  rw [Matrix.trace_fin_two]
  by_contra h
  have hb : N 0 1 = 0 := by
    have : N 0 1 * (N 0 0 + N 1 1) = 0 := by rw [← h01]; ring
    exact (mul_eq_zero.mp this).resolve_right h
  have hc : N 1 0 = 0 := by
    have : N 1 0 * (N 0 0 + N 1 1) = 0 := by rw [← h10]; ring
    exact (mul_eq_zero.mp this).resolve_right h
  have ha : N 0 0 = 0 := by
    have : N 0 0 * N 0 0 = 0 := by rw [← h00, hb]; ring
    exact (mul_self_eq_zero.mp this)
  have hd : N 1 1 = 0 := by
    have : N 1 1 * N 1 1 = 0 := by rw [← h11, hc]; ring
    exact (mul_self_eq_zero.mp this)
  exact h (by rw [ha, hd, add_zero])

theorem exists_conj_eq_sl2M [IsDomain R] [ValuationRing R] (M : Matrix (Fin 2) (Fin 2) R)
    (hM : M * M = 0) (hM0 : M ≠ 0) :
    ∃ P : Matrix (Fin 2) (Fin 2) R, IsUnit P.det ∧ ∃ t : R, t ≠ 0 ∧ M * P = P * sl2M 0 t 0 := by

  have htr : M 0 0 + M 1 1 = 0 := by
    rw [← Matrix.trace_fin_two]; exact trace_eq_zero_of_mul_self_eq_zero M hM
  have hd : M 1 1 = -M 0 0 := by rw [← sub_eq_zero, sub_neg_eq_add, add_comm]; exact htr
  have h00 : M 0 0 * M 0 0 + M 0 1 * M 1 0 = 0 := by
    have := congrFun (congrFun hM 0) 0; simpa [Matrix.mul_apply, Fin.sum_univ_two] using this
  have hMe : M = Matrix.of ![![M 0 0, M 0 1], ![M 1 0, -M 0 0]] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [hd]

  rcases ValuationRing.dvd_total (M 0 1) (M 0 0) with ⟨l, hl⟩ | ⟨m, hm⟩
  ·
    by_cases hb : M 0 1 = 0
    ·
      have ha : M 0 0 = 0 := by rw [hl, hb, zero_mul]
      have hc : M 1 0 ≠ 0 := by
        intro hc; apply hM0; rw [hMe]; ext i j; fin_cases i <;> fin_cases j <;> simp [ha, hb, hc]
      refine ⟨Matrix.of ![![0, 1], ![1, 0]], ?_, M 1 0, hc, ?_⟩
      · simp [Matrix.det_fin_two]
      · rw [hMe]; ext i j
        fin_cases i <;> fin_cases j <;> simp [sl2M, Matrix.mul_apply, Fin.sum_univ_two, ha, hb]
    ·
      have hc : M 1 0 = -(l * l * M 0 1) := by
        have : M 0 1 * (M 1 0 + l * l * M 0 1) = 0 := by rw [← h00, hl]; ring
        have h2 := (mul_eq_zero.mp this).resolve_left hb
        exact eq_neg_of_add_eq_zero_left h2
      refine ⟨Matrix.of ![![1, 0], ![-l, 1]], ?_, M 0 1, hb, ?_⟩
      · simp [Matrix.det_fin_two]
      · rw [hMe]; ext i j
        fin_cases i <;> fin_cases j <;>
          simp [sl2M, Matrix.mul_apply, Fin.sum_univ_two, hl, hc] <;> ring
  ·
    by_cases ha : M 0 0 = 0
    ·
      have hb : M 0 1 = 0 := by rw [hm, ha, zero_mul]
      have hc : M 1 0 ≠ 0 := by
        intro hc; apply hM0; rw [hMe]; ext i j; fin_cases i <;> fin_cases j <;> simp [ha, hb, hc]
      refine ⟨Matrix.of ![![0, 1], ![1, 0]], ?_, M 1 0, hc, ?_⟩
      · simp [Matrix.det_fin_two]
      · rw [hMe]; ext i j
        fin_cases i <;> fin_cases j <;> simp [sl2M, Matrix.mul_apply, Fin.sum_univ_two, ha, hb]
    ·
      have hac : M 0 0 = -(m * M 1 0) := by
        have : M 0 0 * (M 0 0 + m * M 1 0) = 0 := by rw [← h00, hm]; ring
        have h2 := (mul_eq_zero.mp this).resolve_left ha
        exact eq_neg_of_add_eq_zero_left h2
      have hc : M 1 0 ≠ 0 := by intro hc; apply ha; rw [hac, hc, mul_zero, neg_zero]
      refine ⟨Matrix.of ![![-m, 1], ![1, 0]], ?_, M 1 0, hc, ?_⟩
      · simp [Matrix.det_fin_two]
      · rw [hMe]; ext i j
        fin_cases i <;> fin_cases j <;>
          simp [sl2M, Matrix.mul_apply, Fin.sum_univ_two, hm, hac]
        all_goals ring

end WCOTGlueBAdapt
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

namespace WCOTGlueBT1

variable {A : Type} [CommRing A] {V : Type} [AddCommGroup V] [Module A V] {n : Type} [Fintype n] [DecidableEq n]

theorem toMatrixAlgEquiv_basis_map (b₀ : Basis n A V) (P : Matrix n n A) (hP : IsUnit P.det)
    (f : Module.End A V) :
    LinearMap.toMatrixAlgEquiv (b₀.map (Matrix.toLinearEquiv b₀ P hP)) f =
      P⁻¹ * LinearMap.toMatrixAlgEquiv b₀ f * P := by
  have hg : ((Matrix.toLinearEquiv b₀ P hP : V ≃ₗ[A] V) : V →ₗ[A] V) = Matrix.toLin b₀ b₀ P :=
    LinearMap.ext fun _ => rfl
  have hgs : ((Matrix.toLinearEquiv b₀ P hP).symm : V →ₗ[A] V) = Matrix.toLin b₀ b₀ P⁻¹ :=
    LinearMap.ext fun _ => rfl
  change LinearMap.toMatrix _ _ f = P⁻¹ * LinearMap.toMatrix b₀ b₀ f * P
  rw [LinearMap.toMatrix_map_left, LinearMap.toMatrix_map_right]
  change LinearMap.toMatrix b₀ b₀
      (((Matrix.toLinearEquiv b₀ P hP).symm : V →ₗ[A] V) * f * ((Matrix.toLinearEquiv b₀ P hP : V ≃ₗ[A] V) : V →ₗ[A] V))
    = _
  rw [LinearMap.toMatrix_mul, LinearMap.toMatrix_mul, hg, hgs, LinearMap.toMatrix_toLin, LinearMap.toMatrix_toLin]

theorem toMatrixAlgEquiv_basis_map_eq (b₀ : Basis n A V) (P : Matrix n n A) (hP : IsUnit P.det)
    (f : Module.End A V) (T : Matrix n n A) (h : LinearMap.toMatrixAlgEquiv b₀ f * P = P * T) :
    LinearMap.toMatrixAlgEquiv (b₀.map (Matrix.toLinearEquiv b₀ P hP)) f = T := by
  rw [toMatrixAlgEquiv_basis_map, Matrix.mul_assoc, h, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hP,
    Matrix.one_mul]

end WCOTGlueBT1
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

namespace WCOTGlueBFinal

open WCOTGlueBCore

variable {R : Type} [CommRing R]

theorem sl2M_B6_eq (s t u : R) : WCOTDevB6.sl2M s t u = sl2M s t u := rfl

theorem sl2M_adapt_eq (s t u : R) : WCOTGlueBAdapt.sl2M s t u = sl2M s t u := rfl

end WCOTGlueBFinal
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

namespace COTGlue

open WCOTGlueBCore Polynomial

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]

end COTGlue
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

namespace WCOTTame3

variable {R : Type} [CommRing R]

theorem eq_zero_of_forall_pow_dvd [IsNoetherianRing R] [IsLocalRing R] (p : R)
    (hp : p ∈ IsLocalRing.maximalIdeal R) (d : R) (h : ∀ k : ℕ, p ^ k ∣ d) : d = 0 := by
  have hmem : d ∈ ⨅ k : ℕ, (IsLocalRing.maximalIdeal R) ^ k := by
    refine Ideal.mem_iInf.mpr fun k => ?_
    obtain ⟨e, rfl⟩ := h k
    exact Ideal.mul_mem_right e _ (Ideal.pow_mem_pow hp k)
  rwa [Ideal.iInf_pow_eq_bot_of_isLocalRing _ (IsLocalRing.maximalIdeal.isMaximal R).ne_top] at hmem

variable {n : Type} [Fintype n] [DecidableEq n] {G : Type} [Group G]

theorem conj_eq_pow_of_tameQ (N : Matrix n n R) (hN : N * N = 0) (hNreg : ∀ a : R, a • N = 0 → a = 0)
    (p : R) (hsep : ∀ d : R, (∀ k : ℕ, p ^ k ∣ d) → d = 0)
    (f : G →* Matrix n n R) (hline : ∀ g, ∃ a : R, f g = 1 + a • N)
    (F F' : Matrix n n R) (κ : G → G) (hκ : ∀ τ, f (κ τ) = F * f τ * F') (q : ℕ) (pn : ℕ → ℕ)
    (hpn : ∀ k, (pn k : R) = p ^ k)
    (htameQ : ∀ k : ℕ, ∀ τ : G, ∃ c ∈ commutator G, ∃ w : G, κ τ = τ ^ q * c * w ^ (pn k)) :
    ∀ τ, F * f τ * F' = (f τ) ^ q := by

  choose a ha using hline
  have hmulN : ∀ x y : R, (1 + x • N) * (1 + y • N) = 1 + (x + y) • N := by
    intro x y
    rw [add_mul, mul_add, mul_add, one_mul, mul_one, one_mul, smul_mul_smul_comm, hN, smul_zero, add_zero, add_smul]
    abel
  have hadd : ∀ g h, a (g * h) = a g + a h := by
    intro g h
    have h1 : f (g * h) = 1 + (a g + a h) • N := by rw [map_mul, ha g, ha h, hmulN]
    rw [ha (g * h)] at h1
    have h2 : (a (g * h) - (a g + a h)) • N = 0 := by rw [sub_smul, sub_eq_zero]; exact add_left_cancel h1
    exact sub_eq_zero.mp (hNreg _ h2)
  have hone : a 1 = 0 := by
    have h1 := hadd 1 1
    rw [mul_one] at h1
    exact add_left_cancel (h1.symm.trans (add_zero _).symm)
  let φ : G →* Multiplicative R :=
    { toFun := fun g => Multiplicative.ofAdd (a g)
      map_one' := by simp [hone]
      map_mul' := fun g h => by simp [hadd, ofAdd_add] }
  have hcomm : ∀ c ∈ commutator G, a c = 0 := by
    intro c hc
    have := Abelianization.commutator_subset_ker φ hc
    rw [MonoidHom.mem_ker] at this
    exact ofAdd_eq_one.mp this
  have hpow : ∀ (w : G) (m : ℕ), a (w ^ m) = (m : R) * a w := by
    intro w m
    induction m with
    | zero => simp [hone]
    | succ m ih => rw [pow_succ, hadd, ih]; push_cast; ring
  have hfpow : ∀ (g : G) (m : ℕ), (f g) ^ m = 1 + ((m : R) * a g) • N := by
    intro g m; rw [← map_pow, ha, hpow]

  intro τ
  set d : R := a (κ τ) - (q : R) * a τ with hd
  have hdvd : ∀ k : ℕ, p ^ k ∣ d := by
    intro k
    obtain ⟨c, hc, w, hw⟩ := htameQ k τ
    have : a (κ τ) = (q : R) * a τ + 0 + (pn k : R) * a w := by
      rw [hw, hadd, hadd, hpow, hcomm c hc, hpow]
    refine ⟨a w, ?_⟩
    rw [hd, this, hpn]; ring
  have hd0 : d = 0 := hsep d hdvd
  have hκa : a (κ τ) = (q : R) * a τ := by rw [← sub_eq_zero]; exact hd0
  rw [← hκ, ha (κ τ), hκa, hfpow]

end WCOTTame3
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

namespace COTGlue

open WCOTGlueBCore Polynomial

theorem conj_pow_aux {G : Type} [Group G] (a w : G) (n : ℕ) : (a⁻¹ * w * a) ^ n = a⁻¹ * w ^ n * a := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, ih, pow_succ]; group

theorem sl2M_smul_eq {R : Type} [CommRing R] (b : R) : sl2M (0 : R) b 0 = b • sl2M 0 1 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [sl2M]

theorem frob_tame_rel {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    (ρ : GaloisRepAdic 𝒪) (q : ℕ)
    (hunip : ∀ P' : ValuationSubring (AlgebraicClosure ℚ), P'.LiesOverPrime q →
      ∀ τ ∈ P'.inertiaSubgroupIn ℚ, LinearMap.charpoly (ρ.ρ τ) = (X - 1) ^ 2)
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime q)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (p : ℕ) (hp𝔪 : (p : 𝒪) ∈ IsLocalRing.maximalIdeal 𝒪)
    (hdivI : ∀ (n : ℕ) (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ), τ ∈ P.inertiaSubgroupIn ℚ →
      ∃ w : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, w ∈ P.inertiaSubgroupIn ℚ ∧
        w ^ (p ^ n) = σ * τ * σ⁻¹ * (τ ^ q)⁻¹)
    (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hτ : τ ∈ P.inertiaSubgroupIn ℚ) :
    ρ.ρ σ * ρ.ρ τ * ρ.ρ σ⁻¹ = ρ.ρ τ ^ q := by
  classical
  set I := P.inertiaSubgroupIn ℚ with hI

  have hconjI : ∀ τ ∈ I, σ * τ * σ⁻¹ ∈ I := by
    intro τ hτ
    obtain ⟨w, hwI, hw⟩ := hdivI 0 τ hτ
    rw [pow_zero, pow_one] at hw
    have : σ * τ * σ⁻¹ = w * τ ^ q := by rw [hw]; group
    rw [this]
    exact I.mul_mem hwI (I.pow_mem hτ q)
  by_cases hram : ∃ τ₀ ∈ I, ρ.ρ τ₀ ≠ 1
  swap
  ·
    simp only [not_exists, not_and, ne_eq, not_not] at hram
    rw [hram τ hτ, one_pow, mul_one, ← map_mul, mul_inv_cancel, map_one]
  obtain ⟨τ₀, hτ₀P, hτ₀ne⟩ := hram

  have hchar : ∀ (b : Basis (Fin 2) 𝒪 ρ.V), ∀ τ ∈ I, (endToMatrix ρ b (ρ.ρ τ)).charpoly = (X - 1) ^ 2 := by
    intro b τ hτ
    rw [show endToMatrix ρ b (ρ.ρ τ) = LinearMap.toMatrix b b (ρ.ρ τ) from rfl, LinearMap.charpoly_toMatrix]
    exact hunip P hP τ hτ
  let b₀ : Basis (Fin 2) 𝒪 ρ.V := Module.finBasisOfFinrankEq 𝒪 ρ.V ρ.finrank_eq
  have hN₀sq : (endToMatrix ρ b₀ (ρ.ρ τ₀) - 1) * (endToMatrix ρ b₀ (ρ.ρ τ₀) - 1) = 0 :=
    sub_one_mul_sub_one_eq_zero_of_charpoly _ (hchar b₀ τ₀ hτ₀P)
  have hN₀ne : endToMatrix ρ b₀ (ρ.ρ τ₀) - 1 ≠ 0 := by
    intro h
    apply hτ₀ne
    apply (endToMatrix ρ b₀).injective
    rw [map_one]
    exact sub_eq_zero.mp h
  obtain ⟨Pm, hPm, t, ht, hconj⟩ := WCOTGlueBAdapt.exists_conj_eq_sl2M _ hN₀sq hN₀ne
  rw [WCOTGlueBFinal.sl2M_adapt_eq] at hconj
  let b : Basis (Fin 2) 𝒪 ρ.V := b₀.map (Matrix.toLinearEquiv b₀ Pm hPm)
  have hT₀b : endToMatrix ρ b (ρ.ρ τ₀) = 1 + sl2M 0 t 0 := by
    apply WCOTGlueBT1.toMatrixAlgEquiv_basis_map_eq b₀ Pm hPm
    change endToMatrix ρ b₀ (ρ.ρ τ₀) * Pm = Pm * (1 + sl2M 0 t 0)
    have h1 : endToMatrix ρ b₀ (ρ.ρ τ₀) = 1 + (endToMatrix ρ b₀ (ρ.ρ τ₀) - 1) := by
      rw [add_comm, sub_add_cancel]
    rw [h1, add_mul, one_mul, hconj, Matrix.mul_add, Matrix.mul_one]

  have hline' : ∀ τ ∈ I, ∃ a : 𝒪, endToMatrix ρ b (ρ.ρ τ) = 1 + a • sl2M 0 1 0 := by
    intro τ hτ
    set T := endToMatrix ρ b (ρ.ρ τ) with hT
    have hT1 : 1 + (T - 1) = T := by rw [add_comm, sub_add_cancel]
    have hN : (T - 1) * (T - 1) = 0 := sub_one_mul_sub_one_eq_zero_of_charpoly _ (hchar b τ hτ)
    have hu : ((1 + WCOTDevB6.sl2M 0 t 0) * (1 + (T - 1))).trace = 2 := by
      rw [hT1, WCOTGlueBFinal.sl2M_B6_eq, hT, ← hT₀b, ← map_mul, ← map_mul]
      exact trace_eq_two_of_charpoly _ (hchar b (τ₀ * τ) (I.mul_mem hτ₀P hτ))
    have key := WCOTDevB6.eq_line_of_unipotent_mul t ht (T - 1) hN hu
    refine ⟨(T - 1) 0 1, ?_⟩
    rw [← sl2M_smul_eq, ← WCOTGlueBFinal.sl2M_B6_eq, ← key, hT1]

  let f : I →* Matrix (Fin 2) (Fin 2) 𝒪 :=
    ((endToMatrix ρ b).toRingEquiv.toMonoidHom.comp ρ.ρ).comp I.subtype
  have hf : ∀ g : I, f g = endToMatrix ρ b (ρ.ρ g) := fun _ => rfl
  have hline : ∀ g : I, ∃ a : 𝒪, f g = 1 + a • sl2M 0 1 0 := fun g => by rw [hf]; exact hline' g g.2
  have hE2 : sl2M (0 : 𝒪) 1 0 * sl2M 0 1 0 = 0 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [sl2M, Matrix.mul_apply, Fin.sum_univ_two]
  have hEreg : ∀ a : 𝒪, a • sl2M (0 : 𝒪) 1 0 = 0 → a = 0 := by
    intro a h
    have := congrFun (congrFun h 0) 1
    simpa [sl2M] using this
  have hsep : ∀ d : 𝒪, (∀ k : ℕ, (p : 𝒪) ^ k ∣ d) → d = 0 := WCOTTame3.eq_zero_of_forall_pow_dvd (p : 𝒪) hp𝔪
  let κ : I → I := fun g => ⟨σ * g * σ⁻¹, hconjI g g.2⟩
  have hκ : ∀ g : I, f (κ g) = endToMatrix ρ b (ρ.ρ σ) * f g * endToMatrix ρ b (ρ.ρ σ⁻¹) := by
    intro g
    rw [hf, hf]
    change endToMatrix ρ b (ρ.ρ (σ * g * σ⁻¹)) = _
    rw [map_mul, map_mul, map_mul, map_mul]
  have htameQ : ∀ (k : ℕ) (g : I), ∃ c ∈ commutator I, ∃ w : I, κ g = g ^ q * c * w ^ (p ^ k) := by
    intro k g
    obtain ⟨w, hwI, hw⟩ := hdivI k g g.2
    refine ⟨1, Subgroup.one_mem _,
      ⟨((g : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) ^ q)⁻¹ * w * (g : _) ^ q,
        I.mul_mem (I.mul_mem (I.inv_mem (I.pow_mem g.2 q)) hwI) (I.pow_mem g.2 q)⟩, ?_⟩
    apply Subtype.ext
    simp only [κ, Subgroup.coe_mul, OneMemClass.coe_one, SubmonoidClass.coe_pow]
    rw [conj_pow_aux, hw]
    group

  have key := WCOTTame3.conj_eq_pow_of_tameQ (sl2M (0 : 𝒪) 1 0) hE2 hEreg (p : 𝒪) hsep f hline
    (endToMatrix ρ b (ρ.ρ σ)) (endToMatrix ρ b (ρ.ρ σ⁻¹)) κ hκ q (fun k => p ^ k) (fun k => by push_cast; rfl)
    htameQ ⟨τ, hτ⟩
  rw [hf] at key
  apply (endToMatrix ρ b).injective
  rw [map_mul, map_mul, map_pow]
  exact key

end COTGlue
p2m_reactivate "P2MW.S_GaloisRepAdic_conj_mul_conj_eq_pow_of_isUnipotentOnInertiaAt.WCOTGlueBCore"

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    (ρ : GaloisRepAdic 𝒪) (q : ℕ)
    (hunip : ∀ P' : ValuationSubring (AlgebraicClosure ℚ), P'.LiesOverPrime q →
      ∀ τ ∈ P'.inertiaSubgroupIn ℚ, LinearMap.charpoly (ρ.ρ τ) = (Polynomial.X - 1) ^ 2)
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime q)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (p : ℕ) (hp𝔪 : (p : 𝒪) ∈ IsLocalRing.maximalIdeal 𝒪)
    (hdivI : ∀ (n : ℕ) (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ), τ ∈ P.inertiaSubgroupIn ℚ →
      ∃ w : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, w ∈ P.inertiaSubgroupIn ℚ ∧
        w ^ (p ^ n) = σ * τ * σ⁻¹ * (τ ^ q)⁻¹)
    (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hτ : τ ∈ P.inertiaSubgroupIn ℚ) :
    ρ.ρ σ * ρ.ρ τ * ρ.ρ σ⁻¹ = ρ.ρ τ ^ q := by
  exact COTGlue.frob_tame_rel ρ q hunip P hP σ p hp𝔪 hdivI τ hτ
