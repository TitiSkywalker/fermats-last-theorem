module
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.Data.Complex.Basic
public import P2M.Util
public import P2M.Sol.S_DeligneSerre_exists_eigencharacter_of_annihilator_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem DeligneSerre.exists_eigencharacter_of_annihilator_le
    {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    {T : Type*} [CommRing T] [Module T V] [SMulCommClass T ℂ V] [Module.Finite ℤ T]
    (𝔪 : Ideal T) [h𝔪 : 𝔪.IsMaximal] (hsupp : Module.annihilator T V ≤ 𝔪) :
    ∃ (χ : T →+* integralClosure ℤ ℂ) (𝔪' : Ideal (integralClosure ℤ ℂ)),
      𝔪'.IsMaximal ∧ 𝔪'.comap χ = 𝔪 ∧
      ∃ x : V, x ≠ 0 ∧ ∀ t : T, t • x = ((χ t : integralClosure ℤ ℂ) : ℂ) • x := by p2m_exact_reverting @_root_.P2MW.S_DeligneSerre_exists_eigencharacter_of_annihilator_le.solution
