module
public import Mathlib
public import Definitions.Def_GaloisRep_StrictOrdinary
public import P2M.Util
public import P2M.Sol.S_GaloisRepAdic_strictOrdinaryCondition_of_isEquiv
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem GaloisRepAdic.strictOrdinaryCondition_of_isEquiv
    {A : Type} [CommRing A] [IsLocalRing A]
    (𝒪 : Type) [CommRing 𝒪] [Algebra 𝒪 A]
    {ρ₁ ρ₂ : GaloisRepAdic A} (e : ρ₁.IsEquiv ρ₂) {p : ℕ} {S : Finset ℕ}
    (h : GaloisRep.strictOrdinaryCondition 𝒪 p S ρ₁) :
    GaloisRep.strictOrdinaryCondition 𝒪 p S ρ₂ := by p2m_exact_reverting @_root_.P2MW.S_GaloisRepAdic_strictOrdinaryCondition_of_isEquiv.solution
