module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HopfAlgebra_counit_finitePartIdempotent
set_option maxHeartbeats 1600000

open scoped TensorProduct

open IsLocalRing

namespace FinitePart

section Away
variable {H : Type*} [CommRing H]

end Away

section Local
variable {R : Type*} [CommRing R] [IsLocalRing R] {H : Type*} [CommRing H] [Algebra R H]

end Local

end FinitePart

section Counit
open IsLocalRing
variable {R : Type*} [CommRing R] [IsLocalRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

theorem FinitePart.counit_eq_one {e : H} (he : IsIdempotentElem e)
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (maximalIdeal R) = ⊤) :
    Coalgebra.counit (R := R) e = 1 := by

  set c : R := Coalgebra.counit (R := R) e with hc
  have hcid : IsIdempotentElem c := by
    change c * c = c
    rw [hc, ← Bialgebra.counitAlgHom_apply, ← map_mul, he.eq]
  rcases IsLocalRing.isUnit_or_isUnit_one_sub_self c with hu | hu
  ·
    exact hu.mul_left_cancel (by rw [hcid.eq, mul_one])
  ·
    exfalso
    have hc0 : c = 0 := by
      have h := hu.mul_left_cancel (show (1 - c) * c = (1 - c) * 0 by
        rw [mul_zero, sub_mul, one_mul, hcid.eq, sub_self])
      exact h

    have hunit : IsUnit (Bialgebra.counitAlgHom R H (1 - e)) := by
      rw [map_sub, map_one, Bialgebra.counitAlgHom_apply, ← hc, hc0, sub_zero]
      exact isUnit_one
    let ε' : Localization.Away (1 - e) →+* R :=
      IsLocalization.Away.lift (1 - e) (g := (Bialgebra.counitAlgHom R H : H →+* R)) hunit
    have hε' : ∀ r : R, ε' (algebraMap R (Localization.Away (1 - e)) r) = r := fun r => by
      rw [IsScalarTower.algebraMap_apply R H (Localization.Away (1 - e)), IsLocalization.Away.lift_eq]
      exact (Bialgebra.counitAlgHom R H).commutes r
    have h1 : Ideal.map ε' (Ideal.map (algebraMap R (Localization.Away (1 - e))) (maximalIdeal R)) = ⊤ := by
      rw [hgen, Ideal.map_top]
    rw [Ideal.map_map, show ε'.comp (algebraMap R (Localization.Away (1 - e))) = RingHom.id R from RingHom.ext hε',
      Ideal.map_id] at h1
    exact (maximalIdeal.isMaximal R).ne_top h1

end Counit

section MapAlong
open IsLocalRing
variable {R : Type*} [CommRing R] {H H' : Type*} [CommRing H] [CommRing H'] [Algebra R H] [Algebra R H']

end MapAlong

section Antipode
open IsLocalRing HopfAlgebra

variable {R : Type*} [CommRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

noncomputable def FinitePart.antipodeAlgHom : H →ₐ[R] H :=
  AlgHom.ofLinearMap (HopfAlgebraStruct.antipode R) antipode_one (fun a b => by rw [antipode_mul, mul_comm])

@[scoped simp] theorem FinitePart.antipodeAlgHom_apply (a : H) :
    FinitePart.antipodeAlgHom (R := R) a = HopfAlgebraStruct.antipode R a := rfl

p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"

variable [IsLocalRing R]

end Antipode
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"

section Galois
open HopfAlgebra

variable {R : Type*} [CommRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

namespace FinitePart

local notation "L" => (Algebra.TensorProduct.includeLeft : H →ₐ[R] H ⊗[R] H)
local notation "Rg" => (Algebra.TensorProduct.includeRight : H →ₐ[R] H ⊗[R] H)
local notation "Sₐ" => (FinitePart.antipodeAlgHom (R := R) (H := H))

end FinitePart
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"
end Galois
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"

section DeltaMain
open IsLocalRing HopfAlgebra

namespace FinitePart

variable {R : Type*} [CommRing R]

variable {H : Type*} [CommRing H]

end FinitePart
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"
end DeltaMain
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"

section DeltaCard
open IsLocalRing HopfAlgebra

namespace FinitePart
variable {R : Type*} [CommRing R] [IsLocalRing R] {H : Type*} [CommRing H] [HopfAlgebra R H]

local notation "L" => (Algebra.TensorProduct.includeLeft : H →ₐ[R] H ⊗[R] H)
local notation "Rg" => (Algebra.TensorProduct.includeRight : H →ₐ[R] H ⊗[R] H)

end FinitePart
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"
end DeltaCard
p2m_reactivate "P2MW.S_HopfAlgebra_counit_finitePartIdempotent.FinitePart"

theorem solution
    (R : Type*) [CommRing R] [IsLocalRing R] (H : Type*) [CommRing H] [HopfAlgebra R H]
    (e : H) (he : IsIdempotentElem e)
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤) :
    Coalgebra.counit (R := R) e = 1 :=
  FinitePart.counit_eq_one he hgen

end S_HopfAlgebra_counit_finitePartIdempotent
end P2MW
end

-- merged from Theorems/Thm_HopfAlgebra_counit_finitePartIdempotent.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct

theorem HopfAlgebra.counit_finitePartIdempotent
    (R : Type*) [CommRing R] [IsLocalRing R] (H : Type*) [CommRing H] [HopfAlgebra R H]
    (e : H) (he : IsIdempotentElem e)
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤) :
    Coalgebra.counit (R := R) e = 1 := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_counit_finitePartIdempotent.solution

end
