module
public import Mathlib.FieldTheory.Relrank
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Defs
public import Mathlib.Algebra.Polynomial.Reverse
public import Mathlib.Algebra.Polynomial.Eval.Degree
public import Mathlib.Algebra.Polynomial.Monic
public import Mathlib.Algebra.Polynomial.Bivariate
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IntermediateField.Algebraic
public import Mathlib.RingTheory.AlgebraTower
public import Mathlib.RingTheory.Algebraic.Basic
public import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
public import Mathlib.Algebra.Polynomial.Div
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.Polynomial.IsIntegral
public import Mathlib.RingTheory.Valuation.LocalSubring
public import Mathlib.RingTheory.IntegralClosure.GoingDown
public import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
public import Mathlib.RingTheory.Ideal.GoingUp
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import P2M.Util
public import P2M.Sol.S_ModularCurve_CharPModel_ker_eq_map_of_hasGoingDown
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem ModularCurve.CharPModel.ker_eq_map_of_hasGoingDown
    {P₀ : Type*} [CommRing P₀] {B : Type*} [CommRing B] [Algebra P₀ B]
    [Algebra.IsIntegral P₀ B] [Algebra.HasGoingDown P₀ B]
    {κ : Type*} [Field κ] (π : B →+* κ) (𝔭₀ : Ideal P₀) [𝔭₀.IsPrime]
    (hK : (RingHom.ker π).comap (algebraMap P₀ B) = 𝔭₀)
    (R : Subring B) (halg : ∀ p : P₀, algebraMap P₀ B p ∈ R)
    (hpres : ∀ b : B, ∃ r ∈ R, ∃ s ∈ R, π s ≠ 0 ∧ b * s = r)
    (hfree : ∀ r ∈ R, π r = 0 → ∃ c ∈ 𝔭₀, ∃ r' ∈ R, r = algebraMap P₀ B c * r')
    (hrad : ∀ (b : B) (n : ℕ), 0 < n → b ^ n ∈ 𝔭₀.map (algebraMap P₀ B) →
      b ∈ 𝔭₀.map (algebraMap P₀ B)) :
    RingHom.ker π = 𝔭₀.map (algebraMap P₀ B) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_CharPModel_ker_eq_map_of_hasGoingDown.solution
