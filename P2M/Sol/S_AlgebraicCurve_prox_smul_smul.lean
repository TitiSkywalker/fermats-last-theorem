module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_ChordalProximity
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_prox_smul_smul

set_option autoImplicit false

open AlgebraicCurve

namespace P2MCH

theorem bddAbove_range {ι : Type*} [Fintype ι] (f : ι → ℝ) : BddAbove (Set.range f) :=
  (Set.finite_range f).bddAbove

theorem le_ciSup_fin {ι : Type*} [Fintype ι] (f : ι → ℝ) (i : ι) : f i ≤ ⨆ j, f j :=
  le_ciSup (bddAbove_range f) i

variable {K : Type*} [Field K] (μ : AbsoluteValue K ℝ)

theorem iSup_smul {r : ℕ} (x : Fin r → K) (c : K) :
    (⨆ l, μ ((c • x) l)) = μ c * ⨆ l, μ (x l) := by
  rcases isEmpty_or_nonempty (Fin r) with h | h
  · simp
  · rw [Real.mul_iSup_of_nonneg (μ.nonneg c)]
    congr 1; funext l; rw [Pi.smul_apply, smul_eq_mul, map_mul]

theorem iSup_minor_smul {r : ℕ} (x v : Fin r → K) (c d : K) :
    (⨆ p : Fin r × Fin r, μ ((c • x) p.1 * (d • v) p.2 - (c • x) p.2 * (d • v) p.1))
      = μ c * μ d * ⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1) := by
  rcases isEmpty_or_nonempty (Fin r × Fin r) with h | h
  · simp
  · rw [Real.mul_iSup_of_nonneg (mul_nonneg (μ.nonneg c) (μ.nonneg d))]
    congr 1; funext p
    simp only [Pi.smul_apply]
    rw [← map_mul, ← map_mul]; congr 1; ring

theorem iSup_pos_of_ne_zero {ι : Type*} [Fintype ι] (f : ι → ℝ) (hf : ∀ i, 0 ≤ f i) (h : (⨆ i, f i) ≠ 0) :
    ∃ i, 0 < f i := by
  by_contra hall
  push Not at hall
  apply h
  rcases isEmpty_or_nonempty ι with he | hne
  · exact Real.iSup_of_isEmpty f
  · exact le_antisymm (ciSup_le fun i => hall i) (le_trans (hf (Classical.arbitrary ι)) (le_ciSup_fin f _))

theorem prox_smul_smul {r : ℕ} (x v : Fin r → K) {c d : K} (hc : c ≠ 0) (hd : d ≠ 0)
    (h : (⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1)) ≠ 0) :
    prox μ (c • x) (d • v) = prox μ x v := by
  obtain ⟨p, hp⟩ := iSup_pos_of_ne_zero _ (fun p => μ.nonneg _) h
  have hx0 : (⨆ l, μ (x l)) ≠ 0 := by
    intro h0
    have hx : ∀ l, x l = 0 := fun l => by
      have := le_ciSup_fin (fun l => μ (x l)) l; rw [h0] at this
      exact (AbsoluteValue.eq_zero μ).mp (le_antisymm this (μ.nonneg _))
    simp [hx] at hp
  have hv0 : (⨆ l, μ (v l)) ≠ 0 := by
    intro h0
    have hv : ∀ l, v l = 0 := fun l => by
      have := le_ciSup_fin (fun l => μ (v l)) l; rw [h0] at this
      exact (AbsoluteValue.eq_zero μ).mp (le_antisymm this (μ.nonneg _))
    simp [hv] at hp
  have hc' : μ c ≠ 0 := (AbsoluteValue.ne_zero_iff μ).mpr hc
  have hd' : μ d ≠ 0 := (AbsoluteValue.ne_zero_iff μ).mpr hd
  unfold prox
  rw [iSup_smul μ x c, iSup_smul μ v d, iSup_minor_smul μ x v c d,
    Real.log_mul hc' hx0, Real.log_mul hd' hv0, Real.log_mul (mul_ne_zero hc' hd') h, Real.log_mul hc' hd']
  ring

end P2MCH

open AlgebraicCurve in
theorem solution {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) {r : ℕ}
    (x v : Fin r → K) {c d : K} (hc : c ≠ 0) (hd : d ≠ 0)
    (h : (⨆ p : Fin r × Fin r, μ (x p.1 * v p.2 - x p.2 * v p.1)) ≠ 0) :
    prox μ (c • x) (d • v) = prox μ x v :=
  P2MCH.prox_smul_smul μ x v hc hd h
