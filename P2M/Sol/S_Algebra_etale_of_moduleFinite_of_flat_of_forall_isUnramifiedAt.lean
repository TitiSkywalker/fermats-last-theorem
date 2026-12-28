module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_etale_of_moduleFinite_of_flat_of_forall_isUnramifiedAt

set_option autoImplicit false

universe u

theorem solution
    (O : Type u) [CommRing O] [IsNoetherianRing O] (C : Type u) [CommRing C] [Algebra O C] [Module.Finite O C] [Module.Flat O C]
    (h : ∀ (Q : Ideal C) [Q.IsPrime], Algebra.IsUnramifiedAt O Q) :
    Algebra.Etale O C := by
  haveI : Algebra.FinitePresentation O C := (Algebra.FinitePresentation.of_finiteType).mp inferInstance
  haveI : Algebra.FormallyUnramified O C :=
    Algebra.formallyUnramified_iff_forall.mpr fun q => h q.asIdeal
  exact Algebra.Etale.of_formallyUnramified_of_flat

end S_Algebra_etale_of_moduleFinite_of_flat_of_forall_isUnramifiedAt
end P2MW
end

-- merged from Theorems/Thm_Algebra_etale_of_moduleFinite_of_flat_of_forall_isUnramifiedAt.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem Algebra.etale_of_moduleFinite_of_flat_of_forall_isUnramifiedAt
    (O : Type u) [CommRing O] [IsNoetherianRing O] (C : Type u) [CommRing C] [Algebra O C] [Module.Finite O C] [Module.Flat O C]
    (h : ∀ (Q : Ideal C) [Q.IsPrime], Algebra.IsUnramifiedAt O Q) :
    Algebra.Etale O C := by p2m_exact_reverting @_root_.P2MW.S_Algebra_etale_of_moduleFinite_of_flat_of_forall_isUnramifiedAt.solution

end
