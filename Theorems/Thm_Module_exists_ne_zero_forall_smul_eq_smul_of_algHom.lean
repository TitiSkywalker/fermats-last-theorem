module
public import Mathlib.RingTheory.Finiteness.Defs
public import Mathlib.Algebra.Algebra.Hom
public import P2M.Util
public import P2M.Sol.S_Module_exists_ne_zero_forall_smul_eq_smul_of_algHom
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Module.exists_ne_zero_forall_smul_eq_smul_of_algHom {K A V : Type*} [Field K] [CommRing A] [Algebra K A] [AddCommGroup V] [Module K V] [Module A V] [IsScalarTower K A V] [Module.Finite K V] [FaithfulSMul A V] (χ : A →ₐ[K] K) : ∃ v : V, v ≠ 0 ∧ ∀ a : A, a • v = χ a • v := by p2m_exact_reverting @_root_.P2MW.S_Module_exists_ne_zero_forall_smul_eq_smul_of_algHom.solution
