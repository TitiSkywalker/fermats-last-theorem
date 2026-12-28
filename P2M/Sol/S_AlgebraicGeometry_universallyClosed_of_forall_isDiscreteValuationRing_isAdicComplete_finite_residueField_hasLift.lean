module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_universallyClosed_of_forall_isDiscreteValuationRing_finite_residueField_hasLift
public import P2M.Sol.S_AlgebraicGeometry_ValuativeCommSq_exists_isAdicComplete_finite_residueField_hasLift_imp_hasLift
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_universallyClosed_of_forall_isDiscreteValuationRing_isAdicComplete_finite_residueField_hasLift
attribute [-instance] AdicCompletion.instIsLocalRingMaximalIdeal

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem solution
    {B : Type u} [CommRing B] [Algebra.FiniteType ℤ B]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of B)) [QuasiCompact f] [LocallyOfFiniteType f]
    (H : ∀ (S : ValuativeCommSq f) [IsDiscreteValuationRing S.R] [IsAdicComplete (IsLocalRing.maximalIdeal S.R) S.R]
      [Finite (IsLocalRing.ResidueField S.R)], S.commSq.HasLift) :
    UniversallyClosed f := by
  apply AlgebraicGeometry.universallyClosed_of_forall_isDiscreteValuationRing_finite_residueField_hasLift
  intro S _ _
  obtain ⟨S', h1, h2, h3, h4⟩ :=
    AlgebraicGeometry.ValuativeCommSq.exists_isAdicComplete_finite_residueField_hasLift_imp_hasLift f S
  haveI := h1; haveI := h2; haveI := h3
  exact h4 (H S')

end S_AlgebraicGeometry_universallyClosed_of_forall_isDiscreteValuationRing_isAdicComplete_finite_residueField_hasLift
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_universallyClosed_of_forall_isDiscreteValuationRing_isAdicComplete_finite_residueField_hasLift.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] AdicCompletion.instIsLocalRingMaximalIdeal

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits open AlgebraicGeometry hiding universallyClosed_of_forall_isDiscreteValuationRing_finite_residueField_hasLift

universe u

theorem AlgebraicGeometry.universallyClosed_of_forall_isDiscreteValuationRing_isAdicComplete_finite_residueField_hasLift
    {B : Type u} [CommRing B] [Algebra.FiniteType ℤ B]
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of B)) [QuasiCompact f] [LocallyOfFiniteType f]
    (H : ∀ (S : ValuativeCommSq f) [IsDiscreteValuationRing S.R] [IsAdicComplete (IsLocalRing.maximalIdeal S.R) S.R]
      [Finite (IsLocalRing.ResidueField S.R)], S.commSq.HasLift) :
    UniversallyClosed f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_universallyClosed_of_forall_isDiscreteValuationRing_isAdicComplete_finite_residueField_hasLift.solution

end
