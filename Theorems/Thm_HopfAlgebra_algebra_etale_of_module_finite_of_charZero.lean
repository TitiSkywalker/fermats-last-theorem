module
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Etale.Field
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_algebra_etale_of_module_finite_of_charZero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem HopfAlgebra.algebra_etale_of_module_finite_of_charZero
    (K : Type*) [Field K] [CharZero K]
    (A : Type*) [CommRing A] [HopfAlgebra K A] [Module.Finite K A] :
    Algebra.Etale K A := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_algebra_etale_of_module_finite_of_charZero.solution
