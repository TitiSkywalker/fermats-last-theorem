module
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.FiniteType
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_isReduced_of_finiteType_of_isAlgClosed_of_charZero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem HopfAlgebra.isReduced_of_finiteType_of_isAlgClosed_of_charZero
    (K : Type*) [Field K] [CharZero K] [IsAlgClosed K]
    (A : Type*) [CommRing A] [HopfAlgebra K A] [Algebra.FiniteType K A] :
    IsReduced A := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_isReduced_of_finiteType_of_isAlgClosed_of_charZero.solution
