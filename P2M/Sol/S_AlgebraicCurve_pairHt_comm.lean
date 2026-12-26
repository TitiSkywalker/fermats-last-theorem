module
public import Mathlib
public import Definitions.Def_ModularCurve_JZeroHeightForm
public import Theorems.Thm_Height_inv_finrank_mul_logHeight_inclusion
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_pairHt_comm

set_option autoImplicit false

open AlgebraicCurve ModularCurve Finset

noncomputable section

namespace P2MQalg

variable {α : Type*}

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end P2MQalg

namespace P2MQalg

theorem absLogHeight_eq_of_mem {ι : Type} [Fintype ι] (x : ι → AlgebraicClosure ℚ)
    (E' : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ E'] (h : ∀ i, x i ∈ E') :
    absLogHeight x = (Module.finrank ℚ E' : ℝ)⁻¹ * Height.logHeight (fun i => (⟨x i, h i⟩ : E')) := by
  have hle : IntermediateField.adjoin ℚ (Set.range x) ≤ E' :=
    IntermediateField.adjoin_le_iff.mpr (by rintro _ ⟨i, rfl⟩; exact h i)
  haveI := finiteDimensional_adjoin_range x
  unfold absLogHeight
  exact (Height.inv_finrank_mul_logHeight_inclusion (K := IntermediateField.adjoin ℚ (Set.range x))
    (L := E') hle (fun i => ⟨x i, IntermediateField.subset_adjoin ℚ _ ⟨i, rfl⟩⟩)).symm

theorem absLogHeight_neg {ι : Type} [Fintype ι] (x : ι → AlgebraicClosure ℚ) :
    absLogHeight (-x) = absLogHeight x := by
  haveI := finiteDimensional_adjoin_range x
  have hx : ∀ i, x i ∈ IntermediateField.adjoin ℚ (Set.range x) :=
    fun i => IntermediateField.subset_adjoin ℚ _ ⟨i, rfl⟩
  have hnx : ∀ i, (-x) i ∈ IntermediateField.adjoin ℚ (Set.range x) :=
    fun i => neg_mem (hx i)
  rw [absLogHeight_eq_of_mem (-x) _ hnx, absLogHeight_eq_of_mem x _ hx]
  congr 1
  have : (fun i => (⟨(-x) i, hnx i⟩ : IntermediateField.adjoin ℚ (Set.range x)))
      = -(fun i => (⟨x i, hx i⟩ : IntermediateField.adjoin ℚ (Set.range x))) := by
    funext i; apply Subtype.ext; simp
  rw [this, Height.logHeight_neg]

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

theorem chordVec_swap {r : ℕ} (s : Fin r → F) (v w : Place (AlgebraicClosure ℚ) F) :
    chordVec s w v = -chordVec s v w := by
  funext p; simp only [chordVec, Pi.neg_apply]; ring

theorem pairHt_comm {r : ℕ} (s : Fin r → F) (v w : Place (AlgebraicClosure ℚ) F) :
    pairHt s v w = pairHt s w v := by
  unfold pairHt
  rw [P2MQalg.chordVec_swap s v w, P2MQalg.absLogHeight_neg]
  ring

variable {α : Type*}

variable {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F]

end P2MQalg

end

theorem solution {F : Type} [Field F] [Algebra (AlgebraicClosure ℚ) F] {r : ℕ} (s : Fin r → F) (v w : Place (AlgebraicClosure ℚ) F) :
    pairHt s v w = pairHt s w v :=
  P2MQalg.pairHt_comm s v w
