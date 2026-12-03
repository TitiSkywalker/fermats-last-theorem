import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Quantale
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Pi.Interval
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_AutomorphicForm_SatakeCombinationCoeff
import P2M.Util
namespace P2MW.S_AutomorphicForm_SatakeCombination_sum_twistedShell_heckeWord_eq_mul_sum_shell_baseChange_of_lt

set_option autoImplicit false

namespace WInert
open MvPolynomial Finset

noncomputable section

abbrev PX : MvPolynomial (Fin 2) ℂ := X 0
abbrev PY : MvPolynomial (Fin 2) ℂ := X 1

def hp (s : ℕ) : MvPolynomial (Fin 2) ℂ := ∑ i ∈ range (s + 1), PX ^ i * PY ^ (s - i)

theorem hp_zero : hp 0 = 1 := by simp [hp]

theorem hp_one : hp 1 = PX + PY := by
  simp [hp, sum_range_succ]
  ring

theorem mul_hp (s : ℕ) : (PX + PY) * hp (s + 1) = hp (s + 2) + PX * PY * hp s := by
  simp only [hp]
  rw [sum_range_succ' (fun i => PX ^ i * PY ^ (s + 2 - i))]
  have h1 : ∀ i ∈ range (s + 2), PX ^ (i + 1) * PY ^ (s + 2 - (i + 1)) = PX * (PX ^ i * PY ^ (s + 1 - i)) := by
    intro i hi
    have : s + 2 - (i + 1) = s + 1 - i := by omega
    rw [this]; ring
  rw [sum_congr rfl h1, ← mul_sum]
  have h2 : ∀ i ∈ range (s + 1), PX * PY * (PX ^ i * PY ^ (s - i)) = PY * (PX ^ (i+1) * PY ^ (s + 1 - (i + 1))) := by
    intro i hi
    have hi' : i ≤ s := by simpa [mem_range, Nat.lt_succ_iff] using hi
    have : s + 1 - (i + 1) = s - i := by omega
    rw [this]; ring
  rw [mul_sum (range (s+1)), sum_congr rfl h2, ← mul_sum]
  have hS : (∑ i ∈ range (s + 2), PX ^ i * PY ^ (s + 1 - i)) =
      (∑ i ∈ range (s + 1), PX ^ (i + 1) * PY ^ (s + 1 - (i + 1))) + PY ^ (s + 1) := by
    rw [sum_range_succ']; simp
  rw [hS]
  simp only [pow_zero, one_mul, Nat.sub_zero]
  ring

def zS (R : ℂ) : MvPolynomial (Fin 2) ℂ := C R⁻¹ * (PX * PY)

def tS (R : ℂ) : ℕ → MvPolynomial (Fin 2) ℂ
  | 0 => 1
  | 1 => PX + PY
  | (s + 2) => hp (s + 2) - zS R * hp s

theorem tS_zero (R : ℂ) : tS R 0 = 1 := rfl
theorem tS_one (R : ℂ) : tS R 1 = PX + PY := rfl
theorem tS_add_two (R : ℂ) (s : ℕ) : tS R (s + 2) = hp (s + 2) - zS R * hp s := rfl

def wt (R : ℂ) : ℕ → ℂ
  | 0 => 0
  | 1 => R + 1
  | (_ + 2) => R

theorem XY_eq (R : ℂ) (hR : R ≠ 0) : PX * PY = C R * zS R := by
  simp only [zS, ← mul_assoc, ← C_mul, mul_inv_cancel₀ hR, C_1, one_mul]

theorem mul_tS_zero (R : ℂ) : (PX + PY) * tS R 0 = tS R 1 := by simp [tS]

theorem mul_tS_one (R : ℂ) (hR : R ≠ 0) : (PX + PY) * tS R 1 = tS R 2 + C (wt R 1) * zS R * tS R 0 := by
  simp only [tS, wt, hp_zero, mul_one]
  have := mul_hp 0
  rw [hp_one, hp_zero, mul_one] at this
  rw [this, XY_eq R hR, C_add, C_1]
  ring

theorem mul_tS_add_two (R : ℂ) (hR : R ≠ 0) (s : ℕ) :
    (PX + PY) * tS R (s + 2) = tS R (s + 3) + C (wt R (s + 2)) * zS R * tS R (s + 1) := by
  rcases s with _ | s
  · simp only [tS, wt, hp_zero, mul_one]
    have e1 := mul_hp 1
    rw [mul_sub, e1, hp_one, XY_eq R hR]
    ring
  · simp only [tS, wt]
    have e1 := mul_hp (s + 2)
    have e0 := mul_hp s
    rw [mul_sub, e1, show (PX + PY) * (zS R * hp (s+1)) = zS R * ((PX + PY) * hp (s+1)) by ring, e0,
      XY_eq R hR]
    ring

theorem mul_tS (R : ℂ) (hR : R ≠ 0) (s : ℕ) :
    (PX + PY) * tS R s = tS R (s + 1) + C (wt R s) * zS R * tS R (s - 1) := by
  rcases s with _ | _ | s
  · simp [wt, mul_tS_zero]
  · simpa using mul_tS_one R hR
  · simpa using mul_tS_add_two R hR s

section Walk

variable (r : ℕ) (W : ℕ → ℕ → ℕ)
  (h0s : ∀ s : ℕ, W 0 (s + 1) = 0)
  (hroot : ∀ n : ℕ, W (n + 1) 0 = (r + 1) * W n 1)
  (hstep : ∀ n s : ℕ, W (n + 1) (s + 1) = W n s + r * W n (s + 2))

include h0s hstep in
theorem W_eq_zero_of_lt : ∀ n s : ℕ, n < s → W n s = 0 := by
  intro n
  induction n with
  | zero =>
    intro s hs
    obtain ⟨t, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
    exact h0s t
  | succ n ih =>
    intro s hs
    obtain ⟨t, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
    rw [hstep, ih t (by omega), ih (t + 2) (by omega)]
    simp

include h0s hroot hstep in
theorem W_eq_zero_of_odd : ∀ n s : ℕ, (n + s) % 2 = 1 → W n s = 0 := by
  intro n
  induction n with
  | zero =>
    intro s hs
    rcases s with _ | s
    · simp at hs
    · exact h0s s
  | succ n ih =>
    intro s hs
    rcases s with _ | s
    · rw [hroot, ih 1 (by omega)]; simp
    · rw [hstep, ih s (by omega), ih (s + 2) (by omega)]; simp

include hroot hstep in

theorem W_succ_cast (n s : ℕ) :
    ((W (n + 1) s : ℕ) : ℂ) = (if s = 0 then 0 else ((W n (s - 1) : ℕ) : ℂ)) + wt (r : ℂ) (s + 1) * ((W n (s + 1) : ℕ) : ℂ) := by
  rcases s with _ | s
  · rw [hroot]; simp [wt]
  · rw [hstep]; simp [wt]

include h0s hroot hstep in

theorem word_expansion (hr : (r : ℂ) ≠ 0) (h00 : W 0 0 = 1) (n : ℕ) :
    (PX + PY) ^ n = ∑ s ∈ range (n + 1), C ((W n s : ℕ) : ℂ) * zS (r : ℂ) ^ ((n - s) / 2) * tS (r : ℂ) s := by
  induction n with
  | zero => simp [h00, tS_zero]
  | succ n ih =>
    set R : ℂ := (r : ℂ) with hRdef
    have hW0 : ∀ s, n < s → ((W n s : ℕ) : ℂ) = 0 := fun s hs => by
      rw [W_eq_zero_of_lt r W h0s hstep n s hs]; simp

    rw [pow_succ, ih, sum_mul]
    have step1 : ∀ s ∈ range (n + 1),
        C ((W n s : ℕ) : ℂ) * zS R ^ ((n - s) / 2) * tS R s * (PX + PY) =
          C ((W n s : ℕ) : ℂ) * zS R ^ ((n - s) / 2) * tS R (s + 1) +
          C ((W n s : ℕ) : ℂ) * zS R ^ ((n - s) / 2) * (C (wt R s) * zS R * tS R (s - 1)) := by
      intro s hs
      rw [show C ((W n s : ℕ) : ℂ) * zS R ^ ((n - s) / 2) * tS R s * (PX + PY) =
        C ((W n s : ℕ) : ℂ) * zS R ^ ((n - s) / 2) * ((PX + PY) * tS R s) by ring, mul_tS R hr s]
      ring
    rw [sum_congr rfl step1, sum_add_distrib]

    have tgt : ∀ s ∈ range (n + 2),
        C ((W (n + 1) s : ℕ) : ℂ) * zS R ^ ((n + 1 - s) / 2) * tS R s =
          C (if s = 0 then 0 else ((W n (s - 1) : ℕ) : ℂ)) * zS R ^ ((n + 1 - s) / 2) * tS R s +
          C (wt R (s + 1) * ((W n (s + 1) : ℕ) : ℂ)) * zS R ^ ((n + 1 - s) / 2) * tS R s := by
      intro s hs
      rw [W_succ_cast r W hroot hstep n s, C_add]
      ring
    rw [sum_congr rfl tgt, sum_add_distrib]
    congr 1
    ·
      rw [sum_range_succ' (fun s => C (if s = 0 then 0 else ((W n (s - 1) : ℕ) : ℂ)) *
        zS R ^ ((n + 1 - s) / 2) * tS R s)]
      simp only [Nat.succ_ne_zero, if_false, if_true, C_0, zero_mul, add_zero, Nat.add_sub_cancel,
        Nat.add_sub_add_right]
    ·
      rw [sum_range_succ' (fun s => C ((W n s : ℕ) : ℂ) * zS R ^ ((n - s) / 2) *
        (C (wt R s) * zS R * tS R (s - 1)))]
      simp only [wt, C_0, zero_mul, mul_zero, add_zero, Nat.add_sub_cancel]
      rw [sum_range_succ, sum_range_succ, hW0 (n + 1) (by omega), hW0 (n + 2) (by omega)]
      simp only [mul_zero, C_0, zero_mul, add_zero]
      apply sum_congr rfl
      intro s hs
      have hs' : s < n := by simpa using hs
      by_cases hpar : (n + (s + 1)) % 2 = 1
      · rw [W_eq_zero_of_odd r W h0s hroot hstep n (s + 1) hpar]; simp
      · have he : (n - (s + 1)) / 2 + 1 = (n + 1 - s) / 2 := by omega
        rw [← he, pow_succ, C_mul]
        ring

end Walk

section Functional

def ev (u w : ℕ) : Fin 2 →₀ ℕ := Finsupp.single 0 u + Finsupp.single 1 w

@[scoped simp] theorem ev_zero (u w : ℕ) : ev u w 0 = u := by simp [ev]
@[scoped simp] theorem ev_one (u w : ℕ) : ev u w 1 = w := by simp [ev]

def Λ (lam : (Fin 2 →₀ ℕ) → ℂ) : MvPolynomial (Fin 2) ℂ →ₗ[ℂ] ℂ :=
  Finsupp.linearCombination ℂ lam ∘ₗ (AddMonoidAlgebra.coeffLinearEquiv ℂ).toLinearMap

theorem Λ_monomial (lam : (Fin 2 →₀ ℕ) → ℂ) (m : Fin 2 →₀ ℕ) (c : ℂ) :
    Λ lam (monomial m c) = c * lam m := by
  rw [← single_eq_monomial]
  show Finsupp.linearCombination ℂ lam (AddMonoidAlgebra.single m c).coeff = _
  rw [AddMonoidAlgebra.coeff_single, Finsupp.linearCombination_single, smul_eq_mul]

theorem XY_pow_eq_monomial (u w : ℕ) : PX ^ u * PY ^ w = monomial (ev u w) 1 := by
  rw [PX, PY, X_pow_eq_monomial, X_pow_eq_monomial, monomial_mul, one_mul]
  rfl

theorem Λ_C_mul_XY (lam : (Fin 2 →₀ ℕ) → ℂ) (c : ℂ) (u w : ℕ) :
    Λ lam (C c * (PX ^ u * PY ^ w)) = c * lam (ev u w) := by
  rw [XY_pow_eq_monomial, C_mul_monomial, mul_one, Λ_monomial]

def Hsum (lam : (Fin 2 →₀ ℕ) → ℂ) (a s : ℕ) : ℂ := ∑ i ∈ range (s + 1), lam (ev (a + i) (a + s - i))

theorem Hsum_zero (lam : (Fin 2 →₀ ℕ) → ℂ) (a : ℕ) : Hsum lam a 0 = lam (ev a a) := by simp [Hsum]

theorem Hsum_one (lam : (Fin 2 →₀ ℕ) → ℂ) (a : ℕ) :
    Hsum lam a 1 = lam (ev a (a + 1)) + lam (ev (a + 1) a) := by
  simp [Hsum, sum_range_succ]

theorem Hsum_add_two (lam : (Fin 2 →₀ ℕ) → ℂ) (a s : ℕ) :
    Hsum lam a (s + 2) = lam (ev a (a + s + 2)) + Hsum lam (a + 1) s + lam (ev (a + s + 2) a) := by
  unfold Hsum
  rw [sum_range_succ, sum_range_succ']
  have h : ∀ i ∈ range (s + 1),
      lam (ev (a + (i + 1)) (a + (s + 2) - (i + 1))) = lam (ev (a + 1 + i) (a + 1 + s - i)) := by
    intro i hi
    have hi' : i ≤ s := by simpa [Nat.lt_succ_iff] using hi
    have e1 : a + (i + 1) = a + 1 + i := by omega
    have e2 : a + (s + 2) - (i + 1) = a + 1 + s - i := by omega
    rw [e1, e2]
  rw [sum_congr rfl h]
  have e1 : a + (s + 2) - 0 = a + s + 2 := by omega
  have e2 : a + (s + 2) - (s + 2) = a := by omega
  have e3 : a + (s + 2) = a + s + 2 := by omega
  rw [e1, e2, e3, Nat.add_zero]
  ring

theorem zS_pow (R : ℂ) (a : ℕ) : zS R ^ a = C (R⁻¹ ^ a) * (PX * PY) ^ a := by
  rw [zS, mul_pow, C_pow]

theorem Λ_zS_pow_mul_hp (lam : (Fin 2 →₀ ℕ) → ℂ) (R c : ℂ) (a s : ℕ) :
    Λ lam (C c * zS R ^ a * hp s) = c * R⁻¹ ^ a * Hsum lam a s := by
  rw [zS_pow, hp, Hsum, mul_sum, map_sum, mul_sum]
  apply sum_congr rfl
  intro i hi
  have hi' : i ≤ s := by simpa [Nat.lt_succ_iff] using hi
  have : C c * (C (R⁻¹ ^ a) * (PX * PY) ^ a) * (PX ^ i * PY ^ (s - i)) =
      C (c * R⁻¹ ^ a) * (PX ^ (a + i) * PY ^ (a + s - i)) := by
    rw [mul_pow, C_mul, show a + s - i = a + (s - i) by omega, pow_add, pow_add]; ring
  rw [this, Λ_C_mul_XY]

theorem Λ_zS_pow_mul_tS_zero (lam : (Fin 2 →₀ ℕ) → ℂ) (R c : ℂ) (a : ℕ) :
    Λ lam (C c * zS R ^ a * tS R 0) = c * R⁻¹ ^ a * lam (ev a a) := by
  rw [tS_zero, ← hp_zero, Λ_zS_pow_mul_hp, Hsum_zero]

theorem Λ_zS_pow_mul_tS_one (lam : (Fin 2 →₀ ℕ) → ℂ) (R c : ℂ) (a : ℕ) :
    Λ lam (C c * zS R ^ a * tS R 1) = c * R⁻¹ ^ a * (lam (ev a (a + 1)) + lam (ev (a + 1) a)) := by
  rw [tS_one, ← hp_one, Λ_zS_pow_mul_hp, Hsum_one]

theorem Λ_zS_pow_mul_tS_add_two (lam : (Fin 2 →₀ ℕ) → ℂ) (R c : ℂ) (a s : ℕ) :
    Λ lam (C c * zS R ^ a * tS R (s + 2)) =
      c * R⁻¹ ^ a * (lam (ev a (a + s + 2)) + lam (ev (a + s + 2) a) + (1 - R⁻¹) * Hsum lam (a + 1) s) := by
  rw [tS_add_two, mul_sub, map_sub, Λ_zS_pow_mul_hp,
    show C c * zS R ^ a * (zS R * hp s) = C c * zS R ^ (a + 1) * hp s by ring, Λ_zS_pow_mul_hp,
    Hsum_add_two]
  ring

end Functional

section Cells

def ω (R : ℂ) : ℂ := 1 - R⁻¹

def AG (R : ℂ) (d : ℕ) : ℂ := ∑ s ∈ Icc 1 d, (s : ℂ) * R ^ s

def lamB (R : ℂ) (ra rb : ℕ) (e : Fin 2 →₀ ℕ) : ℂ :=
  if e 0 + e 1 = ra + rb then (R ^ ra - R ^ (min (min (e 0) (e 1)) ra)) / 2 else 0

theorem lamB_ev (R : ℂ) (ra rb u w : ℕ) : lamB R ra rb (ev u w) =
    if u + w = ra + rb then (R ^ ra - R ^ (min (min u w) ra)) / 2 else 0 := by
  simp [lamB]

theorem Hsum_lamB_off (R : ℂ) (ra rb a s : ℕ) (h : 2 * a + s ≠ ra + rb) : Hsum (lamB R ra rb) a s = 0 := by
  unfold Hsum
  apply sum_eq_zero
  intro i hi
  have hi' : i ≤ s := by simpa [Nat.lt_succ_iff] using hi
  rw [lamB_ev, if_neg (by omega)]

theorem Hsum_lamB_high (R : ℂ) (ra rb a s : ℕ) (h : ra ≤ a) : Hsum (lamB R ra rb) a s = 0 := by
  unfold Hsum
  apply sum_eq_zero
  intro i hi
  have hi' : i ≤ s := by simpa [Nat.lt_succ_iff] using hi
  rw [lamB_ev]
  split_ifs with h1
  · have : min (min (a + i) (a + s - i)) ra = ra := by omega
    rw [this, sub_self, zero_div]
  · rfl

theorem Hsum_lamB_diag (R : ℂ) (ra rb : ℕ) (hlt : ra < rb) :
    ∀ N a s : ℕ, a + N = ra → 2 * a + s = ra + rb →
      Hsum (lamB R ra rb) a s = (N : ℂ) * R ^ ra - R ^ a * ∑ i ∈ range N, R ^ i := by
  intro N
  induction N with
  | zero =>
    intro a s ha hs
    rw [Hsum_lamB_high R ra rb a s (by omega)]
    simp
  | succ N ih =>
    intro a s ha hs
    obtain ⟨s', rfl⟩ : ∃ s', s = s' + 2 := ⟨s - 2, by omega⟩
    rw [Hsum_add_two, ih (a + 1) s' (by omega) (by omega), lamB_ev, lamB_ev,
      if_pos (by omega), if_pos (by omega)]
    have m1 : min (min a (a + s' + 2)) ra = a := by omega
    have m2 : min (min (a + s' + 2) a) ra = a := by omega
    rw [m1, m2, sum_range_succ', pow_zero]
    simp only [pow_succ, ← sum_mul]
    push_cast
    ring

theorem omega_mul_pow_succ (R : ℂ) (hR : R ≠ 0) (a : ℕ) : (1 - R⁻¹) * R ^ (a + 1) = R ^ a * (R - 1) := by
  field_simp
  ring

theorem lamB_ev_off (R : ℂ) (ra rb u w : ℕ) (h : u + w ≠ ra + rb) : lamB R ra rb (ev u w) = 0 := by
  rw [lamB_ev, if_neg h]

theorem lamB_ev_on (R : ℂ) (ra rb u w : ℕ) (h : u + w = ra + rb) :
    lamB R ra rb (ev u w) = (R ^ ra - R ^ (min (min u w) ra)) / 2 := by
  rw [lamB_ev, if_pos h]

def JδB (R : ℂ) (ra rb a s : ℕ) : ℂ :=
  if 2 * a + s = ra + rb ∧ a < ra then ((ra - a : ℕ) : ℂ) * R ^ (ra - a) * ω R else 0

theorem JδB_on (R : ℂ) (ra rb a s : ℕ) (h1 : 2 * a + s = ra + rb) (h2 : a < ra) :
    JδB R ra rb a s = ((ra - a : ℕ) : ℂ) * R ^ (ra - a) * ω R := by
  rw [JδB, if_pos ⟨h1, h2⟩]

theorem JδB_off (R : ℂ) (ra rb a s : ℕ) (h : ¬ (2 * a + s = ra + rb ∧ a < ra)) : JδB R ra rb a s = 0 := by
  rw [JδB, if_neg h]

theorem evalB (R : ℂ) (hR : R ≠ 0) (ra rb : ℕ) (hlt : ra < rb) (c : ℂ) (a s : ℕ) :
    Λ (lamB R ra rb) (C c * zS R ^ a * tS R s) = c * JδB R ra rb a s := by
  rcases s with _ | _ | s
  · rw [Λ_zS_pow_mul_tS_zero]
    by_cases h : a + a = ra + rb
    · have : min (min a a) ra = ra := by omega
      rw [lamB_ev_on R ra rb a a h, this, sub_self, zero_div, JδB_off R ra rb a 0 (by omega)]; ring
    · rw [lamB_ev_off R ra rb a a h, JδB_off R ra rb a 0 (by omega)]; ring
  · rw [Λ_zS_pow_mul_tS_one]
    by_cases h : a + (a + 1) = ra + rb
    · have m1 : min (min a (a + 1)) ra = ra := by omega
      have m2 : min (min (a + 1) a) ra = ra := by omega
      rw [lamB_ev_on R ra rb _ _ h, lamB_ev_on R ra rb _ _ (by omega), m1, m2,
        JδB_off R ra rb a 1 (by omega)]; ring
    · rw [lamB_ev_off R ra rb _ _ h, lamB_ev_off R ra rb _ _ (by omega), JδB_off R ra rb a 1 (by omega)]
      ring
  · rw [Λ_zS_pow_mul_tS_add_two]
    by_cases h : a + (a + s + 2) = ra + rb
    · by_cases ha : a < ra
      · obtain ⟨N, hN⟩ : ∃ N, a + 1 + N = ra := ⟨ra - a - 1, by omega⟩
        rw [Hsum_lamB_diag R ra rb hlt N (a + 1) s hN (by omega), lamB_ev_on R ra rb _ _ h,
          lamB_ev_on R ra rb _ _ (by omega), JδB_on R ra rb a (s + 2) (by omega) ha]
        have m1 : min (min a (a + s + 2)) ra = a := by omega
        have m2 : min (min (a + s + 2) a) ra = a := by omega
        rw [m1, m2]
        set S := ∑ i ∈ range N, R ^ i with hS
        have key : S * (R - 1) = R ^ N - 1 := geom_sum_mul R N
        have e1 := omega_mul_pow_succ R hR a
        have e2 : (1 - R⁻¹) * ((N : ℂ) * R ^ ra - R ^ (a + 1) * S) =
            (1 - R⁻¹) * (N : ℂ) * R ^ ra - R ^ a * (R ^ N - 1) := by
          rw [← key]; linear_combination (-S) * e1
        rw [e2]
        have hra : ra = a + (N + 1) := by omega
        have hsub : ra - a = N + 1 := by omega
        rw [hsub, hra]
        unfold ω
        rw [inv_pow]
        push_cast
        field_simp
        ring
      · rw [Hsum_lamB_high R ra rb (a + 1) s (by omega), lamB_ev_on R ra rb _ _ h,
          lamB_ev_on R ra rb _ _ (by omega), JδB_off R ra rb a (s + 2) (by omega)]
        have m1 : min (min a (a + s + 2)) ra = ra := by omega
        have m2 : min (min (a + s + 2) a) ra = ra := by omega
        rw [m1, m2]; ring
    · rw [lamB_ev_off R ra rb _ _ h, lamB_ev_off R ra rb _ _ (by omega),
        Hsum_lamB_off R ra rb (a + 1) s (by omega), JδB_off R ra rb a (s + 2) (by omega)]
      ring

end Cells

section Words

variable (p : ℕ) (P : ℂ) (hP : (p : ℂ) = P) (hP0 : P ≠ 0) (W : ℕ → ℕ → ℕ)
  (h00 : W 0 0 = 1) (h0s : ∀ s : ℕ, W 0 (s + 1) = 0)
  (hroot : ∀ n : ℕ, W (n + 1) 0 = (p + 1) * W n 1)
  (hstep : ∀ n s : ℕ, W (n + 1) (s + 1) = W n s + p * W n (s + 2))

include hP hP0 h00 h0s hroot hstep in

theorem Λ_word (lam : (Fin 2 →₀ ℕ) → ℂ) (J : ℕ → ℕ → ℂ)
    (heval : ∀ (c : ℂ) (a s : ℕ), Λ lam (C c * zS P ^ a * tS P s) = c * J a s) (n m : ℕ) :
    Λ lam ((PX + PY) ^ n * zS P ^ m) = ∑ s ∈ range (n + 1), ((W n s : ℕ) : ℂ) * J (m + (n - s) / 2) s := by
  have hp0 : (p : ℂ) ≠ 0 := by rwa [hP]
  rw [word_expansion p W h0s hroot hstep hp0 h00 n, hP, sum_mul, map_sum]
  apply sum_congr rfl
  intro s hs
  rw [show C ((W n s : ℕ) : ℂ) * zS P ^ ((n - s) / 2) * tS P s * zS P ^ m =
      C ((W n s : ℕ) : ℂ) * zS P ^ (m + (n - s) / 2) * tS P s by rw [pow_add]; ring]
  exact heval _ _ _

def JBform (P : ℂ) (ra t : ℕ) (h : ℤ → ℕ → ℂ) : ℂ :=
  ∑ i ∈ Icc 1 ra, (i : ℂ) * P ^ i * (1 - P⁻¹) * h ((ra : ℤ) - i) (t + 2 * i)

include hP hP0 h00 h0s hroot hstep in

theorem perWordB (n m : ℕ) (cell : ℤ → ℕ → ℂ)
    (hcell : ∀ (a : ℤ) (s : ℕ), cell a s = if 2 * a + s = (n : ℤ) + 2 * (m : ℤ) then (W n s : ℂ) else 0)
    (ra rb t : ℕ) (hlt : ra < rb) (ht : ra + t = rb) :
    JBform P ra t cell = Λ (lamB P ra rb) ((PX + PY) ^ n * zS P ^ m) := by
  rw [Λ_word p P hP hP0 W h00 h0s hroot hstep _ _ (evalB P hP0 ra rb hlt) n m, JBform]
  have hind : ∀ i : ℕ, (2 * ((ra : ℤ) - (i : ℤ)) + ((t + 2 * i : ℕ) : ℤ) = (n : ℤ) + 2 * (m : ℤ)) ↔
      (ra + rb = n + 2 * m) := by
    intro i; push_cast; omega
  simp_rw [hcell, hind]
  by_cases hc : ra + rb = n + 2 * m
  · simp only [hc, if_true]
    symm
    apply Finset.sum_bij_ne_zero (fun s _ _ => (s - t) / 2)
    · intro s hs hne
      have hs' : s ≤ n := by simpa [Nat.lt_succ_iff] using hs
      have hW : W n s ≠ 0 := fun h => by simp [h] at hne
      have hJ : JδB P ra rb (m + (n - s) / 2) s ≠ 0 := fun h => by simp [h] at hne
      have hpar : (n + s) % 2 = 0 := by
        by_contra hodd; exact hW (W_eq_zero_of_odd p W h0s hroot hstep n s (by omega))
      have hc2 : 2 * (m + (n - s) / 2) + s = ra + rb ∧ m + (n - s) / 2 < ra := by
        by_contra hno; exact hJ (JδB_off P ra rb _ _ hno)
      simp only [mem_Icc]; omega
    · intro s1 hs1 hne1 s2 hs2 hne2 heq
      have hs1' : s1 ≤ n := by simpa [Nat.lt_succ_iff] using hs1
      have hs2' : s2 ≤ n := by simpa [Nat.lt_succ_iff] using hs2
      have hW1 : W n s1 ≠ 0 := fun h => by simp [h] at hne1
      have hW2 : W n s2 ≠ 0 := fun h => by simp [h] at hne2
      have hJ1 : JδB P ra rb (m + (n - s1) / 2) s1 ≠ 0 := fun h => by simp [h] at hne1
      have hJ2 : JδB P ra rb (m + (n - s2) / 2) s2 ≠ 0 := fun h => by simp [h] at hne2
      have hp1 : (n + s1) % 2 = 0 := by
        by_contra hodd; exact hW1 (W_eq_zero_of_odd p W h0s hroot hstep n s1 (by omega))
      have hp2 : (n + s2) % 2 = 0 := by
        by_contra hodd; exact hW2 (W_eq_zero_of_odd p W h0s hroot hstep n s2 (by omega))
      have hc1 : 2 * (m + (n - s1) / 2) + s1 = ra + rb ∧ m + (n - s1) / 2 < ra := by
        by_contra hno; exact hJ1 (JδB_off P ra rb _ _ hno)
      have hc2' : 2 * (m + (n - s2) / 2) + s2 = ra + rb ∧ m + (n - s2) / 2 < ra := by
        by_contra hno; exact hJ2 (JδB_off P ra rb _ _ hno)
      omega
    · intro i hi hne
      have hi' : 1 ≤ i ∧ i ≤ ra := by simpa [mem_Icc] using hi
      have hW : W n (t + 2 * i) ≠ 0 := fun h => by simp [h] at hne
      have hle : t + 2 * i ≤ n := by
        by_contra hlt'; exact hW (W_eq_zero_of_lt p W h0s hstep n _ (by omega))
      refine ⟨t + 2 * i, by simpa [Nat.lt_succ_iff] using hle, ?_, by omega⟩
      rw [JδB_on P ra rb (m + (n - (t + 2 * i)) / 2) (t + 2 * i) (by omega) (by omega)]
      have e1 : ra - (m + (n - (t + 2 * i)) / 2) = i := by omega
      rw [e1]
      intro h0
      apply hne
      unfold ω at h0
      linear_combination h0
    · intro s hs hne
      have hs' : s ≤ n := by simpa [Nat.lt_succ_iff] using hs
      have hW : W n s ≠ 0 := fun h => by simp [h] at hne
      have hJ : JδB P ra rb (m + (n - s) / 2) s ≠ 0 := fun h => by simp [h] at hne
      have hpar : (n + s) % 2 = 0 := by
        by_contra hodd; exact hW (W_eq_zero_of_odd p W h0s hroot hstep n s (by omega))
      have hc2 : 2 * (m + (n - s) / 2) + s = ra + rb ∧ m + (n - s) / 2 < ra := by
        by_contra hno; exact hJ (JδB_off P ra rb _ _ hno)
      rw [JδB_on P ra rb _ _ hc2.1 hc2.2]
      have e1 : t + 2 * ((s - t) / 2) = s := by omega
      have e2 : ra - (m + (n - s) / 2) = (s - t) / 2 := by omega
      rw [e1, e2]
      unfold ω
      ring
  · simp only [hc, if_false, mul_zero, sum_const_zero]
    symm
    apply sum_eq_zero
    intro s hs
    have hs' : s ≤ n := by simpa [Nat.lt_succ_iff] using hs
    by_cases hpar : (n + s) % 2 = 1
    · rw [W_eq_zero_of_odd p W h0s hroot hstep n s hpar]; simp
    · rw [JδB_off P ra rb _ _ (by omega)]; simp

end Words

section BaseChange

open AutomorphicForm (satakePow)
open AutomorphicForm.SatakeCombination (univWord)

theorem satakePow_newton_aux {A : Type*} [CommRing A] (x y : A) : ∀ n : ℕ,
    satakePow (n + 1) (x + y) (x * y) = x ^ (n + 1) + y ^ (n + 1) ∧
      satakePow (n + 2) (x + y) (x * y) = x ^ (n + 2) + y ^ (n + 2)
  | 0 => by
    refine ⟨by simp, ?_⟩
    rw [AutomorphicForm.satakePow_add_two, AutomorphicForm.satakePow_one, AutomorphicForm.satakePow_zero]
    ring
  | n + 1 => by
    obtain ⟨h1, h2⟩ := satakePow_newton_aux x y n
    refine ⟨h2, ?_⟩
    rw [show n + 1 + 2 = (n + 1) + 2 from rfl, AutomorphicForm.satakePow_add_two,
      show n + 1 + 1 = n + 2 from rfl, h2, h1]
    ring

theorem satakePow_newton {A : Type*} [CommRing A] (x y : A) (n : ℕ) :
    satakePow (n + 1) (x + y) (x * y) = x ^ (n + 1) + y ^ (n + 1) :=
  (satakePow_newton_aux x y n).1

theorem map_satakePow_aux {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (u v : A) : ∀ n : ℕ,
    f (satakePow n u v) = satakePow n (f u) (f v) ∧ f (satakePow (n + 1) u v) = satakePow (n + 1) (f u) (f v)
  | 0 => by
    refine ⟨?_, by simp⟩
    simp only [AutomorphicForm.satakePow_zero]
    exact map_ofNat f 2
  | n + 1 => by
    obtain ⟨h1, h2⟩ := map_satakePow_aux f u v n
    refine ⟨h2, ?_⟩
    rw [show n + 1 + 1 = n + 2 from rfl, AutomorphicForm.satakePow_add_two, AutomorphicForm.satakePow_add_two,
      map_sub, map_mul, map_mul, h2, h1]

theorem map_satakePow {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (u v : A) (n : ℕ) :
    f (satakePow n u v) = satakePow n (f u) (f v) :=
  (map_satakePow_aux f u v n).1

def σS : MvPolynomial (Fin 2) ℂ →ₐ[ℂ] MvPolynomial (Fin 2) ℂ := aeval ![PX + PY, PX * PY]

theorem σS_X0 : σS (X 0) = PX + PY := by simp [σS]
theorem σS_X1 : σS (X 1) = PX * PY := by simp [σS]

theorem σS_univWord (ℓ k j : ℕ) (hℓ : 1 ≤ ℓ) :
    σS (univWord (ℓ - 1) k j) = (PX ^ ℓ + PY ^ ℓ) ^ k * (PX * PY) ^ (ℓ * j) := by
  obtain ⟨L, rfl⟩ : ∃ L, ℓ = L + 1 := ⟨ℓ - 1, by omega⟩
  rw [Nat.add_sub_cancel, univWord, map_mul, map_pow, map_pow, map_pow,
    show (σS (satakePow (L + 1) (X 0) (X 1)) : MvPolynomial (Fin 2) ℂ) =
      satakePow (L + 1) (σS (X 0)) (σS (X 1)) from map_satakePow σS.toRingHom _ _ _,
    σS_X0, σS_X1, satakePow_newton, ← pow_mul]

theorem σS_monomial (e : Fin 2 →₀ ℕ) (c : ℂ) :
    σS (monomial e c) = C c * ((PX + PY) ^ (e 0) * (PX * PY) ^ (e 1)) := by
  rw [σS, aeval_monomial, Finsupp.prod_pow, Fin.prod_univ_two]
  simp [MvPolynomial.algebraMap_eq]

theorem expand_word (ℓ k j : ℕ) :
    expand ℓ ((PX + PY) ^ k * (PX * PY) ^ j) = (PX ^ ℓ + PY ^ ℓ) ^ k * (PX * PY) ^ (ℓ * j) := by
  rw [map_mul, map_pow, map_pow, map_add, map_mul, PX, PY, expand_X, expand_X, ← mul_pow, ← pow_mul]

theorem satake_baseChange (q ℓ k j : ℕ) (hq : (q : ℂ) ≠ 0) (hℓ : 1 ≤ ℓ) :
    ∑ e ∈ (univWord (ℓ - 1) k j).support,
        C ((univWord (ℓ - 1) k j).coeff e * (q : ℂ) ^ (e 1) / (q : ℂ) ^ (ℓ * j)) *
          ((PX + PY) ^ (e 0) * zS (q : ℂ) ^ (e 1)) =
      C (((q : ℂ) ^ (ℓ * j))⁻¹) * expand ℓ ((PX + PY) ^ k * (PX * PY) ^ j) := by
  rw [expand_word, ← σS_univWord ℓ k j hℓ]
  conv_rhs => rw [as_sum (univWord (ℓ - 1) k j)]
  rw [map_sum, mul_sum]
  apply sum_congr rfl
  intro e he
  rw [σS_monomial, zS_pow]
  simp only [C_mul', mul_smul_comm, smul_smul]
  congr 1
  rw [inv_pow]
  field_simp

theorem Λ_expand (lam : (Fin 2 →₀ ℕ) → ℂ) (ℓ : ℕ) (F : MvPolynomial (Fin 2) ℂ) :
    Λ lam (expand ℓ F) = Λ (fun m => lam (ℓ • m)) F := by
  have : (Λ lam).comp (expand ℓ : MvPolynomial (Fin 2) ℂ →ₐ[ℂ] MvPolynomial (Fin 2) ℂ).toLinearMap =
      Λ (fun m => lam (ℓ • m)) := by
    apply MvPolynomial.linearMap_ext
    intro m
    refine LinearMap.ext fun c => ?_
    show Λ lam (expand ℓ (monomial m c)) = Λ (fun m => lam (ℓ • m)) (monomial m c)
    rw [expand_monomial, Λ_monomial, Λ_monomial]
  exact congrArg (fun L => L F) this

theorem Λ_C_mul (lam : (Fin 2 →₀ ℕ) → ℂ) (c : ℂ) (F : MvPolynomial (Fin 2) ℂ) :
    Λ lam (C c * F) = c * Λ lam F := by
  rw [C_mul', map_smul, smul_eq_mul]

theorem ev_smul (ℓ u w : ℕ) : ℓ • ev u w = ev (ℓ * u) (ℓ * w) := by
  simp [ev, smul_add, Finsupp.smul_single]

theorem eq_ev (m : Fin 2 →₀ ℕ) : m = ev (m 0) (m 1) := by
  ext i
  fin_cases i <;> simp

theorem min_mul_left' (ℓ u w : ℕ) : min (ℓ * u) (ℓ * w) = ℓ * min u w := by
  rcases le_total u w with h | h
  · rw [min_eq_left (Nat.mul_le_mul_left ℓ h), min_eq_left h]
  · rw [min_eq_right (Nat.mul_le_mul_left ℓ h), min_eq_right h]

theorem lamB_scale (q : ℂ) (ℓ ρa ρb : ℕ) (hℓ : 1 ≤ ℓ) (m : Fin 2 →₀ ℕ) :
    lamB q (ℓ * ρa) (ℓ * ρb) (ℓ • m) = lamB (q ^ ℓ) ρa ρb m := by
  rw [eq_ev m, ev_smul, lamB_ev, lamB_ev]
  by_cases h : m 0 + m 1 = ρa + ρb
  · rw [if_pos (by rw [← Nat.mul_add, ← Nat.mul_add, h]), if_pos h, min_mul_left', min_mul_left',
      ← pow_mul, ← pow_mul]
  · rw [if_neg, if_neg h]
    intro h'
    rw [← Nat.mul_add, ← Nat.mul_add] at h'
    exact h (Nat.eq_of_mul_eq_mul_left (by omega) h')

section Shell

variable (q ℓ : ℕ) (hq : 1 ≤ q) (hℓ : 1 ≤ ℓ) (d : ℕ) (Pf : ℕ → ℂ) (hP0 : Pf 0 = 1)
  (hP : ∀ i : ℕ, 1 ≤ i → i ≤ d →
    Pf i = ((q : ℂ) ^ ((ℓ - 1) * (i - 1)) * ∑ t ∈ Finset.range ℓ, (q : ℂ) ^ t)⁻¹)
  (hPd : ∀ i : ℕ, d < i → Pf i = 0)

end Shell

theorem ΛB_expand (q : ℂ) (ℓ ρa ρb : ℕ) (hℓ : 1 ≤ ℓ) (F : MvPolynomial (Fin 2) ℂ) :
    Λ (lamB q (ℓ * ρa) (ℓ * ρb)) (expand ℓ F) = Λ (lamB (q ^ ℓ) ρa ρb) F := by
  rw [Λ_expand]
  congr 2
  exact funext (lamB_scale q ℓ ρa ρb hℓ)

end BaseChange

section Assembly

theorem JBform_sum {ι : Type*} (S : Finset ι) (c : ι → ℂ) (g : ι → ℤ → ℕ → ℂ) (P : ℂ) (ra t : ℕ) :
    JBform P ra t (fun a s => ∑ e ∈ S, c e * g e a s) = ∑ e ∈ S, c e * JBform P ra t (g e) := by
  unfold JBform
  simp only [mul_sum]
  rw [sum_comm]
  apply sum_congr rfl; intro e _
  apply sum_congr rfl; intro i _
  ring

end Assembly

end

end WInert
p2m_reactivate "P2MW.S_AutomorphicForm_SatakeCombination_sum_twistedShell_heckeWord_eq_mul_sum_shell_baseChange_of_lt.WInert"

open AutomorphicForm.SatakeCombination (univWord)
open WInert

theorem solution
    (q ℓ : ℕ) (hq : 1 ≤ q) (hℓ : 1 ≤ ℓ)
    (Wq WQ : ℕ → ℕ → ℕ)
    (hq00 : Wq 0 0 = 1) (hq0s : ∀ s : ℕ, Wq 0 (s + 1) = 0)
    (hqroot : ∀ n : ℕ, Wq (n + 1) 0 = (q + 1) * Wq n 1)
    (hqstep : ∀ n s : ℕ, Wq (n + 1) (s + 1) = Wq n s + q * Wq n (s + 2))
    (hQ00 : WQ 0 0 = 1) (hQ0s : ∀ s : ℕ, WQ 0 (s + 1) = 0)
    (hQroot : ∀ n : ℕ, WQ (n + 1) 0 = (q ^ ℓ + 1) * WQ n 1)
    (hQstep : ∀ n s : ℕ, WQ (n + 1) (s + 1) = WQ n s + q ^ ℓ * WQ n (s + 2))
    (k j : ℕ)
    (φ : ℤ → ℕ → ℂ)
    (hφ : ∀ (a : ℤ) (s : ℕ), φ a s = if 2 * a + s = (k : ℤ) + 2 * j then (WQ k s : ℂ) else 0)
    (f : ℤ → ℕ → ℂ)
    (hf : ∀ (a : ℤ) (s : ℕ), f a s =
      ∑ e ∈ (univWord (ℓ - 1) k j).support,
        (univWord (ℓ - 1) k j).coeff e * (q : ℂ) ^ (e 1) / (q : ℂ) ^ (ℓ * j) *
          (if 2 * a + s = (e 0 : ℤ) + 2 * (e 1 : ℤ) then (Wq (e 0) s : ℂ) else 0))
    (ρa ρb : ℕ) (hlt : ρa < ρb) (hρ : ρa + ρb = k + 2 * j) :
    ∑ m ∈ Finset.Icc 1 ρa,
        (ℓ : ℂ) * m * ((q : ℂ) ^ ℓ) ^ m * (1 - ((q : ℂ) ^ ℓ)⁻¹) *
          φ ((ρa : ℤ) - m) (ρb - ρa + 2 * m) =
      (ℓ : ℂ) *
        ∑ i ∈ Finset.Icc 1 (ℓ * ρa),
          (i : ℂ) * (q : ℂ) ^ i * (1 - (q : ℂ)⁻¹) * f (((ℓ * ρa : ℕ) : ℤ) - i) (ℓ * (ρb - ρa) + 2 * i) := by
  have hq0 : (q : ℂ) ≠ 0 := by exact_mod_cast (show q ≠ 0 by omega)
  have hQ0 : (q : ℂ) ^ ℓ ≠ 0 := pow_ne_zero _ hq0
  have hQnat : ((q ^ ℓ : ℕ) : ℂ) = (q : ℂ) ^ ℓ := Nat.cast_pow q ℓ
  have hT : ∑ m ∈ Finset.Icc 1 ρa,
        (ℓ : ℂ) * m * ((q : ℂ) ^ ℓ) ^ m * (1 - ((q : ℂ) ^ ℓ)⁻¹) *
          φ ((ρa : ℤ) - m) (ρb - ρa + 2 * m) = (ℓ : ℂ) * JBform ((q : ℂ) ^ ℓ) ρa (ρb - ρa) φ := by
    unfold JBform
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl; intro m hm; ring
  rw [hT, perWordB (q ^ ℓ) ((q : ℂ) ^ ℓ) hQnat hQ0 WQ hQ00 hQ0s hQroot hQstep k j φ hφ ρa ρb (ρb - ρa) hlt
    (by omega)]
  change _ = (ℓ : ℂ) * JBform (q : ℂ) (ℓ * ρa) (ℓ * (ρb - ρa)) f
  congr 1
  rw [show f = (fun (a : ℤ) (s : ℕ) => ∑ e ∈ (univWord (ℓ - 1) k j).support,
        (univWord (ℓ - 1) k j).coeff e * (q : ℂ) ^ (e 1) / (q : ℂ) ^ (ℓ * j) *
          (if 2 * a + s = (e 0 : ℤ) + 2 * (e 1 : ℤ) then (Wq (e 0) s : ℂ) else 0)) from
      funext fun a => funext fun s => hf a s,
    JBform_sum]
  have hcells : ∀ e ∈ (univWord (ℓ - 1) k j).support,
      (univWord (ℓ - 1) k j).coeff e * (q : ℂ) ^ (e 1) / (q : ℂ) ^ (ℓ * j) *
        JBform (q : ℂ) (ℓ * ρa) (ℓ * (ρb - ρa))
          (fun (a : ℤ) (s : ℕ) => if 2 * a + s = (e 0 : ℤ) + 2 * (e 1 : ℤ) then (Wq (e 0) s : ℂ) else 0) =
      Λ (lamB (q : ℂ) (ℓ * ρa) (ℓ * ρb))
        (MvPolynomial.C ((univWord (ℓ - 1) k j).coeff e * (q : ℂ) ^ (e 1) / (q : ℂ) ^ (ℓ * j)) *
          ((PX + PY) ^ (e 0) * zS (q : ℂ) ^ (e 1))) := by
    intro e he
    rw [perWordB q (q : ℂ) rfl hq0 Wq hq00 hq0s hqroot hqstep (e 0) (e 1) _ (fun a s => rfl) (ℓ * ρa) (ℓ * ρb)
      (ℓ * (ρb - ρa)) (Nat.mul_lt_mul_of_pos_left hlt (by omega)) (by rw [← Nat.mul_add]; congr 1; omega),
      Λ_C_mul]
  rw [Finset.sum_congr rfl hcells, ← map_sum, satake_baseChange q ℓ k j hq0 hℓ, Λ_C_mul, ΛB_expand _ ℓ ρa ρb hℓ,
    zS_pow, show (PX + PY) ^ k * (MvPolynomial.C ((((q : ℂ) ^ ℓ)⁻¹) ^ j) * (PX * PY) ^ j) =
      MvPolynomial.C ((((q : ℂ) ^ ℓ)⁻¹) ^ j) * ((PX + PY) ^ k * (PX * PY) ^ j) by ring,
    Λ_C_mul, pow_mul, inv_pow]
