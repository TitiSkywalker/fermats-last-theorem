import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_JacJ1Iface
import Lean
import P2M.Util
namespace P2MW.S_GoodReductionJacobian_AbelianSchemePropertyBundle_exists_point_specializes_base_closedPoint

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian"

universe u

namespace Ws23C2cE

theorem main (K : Type u) [Field K] [IsAlgClosed K] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of K))
    (hA : AbelianSchemePropertyBundle K f) (z : A) :
    ∃ x : SchemeHomOver (𝟙 (Spec (CommRingCat.of K))) f, z ⤳ x.1.base (IsLocalRing.closedPoint K) := by
  haveI := hA.proper
  haveI : CompactSpace A := by
    constructor
    have h := QuasiCompact.isCompact_preimage (f := f) Set.univ isOpen_univ isCompact_univ
    simpa using h
  obtain ⟨z₁, hz₁, hcl⟩ :=
    (isClosed_closure (s := ({z} : Set A))).exists_closed_singleton ⟨z, subset_closure rfl⟩
  refine ⟨⟨pointOfClosedPoint f z₁ hcl, pointOfClosedPoint_comp f z₁ hcl⟩, ?_⟩
  rw [specializes_iff_mem_closure]
  change (pointOfClosedPoint f z₁ hcl) (IsLocalRing.closedPoint K) ∈ closure {z}
  rw [pointOfClosedPoint_apply]
  exact hz₁

end Ws23C2cE

theorem solution
    (K : Type u) [Field K] [IsAlgClosed K] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of K))
    (hA : AbelianSchemePropertyBundle K f) (z : A) :
    ∃ x : SchemeHomOver (𝟙 (Spec (CommRingCat.of K))) f, z ⤳ x.1.base (IsLocalRing.closedPoint K) :=
  Ws23C2cE.main K f hA z
