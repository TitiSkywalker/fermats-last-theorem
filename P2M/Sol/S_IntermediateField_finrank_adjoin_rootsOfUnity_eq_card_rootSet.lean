module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IntermediateField_finrank_adjoin_rootsOfUnity_eq_card_rootSet

set_option autoImplicit false
set_option maxHeartbeats 1600000
open IntermediateField
open Polynomial

theorem solution {F E : Type} [Field F] [Field E] [Algebra F E] [IsAlgClosed E] [CharZero F] (m : ℕ) (hm : 0 < m) (ζ₀ : E)
    (hζ₀ : IsPrimitiveRoot ζ₀ m) :
    Module.finrank F (IntermediateField.adjoin F {ζ : E | ζ ^ m = 1})
      = Fintype.card ((minpoly F ζ₀).rootSet E) := by
  classical
  haveI : NeZero m := ⟨hm.ne'⟩
  have hint : IsIntegral F ζ₀ := IsIntegral.of_pow hm (by rw [hζ₀.pow_eq_one]; exact isIntegral_one)
  have h1 : IntermediateField.adjoin F {ζ : E | ζ ^ m = 1} = F⟮ζ₀⟯ := by
    apply le_antisymm
    · rw [IntermediateField.adjoin_le_iff]
      intro ζ hζ
      obtain ⟨i, -, rfl⟩ := hζ₀.eq_pow_of_pow_eq_one hζ
      exact pow_mem (IntermediateField.mem_adjoin_simple_self F ζ₀) i
    · rw [IntermediateField.adjoin_simple_le_iff]
      exact IntermediateField.subset_adjoin F _ hζ₀.pow_eq_one
  rw [LinearEquiv.finrank_eq (IntermediateField.equivOfEq h1).toLinearEquiv, IntermediateField.adjoin.finrank hint,
    Polynomial.card_rootSet_eq_natDegree (minpoly.irreducible hint).separable (IsAlgClosed.splits _)]

end S_IntermediateField_finrank_adjoin_rootsOfUnity_eq_card_rootSet
end P2MW
end

-- merged from Theorems/Thm_IntermediateField_finrank_adjoin_rootsOfUnity_eq_card_rootSet.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open IntermediateField
theorem IntermediateField.finrank_adjoin_rootsOfUnity_eq_card_rootSet {F E : Type} [Field F] [Field E] [Algebra F E] [IsAlgClosed E] [CharZero F] (m : ℕ) (hm : 0 < m) (ζ₀ : E)
    (hζ₀ : IsPrimitiveRoot ζ₀ m) :
    Module.finrank F (IntermediateField.adjoin F {ζ : E | ζ ^ m = 1})
      = Fintype.card ((minpoly F ζ₀).rootSet E) := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_finrank_adjoin_rootsOfUnity_eq_card_rootSet.solution

end
