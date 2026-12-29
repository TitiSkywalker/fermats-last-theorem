module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.RingTheory.Polynomial.ScaleRoots
public import Mathlib.RingTheory.Polynomial.Subring
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.Adjoin.Polynomial.Basic
public import Mathlib.Data.Complex.Basic
public import P2M.Util
public import P2M.Sol.S_ModularCurve_exists_int_ne_zero_isIntegral_adjoin_int_of_isIntegral_adjoin_rat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.exists_int_ne_zero_isIntegral_adjoin_int_of_isIntegral_adjoin_rat (t x : LaurentSeries ℚ) (hx : IsIntegral (Algebra.adjoin ℚ ({t} : Set (LaurentSeries ℚ))) x) :
    ∃ d : ℤ, d ≠ 0 ∧
      IsIntegral (Algebra.adjoin ℤ ({t} : Set (LaurentSeries ℚ)))
        (algebraMap ℚ (LaurentSeries ℚ) (d : ℚ) * x) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_int_ne_zero_isIntegral_adjoin_int_of_isIntegral_adjoin_rat.solution
