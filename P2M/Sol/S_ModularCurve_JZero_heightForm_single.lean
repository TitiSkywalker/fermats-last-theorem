module
public import Mathlib
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import Definitions.Def_ModularCurve_JZeroHeightFormPositivity
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_JZero_heightForm_single

set_option autoImplicit false

open AlgebraicCurve ModularCurve Finset

noncomputable section

namespace P2MQalg

variable {α : Type*}

open Classical in

noncomputable def QA (S : Finset α) (x t : α → ℝ) (bb : α × α → ℝ) (γ : ℝ) : ℝ :=
  (γ + (∑ v ∈ S, x v) - 1) * (∑ v ∈ S, x v * t v)
    - (∑ p ∈ S.offDiag, (x p.1 * x p.2) * bb p) / 2
    - (2 - 2 * γ) * (∑ v ∈ S, (x v * (x v - 1) / 2) * t v)

open Classical in

noncomputable def NF (S : Finset α) (x t : α → ℝ) (bb : α × α → ℝ) (γ : ℝ) : ℝ :=
  2 * γ * (∑ v ∈ S, x v ^ 2 * t v) + ∑ p ∈ S.offDiag, x p.1 * x p.2 * (t p.1 + t p.2 - bb p)

open Classical in
theorem sum_offDiag_eq_sub (S : Finset α) (G : α × α → ℝ) :
    ∑ p ∈ S.offDiag, G p = ∑ p ∈ S ×ˢ S, G p - ∑ p ∈ S.diag, G p := by
  rw [← Finset.diag_union_offDiag, Finset.sum_union (Finset.disjoint_diag_offDiag S)]; ring

open Classical in
theorem sum_offDiag_mul_mul_add (S : Finset α) (x t : α → ℝ) :
    ∑ p ∈ S.offDiag, x p.1 * x p.2 * (t p.1 + t p.2)
      = 2 * ((∑ v ∈ S, x v) * (∑ v ∈ S, x v * t v) - ∑ v ∈ S, x v ^ 2 * t v) := by
  rw [sum_offDiag_eq_sub, Finset.sum_product, Finset.sum_diag]
  have e1 : ∑ v ∈ S, ∑ w ∈ S, x v * x w * (t v + t w)
      = (∑ v ∈ S, x v * t v) * (∑ w ∈ S, x w) + (∑ v ∈ S, x v) * (∑ w ∈ S, x w * t w) := by
    rw [Finset.sum_mul, Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun v _ => ?_
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun w _ => by ring
  have e2 : ∑ v ∈ S, x v * x v * (t v + t v) = 2 * ∑ v ∈ S, x v ^ 2 * t v := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun v _ => by ring
  rw [e1, e2]; ring

open Classical in
theorem two_mul_QA (S : Finset α) (x t : α → ℝ) (bb : α × α → ℝ) (γ : ℝ) :
    2 * QA S x t bb γ = NF S x t bb γ := by
  unfold QA NF
  have h3 : ∑ v ∈ S, (x v * (x v - 1) / 2) * t v
      = (∑ v ∈ S, x v ^ 2 * t v - ∑ v ∈ S, x v * t v) / 2 := by
    rw [← Finset.sum_sub_distrib, Finset.sum_div]
    exact Finset.sum_congr rfl fun v _ => by ring
  have h4 : ∑ p ∈ S.offDiag, x p.1 * x p.2 * (t p.1 + t p.2 - bb p)
      = ∑ p ∈ S.offDiag, x p.1 * x p.2 * (t p.1 + t p.2) - ∑ p ∈ S.offDiag, (x p.1 * x p.2) * bb p := by
    rw [← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun p _ => by ring
  rw [h3, h4, sum_offDiag_mul_mul_add]
  ring

open Classical in
theorem NF_singleton (v : α) (x t : α → ℝ) (bb : α × α → ℝ) (γ : ℝ) :
    NF {v} x t bb γ = 2 * γ * (x v ^ 2 * t v) := by
  unfold NF
  simp

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

open Classical in
theorem heightFormAux_eq_QA {r : ℕ} (s : Fin r → F) (γ : ℤ) (b : Place (AlgebraicClosure ℚ) F)
    (D : Divisor (AlgebraicClosure ℚ) F) (S : Finset (Place (AlgebraicClosure ℚ) F))
    (hS : D.support ⊆ S) :
    heightFormAux s γ b D = QA S (fun v => (D v : ℝ)) (baseHt s b) (fun p => pairHt s p.1 p.2) (γ : ℝ) := by
  unfold heightFormAux QA
  rw [Finsupp.sum_of_support_subset D hS (fun _ n => (n : ℝ)) (by intros; simp),
      Finsupp.sum_of_support_subset D hS (fun v n => (n : ℝ) * baseHt s b v) (by intros; simp),
      Finsupp.sum_of_support_subset D hS (fun v n => ((n : ℝ) * ((n : ℝ) - 1) / 2) * baseHt s b v)
        (by intros; simp)]
  rw [Finset.sum_subset (Finset.offDiag_mono hS)
        (f := fun p => ((D p.1 : ℝ) * (D p.2 : ℝ)) * pairHt s p.1 p.2) ?_]
  intro p hp hnp
  rw [Finset.mem_offDiag] at hp hnp
  have : D p.1 = 0 ∨ D p.2 = 0 := by
    by_contra h
    push Not at h
    exact hnp ⟨Finsupp.mem_support_iff.mpr h.1, Finsupp.mem_support_iff.mpr h.2, hp.2.2⟩
  rcases this with h | h <;> simp [h]

open Classical in

theorem two_mul_heightForm_eq_NF {r : ℕ} (s : Fin r → F) (γ : ℤ) (b : Place (AlgebraicClosure ℚ) F)
    (D : Divisor (AlgebraicClosure ℚ) F) (S : Finset (Place (AlgebraicClosure ℚ) F))
    (hS : (D.erase b).support ⊆ S) :
    2 * heightForm s γ b D
      = NF S (fun v => ((D.erase b) v : ℝ)) (baseHt s b) (fun p => pairHt s p.1 p.2) (γ : ℝ) := by
  unfold heightForm
  rw [heightFormAux_eq_QA s γ b _ S hS, two_mul_QA]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

theorem heightForm_single {r : ℕ} (s : Fin r → F) (γ : ℤ) (b : Place (AlgebraicClosure ℚ) F)
    {v : Place (AlgebraicClosure ℚ) F} (hv : v ≠ b) (n : ℤ) :
    heightForm s γ b (Finsupp.single v n) = (γ : ℝ) * (n : ℝ) ^ 2 * baseHt s b v := by
  classical
  have he : (Finsupp.single v n).erase b = Finsupp.single v n := Finsupp.erase_single_ne (Ne.symm hv)
  have hS : ((Finsupp.single v n).erase b).support ⊆ {v} := by
    rw [he]; exact Finsupp.support_single_subset
  have h1 := P2MQalg.two_mul_heightForm_eq_NF s γ b (Finsupp.single v n) {v} hS
  rw [P2MQalg.NF_singleton, he, Finsupp.single_eq_same] at h1
  linarith

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end P2MQalg

namespace P2MQalg
section LevelN
variable (N : ℕ) [NeZero N]

theorem JZero_heightForm_single {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    {v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)} (hv : v ≠ cuspInftyBar N) (n : ℤ) :
    JZero.heightForm N s (Finsupp.single v n)
      = (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ) * (n : ℝ) ^ 2
          * baseHt s (cuspInftyBar N) v := by
  have := P2MQalg.heightForm_single s
    (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℤ) (cuspInftyBar N) hv n
  simp at this
  exact this

end LevelN
end P2MQalg

end

theorem solution (N : ℕ) [NeZero N] {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    {v : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N)} (hv : v ≠ cuspInftyBar N) (n : ℤ) :
    JZero.heightForm N s (Finsupp.single v n)
      = (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ) * (n : ℝ) ^ 2
          * baseHt s (cuspInftyBar N) v :=
  P2MQalg.JZero_heightForm_single N s hv n
