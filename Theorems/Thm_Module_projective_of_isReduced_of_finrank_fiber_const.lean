module
public import Mathlib.Algebra.Module.FinitePresentation
public import Mathlib.Algebra.Module.Projective
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.RingTheory.Nilpotent.Defs
public import Mathlib.RingTheory.Spectrum.Prime.Defs
public import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
public import P2M.Util
public import P2M.Sol.S_Module_projective_of_isReduced_of_finrank_fiber_const
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v

open scoped TensorProduct

theorem Module.projective_of_isReduced_of_finrank_fiber_const {R : Type u} [CommRing R]
    [IsReduced R] {M : Type v} [AddCommGroup M] [Module R M] [Module.FinitePresentation R M]
    {e : ℕ} (h : ∀ 𝔭 : PrimeSpectrum R,
      Module.finrank 𝔭.asIdeal.ResidueField (𝔭.asIdeal.ResidueField ⊗[R] M) = e) :
    Module.Projective R M := by p2m_exact_reverting @_root_.P2MW.S_Module_projective_of_isReduced_of_finrank_fiber_const.solution
