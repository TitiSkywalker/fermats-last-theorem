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
public import P2M.Sol.S_ModularCurve_CharPModel_exists_eq_const_mul_of_redHom_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
theorem ModularCurve.CharPModel.exists_eq_const_mul_of_redHom_eq_zero
    {A : Type*} [CommRing A] [IsDomain A] [ValuationRing A]
    {k : Type*} [Field k] (red : A →+* k)
    {E : Type*} [CommRing E] (φ : A →+* E) (X Y : E)
    (P : Polynomial (Polynomial A)) (hP : P.Monic) (hn : 0 < P.natDegree)
    (hrel : P.eval₂ (Polynomial.eval₂RingHom φ X) Y = 0)
    (R : Subring E) (hφ : ∀ a : A, φ a ∈ R) (hXR : X ∈ R) (hYR : Y ∈ R)
    (hRle : R ≤ Subring.closure (Set.range φ ∪ {X, Y}))
    {S : Type*} [Field S] [Algebra k S] (red₀ : R →+* S)
    (hcompat : ∀ a : A, red₀ ⟨φ a, hφ a⟩ = algebraMap k S (red a))
    (hX : Transcendental k (red₀ ⟨X, hXR⟩))
    (hdeg : (IntermediateField.adjoin k {red₀ ⟨X, hXR⟩}).relfinrank
      (IntermediateField.adjoin k {red₀ ⟨X, hXR⟩, red₀ ⟨Y, hYR⟩}) = P.natDegree)
    (r : R) (hr : red₀ r = 0) :
    ∃ m : A, red m = 0 ∧ ∃ r' : R, r = ⟨φ m, hφ m⟩ * r' := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_CharPModel_exists_eq_const_mul_of_redHom_eq_zero.solution
