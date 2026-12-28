module

public import Mathlib
public import P2M.Sol.S_IsCyclotomicExtension_Rat_surjective_algebraMap_int_residueField_of_isDiscreteValuationRing
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsCyclotomicExtension_Rat_frobenius_comp_algebraMap_eq

set_option autoImplicit false

namespace L1Sol

theorem maximalIdeal_le_ker_of_charP (p : ℕ) [Fact p.Prime]
    (A : Type*) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] (hp0 : (p : A) ≠ 0)
    {k : Type*} [CommRing k] [IsDomain k] [CharP k p] (φ : A →+* k) :
    IsLocalRing.maximalIdeal A ≤ RingHom.ker φ := by
  have hp : (p : A) ∈ RingHom.ker φ := by
    rw [RingHom.mem_ker, map_natCast, CharP.cast_eq_zero]
  have hne : RingHom.ker φ ≠ ⊥ := fun h => hp0 (by rwa [h, Ideal.mem_bot] at hp)
  haveI : (RingHom.ker φ).IsPrime := RingHom.ker_isPrime φ
  have hmax : (RingHom.ker φ).IsMaximal := IsPrime.to_maximal_ideal hne
  exact (IsLocalRing.eq_maximalIdeal hmax).ge

theorem apply_pow_eq_apply (p : ℕ) [Fact p.Prime]
    (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {p} ℚ L]
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A)
    {k : Type*} [CommRing k] [IsDomain k] [CharP k p] (φ : A →+* k) (a : A) :
    φ a ^ p = φ a := by
  have hp0 : (p : A) ≠ 0 := fun h => by
    have h' := congrArg (algebraMap A L) h
    rw [map_natCast, map_zero] at h'
    exact (Fact.out : p.Prime).ne_zero (by exact_mod_cast h')
  obtain ⟨n, hn⟩ := IsCyclotomicExtension.Rat.surjective_algebraMap_int_residueField_of_isDiscreteValuationRing
    p L A hAp (IsLocalRing.residue A a)
  have hres : IsLocalRing.residue A a = IsLocalRing.residue A (n : A) := by
    rw [← hn, eq_intCast, map_intCast]
  have hmem : a - (n : A) ∈ IsLocalRing.maximalIdeal A := Ideal.Quotient.eq.1 hres
  have hker := maximalIdeal_le_ker_of_charP p A hp0 φ hmem
  rw [RingHom.mem_ker, map_sub, sub_eq_zero, map_intCast] at hker
  have hfix : ((n : k)) ^ p = n := by rw [← frobenius_def, map_intCast]
  rw [hker, hfix]

end L1Sol

theorem solution
    (p : ℕ) [Fact p.Prime]
    (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {p} ℚ L]
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A)
    (k : Type*) [CommRing k] [IsDomain k] [CharP k p] [Algebra A k] :
    (frobenius k p).comp (algebraMap A k) = algebraMap A k :=
  RingHom.ext fun a => L1Sol.apply_pow_eq_apply p L A hAp (algebraMap A k) a

end S_IsCyclotomicExtension_Rat_frobenius_comp_algebraMap_eq
end P2MW
end

-- merged from Theorems/Thm_IsCyclotomicExtension_Rat_frobenius_comp_algebraMap_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] GaloisRepAdic.instAddCommGroup GaloisRepAdic.instFree GaloisRepAdic.instFinite GaloisRepAdic.instModule ResidualGaloisRep.instModule ResidualGaloisRep.instModuleFinite ResidualGaloisRep.instAddCommGroup WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv WeierstrassCurve.Affine.Point.instFinite
attribute [-simp] GaloisRepAdic.mk.injEq GaloisRepAdic.mk.sizeOf_spec GaloisRepAdic.Equiv.mk.sizeOf_spec GaloisRepAdic.Equiv.mk.injEq ResidualGaloisRep.mk.sizeOf_spec ResidualGaloisRep.mk.injEq WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq ResidualGaloisRep.Equiv.mk.sizeOf_spec ResidualGaloisRep.Equiv.mk.injEq

set_option autoImplicit false

theorem IsCyclotomicExtension.Rat.frobenius_comp_algebraMap_eq
    (p : ℕ) [Fact p.Prime]
    (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {p} ℚ L]
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A)
    (k : Type*) [CommRing k] [IsDomain k] [CharP k p] [Algebra A k] :
    (frobenius k p).comp (algebraMap A k) = algebraMap A k := by p2m_exact_reverting @_root_.P2MW.S_IsCyclotomicExtension_Rat_frobenius_comp_algebraMap_eq.solution

end
