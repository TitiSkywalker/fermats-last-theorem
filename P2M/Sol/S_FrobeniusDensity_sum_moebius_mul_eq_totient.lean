module
public import Mathlib
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_FrobeniusDensity_sum_moebius_mul_eq_totient

set_option autoImplicit false

open scoped Classical

namespace FltWs24
namespace RationalClass

variable {G : Type*} [Group G]

theorem sum_moebius_mul_eq_totient (n : ℕ) (hn : 0 < n) :
    ∑ f ∈ n.divisors, (ArithmeticFunction.moebius (n / f)) * (f : ℤ) = (Nat.totient n : ℤ) := by
  have key : ∀ m > 0, ∑ x ∈ m.divisorsAntidiagonal,
      (ArithmeticFunction.moebius x.fst : ℤ) * (x.snd : ℤ) = (Nat.totient m : ℤ) := by
    refine (ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq (R := ℤ)
      (f := fun k => (Nat.totient k : ℤ)) (g := fun k => (k : ℤ))).mp ?_
    intro m _
    exact_mod_cast Nat.sum_totient m
  rw [← key n hn]
  exact (Nat.sum_divisorsAntidiagonal' (fun a b => (ArithmeticFunction.moebius a : ℤ) * (b : ℤ))).symm

end FltWs24.RationalClass

theorem solution (n : ℕ) (hn : 0 < n) :
    ∑ f ∈ n.divisors, (ArithmeticFunction.moebius (n / f)) * (f : ℤ) = (Nat.totient n : ℤ) :=
  FltWs24.RationalClass.sum_moebius_mul_eq_totient n hn
