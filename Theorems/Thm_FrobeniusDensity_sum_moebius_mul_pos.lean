module
public import Mathlib.NumberTheory.ArithmeticFunction.Moebius
public import Mathlib.GroupTheory.OrderOfElement
public import P2M.Util
public import P2M.Sol.S_FrobeniusDensity_sum_moebius_mul_pos
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Classical in
theorem FrobeniusDensity.sum_moebius_mul_pos {G : Type*} [Group G] [Finite G] (σ : G) :
    0 < ∑ f ∈ (orderOf σ).divisors,
      (ArithmeticFunction.moebius (orderOf σ / f)) * (f : ℤ) := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusDensity_sum_moebius_mul_pos.solution
