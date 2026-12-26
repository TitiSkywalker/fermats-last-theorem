module
public import Mathlib
public import Definitions.Def_HopfAlgebra_HopfKer
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_exists_algHom_comp_hopfKer_val_eq_of_surjective_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w

theorem HopfAlgebra.exists_algHom_comp_hopfKer_val_eq_of_surjective_of_isAlgClosed
    {K : Type u} [Field K] {A : Type v} [CommRing A] [HopfAlgebra K A] [Module.Finite K A]
    [Coalgebra.IsCocomm K A]
    {Ā : Type w} [CommRing Ā] [HopfAlgebra K Ā] (π : A →ₐc[K] Ā) (hπ : Function.Surjective π)
    (Ω : Type*) [Field Ω] [Algebra K Ω] [IsAlgClosed Ω] :
    ∀ h : ↥(HopfAlgebra.hopfKer π) →ₐ[K] Ω,
      ∃ ν : A →ₐ[K] Ω, ν.comp (HopfAlgebra.hopfKer π).val = h := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_algHom_comp_hopfKer_val_eq_of_surjective_of_isAlgClosed.solution
