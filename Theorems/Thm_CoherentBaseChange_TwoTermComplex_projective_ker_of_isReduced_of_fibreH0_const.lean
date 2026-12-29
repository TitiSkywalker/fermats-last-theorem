module
public import Mathlib.Algebra.Module.Projective
public import Mathlib.RingTheory.Nilpotent.Defs
public import Definitions.Def_AlgebraicGeometry_CoherentBaseChange
public import P2M.Util
public import P2M.Sol.S_CoherentBaseChange_TwoTermComplex_projective_ker_of_isReduced_of_fibreH0_const
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w

open scoped TensorProduct
open CoherentBaseChange

theorem CoherentBaseChange.TwoTermComplex.projective_ker_of_isReduced_of_fibreH0_const
    {R : Type u} [CommRing R] [IsReduced R] (G : TwoTermComplex.{u, v} R) {c : ℕ}
    (h0 : ∀ 𝔭 : PrimeSpectrum R, G.fibreH0 𝔭 = c) :
    Module.Projective R (LinearMap.ker G.d) ∧
      (∀ (A : Type w) [CommRing A] [Algebra R A], Function.Bijective (G.kerBaseChangeHom A)) ∧
      ∀ 𝔭 : PrimeSpectrum R, Module.finrank 𝔭.asIdeal.ResidueField
        (𝔭.asIdeal.ResidueField ⊗[R] LinearMap.ker G.d) = c := by p2m_exact_reverting @_root_.P2MW.S_CoherentBaseChange_TwoTermComplex_projective_ker_of_isReduced_of_fibreH0_const.solution
