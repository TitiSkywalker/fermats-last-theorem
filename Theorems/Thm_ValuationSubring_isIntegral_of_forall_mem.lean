module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_isIntegral_of_forall_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem ValuationSubring.isIntegral_of_forall_mem {K F : Type*} [Field K] [Field F] [Algebra K F]
    (V : ValuationSubring K) [Algebra V F] [IsScalarTower V K F] (f : F)
    (h : ∀ B : ValuationSubring F, (∀ x : K, algebraMap K F x ∈ B ↔ x ∈ V) → f ∈ B) :
    IsIntegral V f := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_isIntegral_of_forall_mem.solution
