module
public import Definitions.Def_CuspidalType_IsCuspidalOfType
public import Mathlib.RepresentationTheory.Character
public import P2M.Util
public import P2M.Sol.S_CuspidalType_sum_character_mul_character_inv
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CuspidalType

theorem CuspidalType.sum_character_mul_character_inv
    {q : ℕ} [Fact q.Prime] {K : Type*} [Field K] [IsAlgClosed K] [CharZero K]
    {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V] [Nontrivial V]
    (ρ : Representation K (GL2 q) V)
    (hirr : ∀ W : Subrepresentation ρ, W.toSubmodule ≠ ⊥ → W.toSubmodule = ⊤) :
    ∑ g : GL2 q, ρ.character g * ρ.character g⁻¹ = Nat.card (GL2 q) := by p2m_exact_reverting @_root_.P2MW.S_CuspidalType_sum_character_mul_character_inv.solution
