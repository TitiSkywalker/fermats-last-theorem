module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_convPow_natCard_algHom_algebraicClosure_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe v

theorem HopfAlgebra.convPow_natCard_algHom_algebraicClosure_eq_one
    (K : Type) [CommRing K] [HopfAlgebra ℤ K] [Algebra.FiniteType ℤ K] [Module.Flat ℤ K]
    (T : Type v) [CommRing T] (f : WithConv (K →ₐ[ℤ] T)) :
    f ^ Nat.card (K →ₐ[ℤ] AlgebraicClosure ℚ) = 1 := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_convPow_natCard_algHom_algebraicClosure_eq_one.solution
