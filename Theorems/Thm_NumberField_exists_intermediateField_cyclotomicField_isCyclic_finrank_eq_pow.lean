module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_NumberField_exists_intermediateField_cyclotomicField_isCyclic_finrank_eq_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField

theorem NumberField.exists_intermediateField_cyclotomicField_isCyclic_finrank_eq_pow
    (K : Type*) [Field K] [NumberField K] (p : ℕ) [Fact p.Prime] (a : ℕ) :
    ∃ (k : ℕ) (L : IntermediateField K (CyclotomicField (p ^ k) K)),
      IsGalois K L ∧ IsCyclic (L ≃ₐ[K] L) ∧ Module.finrank K L = p ^ a := by p2m_exact_reverting @_root_.P2MW.S_NumberField_exists_intermediateField_cyclotomicField_isCyclic_finrank_eq_pow.solution
