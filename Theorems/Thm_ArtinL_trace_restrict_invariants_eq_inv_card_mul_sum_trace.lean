module
public import Mathlib
public import Definitions.Def_ArtinL_EulerFactor
public import Definitions.Def_ArtinL_Abelian
public import P2M.Util
public import P2M.Sol.S_ArtinL_trace_restrict_invariants_eq_inv_card_mul_sum_trace
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups
open NumberField

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

theorem ArtinL.trace_restrict_invariants_eq_inv_card_mul_sum_trace
    {K : Type*} [Field K] [CharZero K] {G : Type*} [Group G]
    {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (ρ : Representation K G V) (I : Subgroup G) [Fintype ↥I]
    (g : G)
    (h : ∀ v ∈ Representation.invariants (ρ.comp I.subtype),
      ρ g v ∈ Representation.invariants (ρ.comp I.subtype)) :
    LinearMap.trace K _ ((ρ g).restrict h) =
      (Fintype.card ↥I : K)⁻¹ * ∑ τ : ↥I, LinearMap.trace K V (ρ (g * τ)) := by p2m_exact_reverting @_root_.P2MW.S_ArtinL_trace_restrict_invariants_eq_inv_card_mul_sum_trace.solution
