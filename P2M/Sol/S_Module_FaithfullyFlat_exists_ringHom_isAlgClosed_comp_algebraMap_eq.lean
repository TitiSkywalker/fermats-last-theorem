module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Module_FaithfullyFlat_exists_ringHom_isAlgClosed_comp_algebraMap_eq

set_option autoImplicit false

universe u

open scoped TensorProduct

theorem solution
    {S : Type u} [CommRing S] (S' : Type u) [CommRing S'] [Algebra S S'] [Module.FaithfullyFlat S S']
    (k : Type u) [Field k] (sk : S →+* k) :
    ∃ (K : Type u) (_ : Field K) (_ : IsAlgClosed K) (j : k →+* K) (sK : S' →+* K),
      sK.comp (algebraMap S S') = j.comp sk := by
  classical
  letI : Algebra S k := sk.toAlgebra

  let R : Type u := k ⊗[S] S'
  haveI : Nontrivial R := Module.FaithfullyFlat.rTensor_nontrivial S S' k
  obtain ⟨m, hm⟩ := Ideal.exists_maximal R
  letI : Field (R ⧸ m) := Ideal.Quotient.field m
  let K : Type u := AlgebraicClosure (R ⧸ m)
  let π : R →+* K := (algebraMap (R ⧸ m) K).comp (Ideal.Quotient.mk m)
  refine ⟨K, inferInstance, inferInstance, π.comp (algebraMap k R),
    π.comp (Algebra.TensorProduct.includeRight : S' →ₐ[S] R).toRingHom, ?_⟩
  ext s
  change π (Algebra.TensorProduct.includeRight (R := S) (A := k) (B := S') (algebraMap S S' s)) =
    π (algebraMap k R (sk s))
  congr 1
  rw [AlgHom.commutes]
  change algebraMap S R s = algebraMap k R (algebraMap S k s)
  exact (IsScalarTower.algebraMap_apply S k R s)

end S_Module_FaithfullyFlat_exists_ringHom_isAlgClosed_comp_algebraMap_eq
end P2MW
end

-- merged from Theorems/Thm_Module_FaithfullyFlat_exists_ringHom_isAlgClosed_comp_algebraMap_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem Module.FaithfullyFlat.exists_ringHom_isAlgClosed_comp_algebraMap_eq
    {S : Type u} [CommRing S] (S' : Type u) [CommRing S'] [Algebra S S'] [Module.FaithfullyFlat S S']
    (k : Type u) [Field k] (sk : S →+* k) :
    ∃ (K : Type u) (_ : Field K) (_ : IsAlgClosed K) (j : k →+* K) (sK : S' →+* K),
      sK.comp (algebraMap S S') = j.comp sk := by p2m_exact_reverting @_root_.P2MW.S_Module_FaithfullyFlat_exists_ringHom_isAlgClosed_comp_algebraMap_eq.solution

end
