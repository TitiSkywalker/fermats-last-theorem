module
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
public import Mathlib.RingTheory.MvPowerSeries.Basic
public import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.RingTheory.Noetherian.Basic
public import Mathlib.GroupTheory.PGroup
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.Polynomial.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import P2M.Util
public import P2M.Sol.S_MonoidAlgebra_isLocalRing_of_isPGroup
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v
theorem MonoidAlgebra.isLocalRing_of_isPGroup {𝒪 : Type u} [CommRing 𝒪] [IsLocalRing 𝒪] {p : ℕ} [Fact p.Prime] (hp : (p : 𝒪) ∈ IsLocalRing.maximalIdeal 𝒪) {G : Type v} [CommGroup G] [Finite G] (hG : IsPGroup p G) : IsLocalRing (MonoidAlgebra 𝒪 G) := by p2m_exact_reverting @_root_.P2MW.S_MonoidAlgebra_isLocalRing_of_isPGroup.solution
