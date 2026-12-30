module
import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Module.Defs
import Mathlib.Algebra.Ring.Action.Basic
import Mathlib.Data.Finset.Attr
import Mathlib.Data.Multiset.Defs
import Mathlib.Algebra.Group.Action.Basic
import Mathlib.Algebra.Group.Submonoid.Defs
import Mathlib.Algebra.GroupWithZero.Action.End
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Data.List.Perm.Subperm
import Mathlib.Data.Rat.Init
import Mathlib.Data.Set.Inclusion
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

namespace ModularCurve

variable {G : Type*} [Group G] {R : Type*} [CommRing R]
  {J : Type*} [AddCommGroup J] [Module R J] [DistribMulAction G J]

def MultiplicativeTypeNat (I : Subgroup G) (n : G → ℕ) (W : AddSubgroup J) : Prop :=
  ∀ σ ∈ I, ∀ x ∈ W, σ • x = n σ • x

end ModularCurve
