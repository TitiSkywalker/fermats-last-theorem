module

public import Mathlib
public import P2M.Sol.S_Algebra_IsInvariant_moduleFinite_and_finiteType_of_finiteType
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Algebra_IsInvariant_flat_and_finiteType_of_isDedekindDomain

set_option autoImplicit false

theorem solution
    {B S A : Type*} [CommRing B] [IsDedekindDomain B] [CommRing S] [CommRing A]
    [Algebra B S] [Algebra B A] [Algebra S A] [IsScalarTower B S A] [FaithfulSMul S A]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G A] [Algebra.IsInvariant S A G]
    [Module.Flat B A] [Algebra.FiniteType B A] :
    Module.Flat B S ∧ Algebra.FiniteType B S := by
  haveI : Module.IsTorsionFree B A := Module.Flat.isTorsionFree
  have hinj : Function.Injective (IsScalarTower.toAlgHom B S A) := FaithfulSMul.algebraMap_injective S A
  haveI : Module.IsTorsionFree B S :=
    hinj.moduleIsTorsionFree _ (fun r s => map_smul (IsScalarTower.toAlgHom B S A) r s)
  exact ⟨inferInstance, (Algebra.IsInvariant.moduleFinite_and_finiteType_of_finiteType B S A G).2⟩

end S_Algebra_IsInvariant_flat_and_finiteType_of_isDedekindDomain
end P2MW
end

-- merged from Theorems/Thm_Algebra_IsInvariant_flat_and_finiteType_of_isDedekindDomain.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem Algebra.IsInvariant.flat_and_finiteType_of_isDedekindDomain
    {B S A : Type*} [CommRing B] [IsDedekindDomain B] [CommRing S] [CommRing A]
    [Algebra B S] [Algebra B A] [Algebra S A] [IsScalarTower B S A] [FaithfulSMul S A]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G A] [Algebra.IsInvariant S A G]
    [Module.Flat B A] [Algebra.FiniteType B A] :
    Module.Flat B S ∧ Algebra.FiniteType B S := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsInvariant_flat_and_finiteType_of_isDedekindDomain.solution

end
