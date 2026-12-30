module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_IsInvariant_moduleFinite_and_finiteType_of_finiteType

set_option autoImplicit false

namespace P2M
namespace NoetherFin

theorem moduleFinite_and_finiteType
    (R : Type*) [CommRing R] [IsNoetherianRing R]
    (A : Type*) [CommRing A] [Algebra R A]
    (B : Type*) [CommRing B] [Algebra R B] [Algebra A B] [IsScalarTower R A B] [FaithfulSMul A B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [Algebra.IsInvariant A B G]
    [Algebra.FiniteType R B] :
    Module.Finite A B ∧ Algebra.FiniteType R A := by

  haveI hint : Algebra.IsIntegral A B := Algebra.IsInvariant.isIntegral A B G

  haveI hftAB : Algebra.FiniteType A B := Algebra.FiniteType.of_restrictScalars_finiteType R A B

  haveI hfin : Module.Finite A B := Algebra.IsIntegral.finite
  refine ⟨hfin, ?_⟩

  have hAC : (⊤ : Subalgebra R B).FG := Algebra.FiniteType.out
  have hBC : (⊤ : Submodule A B).FG := Module.Finite.fg_top
  have hinj : Function.Injective (algebraMap A B) := FaithfulSMul.algebraMap_injective A B
  exact ⟨fg_of_fg_of_fg R A B hAC hBC hinj⟩

end P2M.NoetherFin

theorem solution
    (R : Type*) [CommRing R] [IsNoetherianRing R]
    (A : Type*) [CommRing A] [Algebra R A]
    (B : Type*) [CommRing B] [Algebra R B] [Algebra A B] [IsScalarTower R A B] [FaithfulSMul A B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [Algebra.IsInvariant A B G]
    [Algebra.FiniteType R B] :
    Module.Finite A B ∧ Algebra.FiniteType R A :=
  P2M.NoetherFin.moduleFinite_and_finiteType R A B G

end S_Algebra_IsInvariant_moduleFinite_and_finiteType_of_finiteType
end P2MW
end

-- merged from Theorems/Thm_Algebra_IsInvariant_moduleFinite_and_finiteType_of_finiteType.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Algebra.IsInvariant.moduleFinite_and_finiteType_of_finiteType
    (R : Type*) [CommRing R] [IsNoetherianRing R]
    (A : Type*) [CommRing A] [Algebra R A]
    (B : Type*) [CommRing B] [Algebra R B] [Algebra A B] [IsScalarTower R A B] [FaithfulSMul A B]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G B] [Algebra.IsInvariant A B G]
    [Algebra.FiniteType R B] :
    Module.Finite A B ∧ Algebra.FiniteType R A := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsInvariant_moduleFinite_and_finiteType_of_finiteType.solution

end
