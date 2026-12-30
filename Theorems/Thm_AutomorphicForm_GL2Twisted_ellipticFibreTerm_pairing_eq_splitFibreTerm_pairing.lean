module
public import Definitions.Def_AutomorphicForm_GL2TwistedMonomialFibres
public import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
public import Mathlib.RingTheory.Polynomial.Chebyshev
public import Mathlib.Analysis.SpecialFunctions.Arcosh
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_GL2Twisted_ellipticFibreTerm_pairing_eq_splitFibreTerm_pairing
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AutomorphicForm.GL2Twisted Polynomial

theorem
AutomorphicForm.GL2Twisted.ellipticFibreTerm_pairing_eq_splitFibreTerm_pairing
    (k : ℕ) (hk : 2 ≤ k) (r T : ℝ) (hr : 0 < r) (hT : 2 * r ≤ T) :
    (∫ θ in (0 : ℝ)..Real.pi,
        ellipticFibreTerm 0 0 T r θ * (((Chebyshev.U ℝ ((k : ℤ) - 2)).eval (Real.cos θ) : ℝ) : ℂ)) =
      (2 * Real.pi / r : ℂ) *
        ∫ t in (-Real.arcosh (T / (2 * r)))..Real.arcosh (T / (2 * r)),
          (Real.exp (-(((k : ℝ) - 1) * |t|)) : ℂ) * splitFibreTerm 0 0 T (r * Real.exp t) (r * Real.exp (-t)) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_GL2Twisted_ellipticFibreTerm_pairing_eq_splitFibreTerm_pairing.solution
