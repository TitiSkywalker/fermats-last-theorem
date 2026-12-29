module
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.Finiteness.Defs
public import Mathlib.RingTheory.Ideal.Maps
public import Mathlib.Data.Complex.Basic
public import P2M.Util
public import P2M.Sol.S_Ideal_exists_ringHom_integralClosure_comap_eq_of_isMaximal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Ideal.exists_ringHom_integralClosure_comap_eq_of_isMaximal {T : Type*} [CommRing T] [IsAddTorsionFree T] [Module.Finite ℤ T] (𝔪 : Ideal T) (h𝔪 : 𝔪.IsMaximal) : ∃ (f : T →+* integralClosure ℤ ℂ) (𝔐 : Ideal (integralClosure ℤ ℂ)), 𝔐.IsMaximal ∧ 𝔐.comap f = 𝔪 := by p2m_exact_reverting @_root_.P2MW.S_Ideal_exists_ringHom_integralClosure_comap_eq_of_isMaximal.solution
