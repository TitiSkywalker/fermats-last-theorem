import Theorems.Thm_Ihara_exists_pow_prime_pow_eq_one_of_sl2_stem
import Definitions.Def_SchurMultiplierTrivial
import Mathlib.GroupTheory.Transfer
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Tactic.Group
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.GroupTheory.Coset.Card
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.Data.Int.GCD
import P2M.Util
namespace P2MW.S_Ihara_hasTrivialSchurMultiplier_SL2_ZMod_prime

set_option Elab.async false

section Inl_P2B_TransferSubgroup

namespace Ihara
p2m_export "Ihara" "exists_pow_prime_pow_eq_one_of_sl2_stem HasTrivialSchurMultiplier"
p2m_open "Ihara"

open Subgroup

open scoped commutatorElement

variable {E G : Type*} [Group E] [Group G]

section LocalTriviality

universe u v

variable {E : Type u} {G : Type v} [Group E] [Group G]

end LocalTriviality

end Ihara

end Inl_P2B_TransferSubgroup

section Inl_P2A_SL2Card

namespace Ihara
p2m_export "Ihara" "exists_pow_prime_pow_eq_one_of_sl2_stem HasTrivialSchurMultiplier"
p2m_open "Ihara"

open Matrix

open scoped MatrixGroups

variable (F : Type*) [Field F]

private lemma det_GL_two_surjective :
    Function.Surjective (GeneralLinearGroup.det : GL (Fin 2) F →* Fˣ) := by
  intro u
  have hmul : ∀ x y : F, !![x, 0; 0, 1] * !![y, 0; 0, 1] = !![x * y, 0; 0, 1] := by
    intro x y
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  have hone : (1 : Matrix (Fin 2) (Fin 2) F) = !![1, 0; 0, 1] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp
  refine ⟨⟨!![(u : F), 0; 0, 1], !![((u⁻¹ : Fˣ) : F), 0; 0, 1], ?_, ?_⟩, ?_⟩
  · rw [hmul, hone]
    norm_num
  · rw [hmul, hone]
    norm_num
  · apply Units.ext
    rw [GeneralLinearGroup.val_det_apply]
    show Matrix.det !![(u : F), 0; 0, 1] = (u : F)
    rw [Matrix.det_fin_two_of]
    ring

private lemma card_ker_det_GL_two :
    Nat.card (MonoidHom.ker (GeneralLinearGroup.det : GL (Fin 2) F →* Fˣ)) =
      Nat.card (SpecialLinearGroup (Fin 2) F) := by
  refine (Nat.card_eq_of_bijective
    (fun g : SpecialLinearGroup (Fin 2) F =>
      (⟨SpecialLinearGroup.toGL g, by
        rw [MonoidHom.mem_ker]
        exact SpecialLinearGroup.coeToGL_det g⟩ :
        MonoidHom.ker (GeneralLinearGroup.det : GL (Fin 2) F →* Fˣ)))
    ⟨?_, ?_⟩).symm
  · intro g g' hgg'
    exact SpecialLinearGroup.toGL_injective (Subtype.ext_iff.mp hgg')
  · rintro ⟨A, hA⟩
    rw [MonoidHom.mem_ker] at hA
    have hAdet : (A : Matrix (Fin 2) (Fin 2) F).det = 1 := by
      have := congrArg (Units.val) hA
      rwa [GeneralLinearGroup.val_det_apply, Units.val_one] at this
    refine ⟨⟨(A : Matrix (Fin 2) (Fin 2) F), hAdet⟩, ?_⟩
    apply Subtype.ext
    apply Units.ext
    rfl

end Ihara

end Inl_P2A_SL2Card

section Inl_P2B_Induction

set_option autoImplicit false

namespace Ihara
p2m_export "Ihara" "exists_pow_prime_pow_eq_one_of_sl2_stem HasTrivialSchurMultiplier"
p2m_open "Ihara"

open Matrix
open scoped MatrixGroups

section LevelOne

variable (q : ℕ)

end LevelOne

end Ihara

end Inl_P2B_Induction

