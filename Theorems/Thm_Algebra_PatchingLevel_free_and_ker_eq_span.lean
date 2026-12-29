module
public import Definitions.Def_Algebra_PatchingDatum
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import P2M.Util
public import P2M.Sol.S_Algebra_PatchingLevel_free_and_ker_eq_span
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Algebra.PatchingLevel.free_and_ker_eq_span
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    {r : ℕ} {R : Type} [CommRing R] [Algebra 𝒪 R]
    {M : Type} [AddCommGroup M] [Module R M] [Nontrivial M]
    (L : Algebra.PatchingLevel 𝒪 r R M ⊥) :
    Module.Free R M ∧ Module.annihilator R M = ⊥ ∧
      RingHom.ker L.ψ = Ideal.span (Set.range fun i : Fin r => L.φ (MvPowerSeries.X i)) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_PatchingLevel_free_and_ker_eq_span.solution
