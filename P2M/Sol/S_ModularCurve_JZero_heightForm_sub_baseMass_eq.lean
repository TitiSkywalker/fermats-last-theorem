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
namespace P2MW.S_ModularCurve_JZero_heightForm_sub_baseMass_eq

set_option autoImplicit false

open AlgebraicCurve ModularCurve Finset

noncomputable section

namespace P2MQalg

variable {α : Type*}

open Classical in
theorem sum_offDiag_eq_sub (S : Finset α) (G : α × α → ℝ) :
    ∑ p ∈ S.offDiag, G p = ∑ p ∈ S ×ˢ S, G p - ∑ p ∈ S.diag, G p := by
  rw [← Finset.diag_union_offDiag, Finset.sum_union (Finset.disjoint_diag_offDiag S)]; ring

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end P2MQalg

namespace P2MQalg

variable {α : Type*}

open Classical in
theorem sum_offDiag_eq_sum_erase' (S : Finset α) (G : α × α → ℝ) :
    ∑ p ∈ S.offDiag, G p = ∑ v ∈ S, ∑ w ∈ S.erase v, G (v, w) := by
  rw [sum_offDiag_eq_sub, Finset.sum_product, Finset.sum_diag, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun v hv => ?_
  rw [Finset.sum_erase_eq_sub hv]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

theorem offDiag_pairHt_eq_sum_sum {r : ℕ} (s : Fin r → F) (D : Divisor (AlgebraicClosure ℚ) F) :
    (∑ p ∈ D.support.offDiag, ((D p.1 : ℝ) * (D p.2 : ℝ)) * pairHt s p.1 p.2)
      = D.sum fun v n => (D.erase v).sum fun w k => (n : ℝ) * (k : ℝ) * pairHt s v w := by
  classical
  rw [sum_offDiag_eq_sum_erase']
  simp only [Finsupp.sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [Finsupp.support_erase]
  exact Finset.sum_congr rfl fun w hw => by rw [Finsupp.erase_ne (Finset.ne_of_mem_erase hw)]

theorem heightForm_eq_sum_weight_mul_baseHt_sub {r : ℕ} (s : Fin r → F) (γ : ℤ)
    (b : Place (AlgebraicClosure ℚ) F) (D : Divisor (AlgebraicClosure ℚ) F) :
    heightForm s γ b D
      = ((D.erase b).sum fun v n =>
          (((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 1) * (n : ℝ)
            + (2 * (γ : ℝ) - 2) * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s b v)
        - ((D.erase b).sum fun v n => ((D.erase b).erase v).sum fun w k =>
            (n : ℝ) * (k : ℝ) * pairHt s v w) / 2 := by
  classical
  unfold heightForm heightFormAux
  rw [offDiag_pairHt_eq_sum_sum]
  have hW : ((D.erase b).sum fun v n =>
          (((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 1) * (n : ℝ)
            + (2 * (γ : ℝ) - 2) * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s b v)
      = ((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 1)
          * ((D.erase b).sum fun v n => (n : ℝ) * baseHt s b v)
        + (2 * (γ : ℝ) - 2) * ((D.erase b).sum fun v n => ((n : ℝ) * ((n : ℝ) - 1) / 2) * baseHt s b v) := by
    simp only [Finsupp.sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun v _ => by ring
  rw [hW]; ring

theorem heightForm_sub_sum_mul_baseHt_eq {r : ℕ} (s : Fin r → F) (γ : ℤ)
    (b : Place (AlgebraicClosure ℚ) F) (D : Divisor (AlgebraicClosure ℚ) F) :
    heightForm s γ b D - ((D.erase b).sum fun v n => (n : ℝ) * baseHt s b v)
      = ((D.erase b).sum fun v n =>
          (((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 2) * (n : ℝ)
            + (2 * (γ : ℝ) - 2) * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s b v)
        - ((D.erase b).sum fun v n => ((D.erase b).erase v).sum fun w k =>
            (n : ℝ) * (k : ℝ) * pairHt s v w) / 2 := by
  classical
  rw [heightForm_eq_sum_weight_mul_baseHt_sub]
  have : ((D.erase b).sum fun v n =>
          (((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 2) * (n : ℝ)
            + (2 * (γ : ℝ) - 2) * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s b v)
      = ((D.erase b).sum fun v n =>
          (((γ : ℝ) + ((D.erase b).sum fun _ k => (k : ℝ)) - 1) * (n : ℝ)
            + (2 * (γ : ℝ) - 2) * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s b v)
        - ((D.erase b).sum fun v n => (n : ℝ) * baseHt s b v) := by
    simp only [Finsupp.sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun v _ => by ring
  rw [this]; ring

section LevelN3
variable (N : ℕ) [NeZero N]

theorem JZero_offBaseMass_cast (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    (JZero.offBaseMass N D : ℝ) = (D.erase (cuspInftyBar N)).sum fun _ k => (k : ℝ) := by
  simp only [JZero.offBaseMass, Finsupp.sum, Int.cast_sum]

theorem JZero_heightForm_sub_baseMass_eq {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    JZero.heightForm N s D - JZero.baseMass N s D
      = ((D.erase (cuspInftyBar N)).sum fun v n =>
          (((genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ)
              + (JZero.offBaseMass N D : ℝ) - 2) * (n : ℝ)
            + (2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ) - 2)
              * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s (cuspInftyBar N) v)
        - ((D.erase (cuspInftyBar N)).sum fun v n => ((D.erase (cuspInftyBar N)).erase v).sum fun w k =>
            (n : ℝ) * (k : ℝ) * pairHt s v w) / 2 := by
  rw [JZero_offBaseMass_cast]
  exact heightForm_sub_sum_mul_baseHt_eq s _ _ D

end LevelN3
end P2MQalg

end

theorem solution (N : ℕ) [NeZero N] {r : ℕ} (s : Fin r → modularFunctionFieldBar N)
    (D : Divisor (AlgebraicClosure ℚ) (modularFunctionFieldBar N)) :
    JZero.heightForm N s D - JZero.baseMass N s D
      = ((D.erase (cuspInftyBar N)).sum fun v n =>
          (((genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ)
              + (JZero.offBaseMass N D : ℝ) - 2) * (n : ℝ)
            + (2 * (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N) : ℝ) - 2)
              * ((n : ℝ) * ((n : ℝ) - 1) / 2)) * baseHt s (cuspInftyBar N) v)
        - ((D.erase (cuspInftyBar N)).sum fun v n => ((D.erase (cuspInftyBar N)).erase v).sum fun w k =>
            (n : ℝ) * (k : ℝ) * pairHt s v w) / 2 :=
  P2MQalg.JZero_heightForm_sub_baseMass_eq N s D
