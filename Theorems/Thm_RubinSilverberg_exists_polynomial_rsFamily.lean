module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import P2M.Util
public import P2M.Sol.S_RubinSilverberg_exists_polynomial_rsFamily
public import Mathlib.Algebra.CharZero.Infinite
public import Mathlib.Algebra.Lie.OfAssociative
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open RubinSilverberg
theorem RubinSilverberg.exists_polynomial_rsFamily (a b l : ℚ) (ha : a ≠ 0) (hb : b ≠ 0) (u₀ : AlgebraicClosure ℚ) (h : IsKleinDatum (algebraMap ℚ (AlgebraicClosure ℚ) a) (algebraMap ℚ (AlgebraicClosure ℚ) b) u₀) : ∃ pa pb : Polynomial ℚ, pa.natDegree ≤ 20 ∧ pb.natDegree ≤ 30 ∧ ∀ t : AlgebraicClosure ℚ, rsFamilyA (algebraMap ℚ (AlgebraicClosure ℚ) a) u₀ (algebraMap ℚ (AlgebraicClosure ℚ) l) t = (pa.map (algebraMap ℚ (AlgebraicClosure ℚ))).eval t ∧ rsFamilyB (algebraMap ℚ (AlgebraicClosure ℚ) b) u₀ (algebraMap ℚ (AlgebraicClosure ℚ) l) t = (pb.map (algebraMap ℚ (AlgebraicClosure ℚ))).eval t := by p2m_exact_reverting @_root_.P2MW.S_RubinSilverberg_exists_polynomial_rsFamily.solution
