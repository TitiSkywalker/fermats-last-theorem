module
public import Definitions.Def_TaylorWiles_Primes
public import Mathlib.NumberTheory.RamificationInertia.Galois
public import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
public import P2M.Util
public import P2M.Sol.S_Matrix_hasDistinctRationalEigenvalues_of_isConj
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Matrix.hasDistinctRationalEigenvalues_of_isConj {R : Type*} [CommRing R]
    {M N : Matrix (Fin 2) (Fin 2) R} (h : IsConj M N)
    (hM : M.HasDistinctRationalEigenvalues) : N.HasDistinctRationalEigenvalues := by p2m_exact_reverting @_root_.P2MW.S_Matrix_hasDistinctRationalEigenvalues_of_isConj.solution
