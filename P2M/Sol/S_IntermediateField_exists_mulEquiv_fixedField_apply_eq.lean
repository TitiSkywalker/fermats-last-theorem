module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IntermediateField_exists_mulEquiv_fixedField_apply_eq

set_option autoImplicit false

theorem solution
    (E F : Type) [Field E] [Field F] [Algebra E F] [FiniteDimensional E F] [IsGalois E F] (H : Subgroup (F ≃ₐ[E] F)) :
    ∃ Θ : ↥H ≃* (F ≃ₐ[↥(IntermediateField.fixedField H)] F), ∀ (s : ↥H) (y : F), Θ s y = (s : F ≃ₐ[E] F) y := by
  refine ⟨(MulEquiv.subgroupCongr (IntermediateField.fixingSubgroup_fixedField H).symm).trans
    (IntermediateField.fixingSubgroupEquiv (IntermediateField.fixedField H)), fun s y => ?_⟩
  rfl

end S_IntermediateField_exists_mulEquiv_fixedField_apply_eq
end P2MW
end

-- merged from Theorems/Thm_IntermediateField_exists_mulEquiv_fixedField_apply_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IntermediateField.exists_mulEquiv_fixedField_apply_eq
    (E F : Type) [Field E] [Field F] [Algebra E F] [FiniteDimensional E F] [IsGalois E F] (H : Subgroup (F ≃ₐ[E] F)) :
    ∃ Θ : ↥H ≃* (F ≃ₐ[↥(IntermediateField.fixedField H)] F), ∀ (s : ↥H) (y : F), Θ s y = (s : F ≃ₐ[E] F) y := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_exists_mulEquiv_fixedField_apply_eq.solution

end
