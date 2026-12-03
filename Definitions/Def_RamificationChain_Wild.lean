import Mathlib.Algebra.Group.Subgroup.Defs
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Algebra.Group.Submonoid.Defs
import Mathlib.Data.ENat.Pow
import Mathlib.Data.ZMod.Defs
import Mathlib.SetTheory.Cardinal.ToNat
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.Group.Embedding
import Mathlib.Order.Interval.Multiset

set_option autoImplicit false

namespace RamificationChain

variable {G : Type*} [Group G]

def HasseArfChain (Gs : ℕ → Subgroup G) : Prop :=
  ∀ i : ℕ, Gs i ≠ Gs (i + 1) →
    Nat.card ↥(Gs 0) ∣ ∑ j ∈ Finset.Icc 1 i, Nat.card ↥(Gs j)

end RamificationChain
