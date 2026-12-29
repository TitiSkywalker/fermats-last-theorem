module
public import Mathlib.RingTheory.Etale.StandardEtale
public import Mathlib.RingTheory.Unramified.LocalRing
public import Mathlib.RingTheory.DiscreteValuationRing.TFAE
public import Mathlib.RingTheory.Flat.Localization
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Filtration
public import Mathlib.RingTheory.Localization.Submodule
public import Mathlib.RingTheory.Ideal.GoingUp
public import Mathlib.RingTheory.FiniteType
public import Mathlib.Algebra.Polynomial.Bivariate
public import P2M.Util
public import P2M.Sol.S_ModularCurve_CharPModel_isDiscreteValuationRing_localizationAtPrime_of_derivative_evalEval_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Polynomial
open scoped Polynomial.Bivariate
set_option maxSynthPendingDepth 3 in
theorem ModularCurve.CharPModel.isDiscreteValuationRing_localizationAtPrime_of_derivative_evalEval_ne_zero
    {k : Type*} [Field k] (P : k[X][Y]) (hP : P.Monic) (a b : k)
    (hder : (Polynomial.derivative P).evalEval a b ≠ 0)
    [hm : (Ideal.span {Ideal.Quotient.mk (Ideal.span {P}) (C (X - C a)),
        Ideal.Quotient.mk (Ideal.span {P}) (Y - CC b)}).IsMaximal] :
    ∃ _ : IsDomain (Localization.AtPrime (Ideal.span
      {Ideal.Quotient.mk (Ideal.span {P}) (C (X - C a)),
       Ideal.Quotient.mk (Ideal.span {P}) (Y - CC b)})),
    IsDiscreteValuationRing (Localization.AtPrime (Ideal.span
      {Ideal.Quotient.mk (Ideal.span {P}) (C (X - C a)),
       Ideal.Quotient.mk (Ideal.span {P}) (Y - CC b)})) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_CharPModel_isDiscreteValuationRing_localizationAtPrime_of_derivative_evalEval_ne_zero.solution
