module
public import Mathlib.NumberTheory.NumberField.Discriminant.Different
public import Mathlib.NumberTheory.Cyclotomic.Discriminant
public import P2M.Util
public import P2M.Sol.S_NumberField_finrank_cyclotomicField_three_eq_one_of_forall_isUnramifiedAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false
open scoped NumberField
theorem NumberField.finrank_cyclotomicField_three_eq_one_of_forall_isUnramifiedAt
    {F : Type*} [Field F] [NumberField F] [Algebra (CyclotomicField 3 ℚ) F]
    (h : ∀ (P : Ideal (𝓞 F)) (_ : P.IsMaximal),
      Algebra.IsUnramifiedAt (𝓞 (CyclotomicField 3 ℚ)) P) :
    Module.finrank (CyclotomicField 3 ℚ) F = 1 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_finrank_cyclotomicField_three_eq_one_of_forall_isUnramifiedAt.solution
