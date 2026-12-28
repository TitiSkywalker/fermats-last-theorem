module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsIntegrallyClosed_of_isIntegrallyClosedIn_of_faithfulSMul

theorem solution
    (A F : Type*) [CommRing A] [IsDomain A] [Field F] [Algebra A F] [FaithfulSMul A F]
    [IsIntegrallyClosedIn A F] : IsIntegrallyClosed A := by
  rw [isIntegrallyClosed_iff (FractionRing A)]
  intro x hx
  have hinj : Function.Injective (algebraMap A F) := FaithfulSMul.algebraMap_injective A F
  let φ : FractionRing A →ₐ[A] F :=
    { IsFractionRing.lift hinj with
      commutes' := fun a => by simp }
  have hφ : ∀ y, φ y = IsFractionRing.lift hinj y := fun _ => rfl
  have hx' : IsIntegral A (φ x) := hx.map φ
  obtain ⟨a, ha⟩ := IsIntegrallyClosedIn.algebraMap_eq_of_integral hx'
  refine ⟨a, ?_⟩
  apply (IsFractionRing.lift hinj : FractionRing A →+* F).injective
  rw [IsFractionRing.lift_algebraMap, ← hφ]
  exact ha

end S_IsIntegrallyClosed_of_isIntegrallyClosedIn_of_faithfulSMul
end P2MW
end

-- merged from Theorems/Thm_IsIntegrallyClosed_of_isIntegrallyClosedIn_of_faithfulSMul.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsIntegrallyClosed.of_isIntegrallyClosedIn_of_faithfulSMul
    (A F : Type*) [CommRing A] [IsDomain A] [Field F] [Algebra A F] [FaithfulSMul A F]
    [IsIntegrallyClosedIn A F] : IsIntegrallyClosed A := by p2m_exact_reverting @_root_.P2MW.S_IsIntegrallyClosed_of_isIntegrallyClosedIn_of_faithfulSMul.solution

end
