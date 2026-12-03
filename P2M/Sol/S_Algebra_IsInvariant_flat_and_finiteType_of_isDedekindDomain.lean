import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.TotallySplit
import Mathlib
import P2M.Sol.S_Algebra_IsInvariant_moduleFinite_and_finiteType_of_finiteType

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

-- merged from Theorems/Thm_Algebra_IsInvariant_flat_and_finiteType_of_isDedekindDomain.lean
section
set_option autoImplicit false

theorem Algebra.IsInvariant.flat_and_finiteType_of_isDedekindDomain
    {B S A : Type*} [CommRing B] [IsDedekindDomain B] [CommRing S] [CommRing A]
    [Algebra B S] [Algebra B A] [Algebra S A] [IsScalarTower B S A] [FaithfulSMul S A]
    (G : Type*) [Group G] [Finite G] [MulSemiringAction G A] [Algebra.IsInvariant S A G]
    [Module.Flat B A] [Algebra.FiniteType B A] :
    Module.Flat B S ∧ Algebra.FiniteType B S := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsInvariant_flat_and_finiteType_of_isDedekindDomain.solution

end
