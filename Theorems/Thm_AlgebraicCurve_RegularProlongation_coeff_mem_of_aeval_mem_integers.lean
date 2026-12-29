module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_RegularProlongation_coeff_mem_of_aeval_mem_integers
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve

theorem AlgebraicCurve.RegularProlongation.coeff_mem_of_aeval_mem_integers
    {L : Type*} [Field L] (A : ValuationSubring L)
    {F : Type*} [Field F] [Algebra L F]
    {Fbar : Type*} [Field Fbar] [Algebra (IsLocalRing.ResidueField A) Fbar]
    (R : RegularProlongation A F Fbar)
    (x : R.integers) (hx : Transcendental (IsLocalRing.ResidueField A) (R.residue x))
    (c : Polynomial L) (hc : Polynomial.aeval (x : F) c ∈ R.integers) (i : ℕ) :
    c.coeff i ∈ A := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_RegularProlongation_coeff_mem_of_aeval_mem_integers.solution
