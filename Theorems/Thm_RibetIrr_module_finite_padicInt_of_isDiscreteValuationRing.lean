module
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import Mathlib.RingTheory.LocalRing.ResidueField.Defs
public import Mathlib.RingTheory.Finiteness.Defs
public import P2M.Util
public import P2M.Sol.S_RibetIrr_module_finite_padicInt_of_isDiscreteValuationRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem RibetIrr.module_finite_padicInt_of_isDiscreteValuationRing
    (p : ℕ) [Fact p.Prime] (𝒪'' : Type) [CommRing 𝒪''] [IsDomain 𝒪'']
    [IsDiscreteValuationRing 𝒪''] [Finite (IsLocalRing.ResidueField 𝒪'')]
    [CharZero 𝒪''] (hp𝒪'' : (p : 𝒪'') ∈ IsLocalRing.maximalIdeal 𝒪'')
    [Algebra ℤ_[p] 𝒪''] : Module.Finite ℤ_[p] 𝒪'' := by p2m_exact_reverting @_root_.P2MW.S_RibetIrr_module_finite_padicInt_of_isDiscreteValuationRing.solution
