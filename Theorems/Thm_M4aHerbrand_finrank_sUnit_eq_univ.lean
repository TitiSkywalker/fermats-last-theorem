module
public import Mathlib.RingTheory.DedekindDomain.SInteger
public import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem
public import P2M.Util
public import P2M.Sol.S_M4aHerbrand_finrank_sUnit_eq_univ
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open IsDedekindDomain NumberField

theorem M4aHerbrand.finrank_sUnit_eq_univ (K : Type*) [Field K] [NumberField K]
    (S : Set (HeightOneSpectrum (𝓞 K))) [Finite S] :
    Module.Finite ℤ (Additive (S.unit K)) ∧
    Module.finrank ℤ (Additive (S.unit K)) = Nat.card S + NumberField.Units.rank K := by p2m_exact_reverting @_root_.P2MW.S_M4aHerbrand_finrank_sUnit_eq_univ.solution
