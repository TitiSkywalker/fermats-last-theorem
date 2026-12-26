module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import Theorems.Thm_QuaternionAlgebra_IsMaximalOrder_exists_localBox_iff_generalLinearGroup_conj_mem_adicCompletionIntegers
public import Theorems.Thm_Submodule_localBox_inf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_QuaternionAlgebra_IsMaximalOrder_localBox_eq_or_localBox_eq_of_inf_le_of_localBox_iff_conj_diagonal

set_option autoImplicit false

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField

noncomputable section

namespace EndVertex

scoped macro "fsr" : tactic => `(tactic| first | (ring; done) | (field_simp; done) | (field_simp; ring; done) | (simp; done) | (simp; ring; done))

namespace L2Lift
end L2Lift

section Mat

variable (v : HeightOneSpectrum (𝓞 ℚ))

local notation "K" => v.adicCompletion ℚ
local notation "O" => v.adicCompletionIntegers ℚ
local notation "M2" => Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)

def IsInt (M : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) : Prop :=
  ∀ i j, M i j ∈ v.adicCompletionIntegers ℚ

variable {v}

theorem IsInt.mul {A B : M2} (hA : IsInt v A) (hB : IsInt v B) : IsInt v (A * B) := by
  intro i j
  rw [Matrix.mul_apply, Fin.sum_univ_two]
  exact add_mem (mul_mem (hA i 0) (hB 0 j)) (mul_mem (hA i 1) (hB 1 j))

def S (c : v.adicCompletion ℚ) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := !![c, 0; 0, c]

variable {p : ℕ}

end Mat

end EndVertex
p2m_reactivate "P2MW.S_QuaternionAlgebra_IsMaximalOrder_localBox_eq_or_localBox_eq_of_inf_le_of_localBox_iff_conj_diagonal.EndVertex"

namespace EndVertex

variable {a b : ℚ}

end EndVertex
p2m_reactivate "P2MW.S_QuaternionAlgebra_IsMaximalOrder_localBox_eq_or_localBox_eq_of_inf_le_of_localBox_iff_conj_diagonal.EndVertex"

end
p2m_reactivate "P2MW.S_QuaternionAlgebra_IsMaximalOrder_localBox_eq_or_localBox_eq_of_inf_le_of_localBox_iff_conj_diagonal.EndVertex"
