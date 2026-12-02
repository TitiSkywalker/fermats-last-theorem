import Mathlib.Algebra.Group.Subgroup.Finite
import Mathlib.Algebra.BigOperators.Intervals

set_option autoImplicit false

namespace RamificationChain

variable {G : Type*} [Group G]

def HasseArfChain (Gs : ℕ → Subgroup G) : Prop :=
  ∀ i : ℕ, Gs i ≠ Gs (i + 1) →
    Nat.card ↥(Gs 0) ∣ ∑ j ∈ Finset.Icc 1 i, Nat.card ↥(Gs j)

end RamificationChain
