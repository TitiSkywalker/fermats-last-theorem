module
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import P2M.Util
public import P2M.Sol.S_RingHom_exists_comp_algebraMap_eq_of_isIntegral_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem RingHom.exists_comp_algebraMap_eq_of_isIntegral_of_isAlgClosed {A B K : Type*} [CommRing A] [CommRing B] [Algebra A B] [Algebra.IsIntegral A B] [Field K] [IsAlgClosed K] (χ : A →+* K) (hker : RingHom.ker (algebraMap A B) ≤ RingHom.ker χ) : ∃ ψ : B →+* K, ψ.comp (algebraMap A B) = χ := by p2m_exact_reverting @_root_.P2MW.S_RingHom_exists_comp_algebraMap_eq_of_isIntegral_of_isAlgClosed.solution
