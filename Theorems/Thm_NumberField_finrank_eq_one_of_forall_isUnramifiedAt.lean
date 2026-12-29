module
public import Mathlib.NumberTheory.NumberField.Discriminant.Different
public import Mathlib.RingTheory.DedekindDomain.Different
public import P2M.Util
public import P2M.Sol.S_NumberField_finrank_eq_one_of_forall_isUnramifiedAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped NumberField in
theorem NumberField.finrank_eq_one_of_forall_isUnramifiedAt
    (K : Type*) [Field K] [NumberField K]
    (H : ∀ (P : Ideal (𝓞 K)) [P.IsMaximal], Algebra.IsUnramifiedAt ℤ P) :
    Module.finrank ℚ K = 1 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_finrank_eq_one_of_forall_isUnramifiedAt.solution
