module
public import Definitions.Def_CuspForm_HeckeAlgebra
public import P2M.Sol.S_CuspForm_exists_mem_heckeAlgebra_qCoeff_one_eq_qCoeff_of_one_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

theorem CuspForm.exists_mem_heckeAlgebra_qCoeff_one_eq_qCoeff_of_one_le (N : ℕ) [NeZero N] (k : ℤ) (hk : 1 ≤ k)
    (n : ℕ) (hn : 0 < n) :
    ∃ t ∈ CuspForm.heckeAlgebra N k (∅ : Set ℕ),
      ∀ f : CuspForm (CongruenceSubgroup.Gamma0 N) k,
        ModularFormClass.qCoeff (t f) 1 = ModularFormClass.qCoeff f n := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_exists_mem_heckeAlgebra_qCoeff_one_eq_qCoeff_of_one_le.solution
