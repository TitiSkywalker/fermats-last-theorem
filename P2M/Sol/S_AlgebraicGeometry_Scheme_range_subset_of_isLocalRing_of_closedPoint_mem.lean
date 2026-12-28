module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_range_subset_of_isLocalRing_of_closedPoint_mem

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry IsLocalRing

theorem solution
    {X : Scheme.{u}} (U : X.Opens) (T : Type u) [CommRing T] [IsLocalRing T]
    (f : Spec (CommRingCat.of T) ⟶ X) (hx : f.base (IsLocalRing.closedPoint T) ∈ U) :
    Set.range f.base ⊆ (U : Set ↥X) := by
  rintro _ ⟨p, rfl⟩
  have hsp : p ⤳ IsLocalRing.closedPoint T :=
    (PrimeSpectrum.le_iff_specializes p (IsLocalRing.closedPoint T)).1 (IsLocalRing.le_maximalIdeal p.isPrime.ne_top)
  exact (hsp.map f.base.hom.continuous).mem_open U.isOpen hx

end S_AlgebraicGeometry_Scheme_range_subset_of_isLocalRing_of_closedPoint_mem
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_range_subset_of_isLocalRing_of_closedPoint_mem.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry IsLocalRing

theorem AlgebraicGeometry.Scheme.range_subset_of_isLocalRing_of_closedPoint_mem
    {X : Scheme.{u}} (U : X.Opens) (T : Type u) [CommRing T] [IsLocalRing T]
    (f : Spec (CommRingCat.of T) ⟶ X) (hx : f.base (IsLocalRing.closedPoint T) ∈ U) :
    Set.range f.base ⊆ (U : Set ↥X) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_range_subset_of_isLocalRing_of_closedPoint_mem.solution

end
