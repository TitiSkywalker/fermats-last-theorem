module
public import Mathlib
public import Definitions.Def_ModularCurve_SSCarrier
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_ord_unif

set_option autoImplicit false

open AlgebraicCurve ModularCurve

theorem solution (K : Type) [Field K] (N : ℕ) [NeZero N]
    (x : AlgebraicCurve.Place K ↥(modularFunctionFieldC K N)) : x.ord (ModularCurve.unif N K x) = 1 := by
  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible x.toValuationSubring
  exact Classical.epsilon_spec (p := fun π : ↥(modularFunctionFieldC K N) => x.ord π = 1)
    ⟨(π : ↥(modularFunctionFieldC K N)), x.ord_coe_irreducible hπ⟩
