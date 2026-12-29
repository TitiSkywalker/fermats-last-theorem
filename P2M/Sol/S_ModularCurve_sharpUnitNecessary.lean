module
public import Theorems.Thm_ModularCurve_sharpUnitNecessary_of_prime
public import Theorems.Thm_ModularCurve_sharpUnitNecessary_of_mod_twelve_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_sharpUnitNecessary

theorem solution (ℓ : ℕ) [Fact (Nat.Prime ℓ)] : ModularCurve.SharpUnitNecessary ℓ := by
  by_cases h : ℓ % 12 = 1
  · exact ModularCurve.sharpUnitNecessary_of_mod_twelve_eq_one ℓ h
  · exact ModularCurve.sharpUnitNecessary_of_prime ℓ h
