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
public import P2M.Sol.S_MonoidAlgebra_exists_mvPowerSeries_algHom_surjective_ker_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v
theorem MonoidAlgebra.exists_mvPowerSeries_algHom_surjective_ker_eq {𝒪 : Type u} [CommRing 𝒪] [IsLocalRing 𝒪] [IsNoetherianRing 𝒪] [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪] {p : ℕ} [Fact p.Prime] (hp : (p : 𝒪) ∈ IsLocalRing.maximalIdeal 𝒪) {r : ℕ} (k : Fin r → ℕ) : ∃ θ : MvPowerSeries (Fin r) 𝒪 →ₐ[𝒪] MonoidAlgebra 𝒪 (Π i : Fin r, Multiplicative (ZMod (p ^ k i))), (∀ i, θ (MvPowerSeries.X i) = MonoidAlgebra.of 𝒪 _ (Pi.mulSingle i (Multiplicative.ofAdd 1)) - 1) ∧ Function.Surjective θ ∧ RingHom.ker θ = Ideal.span (Set.range fun i : Fin r => ((1 + MvPowerSeries.X i) ^ (p ^ k i) - 1 : MvPowerSeries (Fin r) 𝒪)) ∧ ∀ f, Bialgebra.counitAlgHom 𝒪 _ (θ f) = MvPowerSeries.constantCoeff f := by p2m_exact_reverting @_root_.P2MW.S_MonoidAlgebra_exists_mvPowerSeries_algHom_surjective_ker_eq.solution
