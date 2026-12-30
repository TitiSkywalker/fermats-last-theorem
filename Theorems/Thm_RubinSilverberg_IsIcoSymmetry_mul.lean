module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import P2M.Util
public import P2M.Sol.S_RubinSilverberg_IsIcoSymmetry_mul
public import Mathlib.Algebra.Algebra.Rat
public import Mathlib.Algebra.Lie.OfAssociative
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open RubinSilverberg
theorem RubinSilverberg.IsIcoSymmetry.mul {K : Type*} [Field K] [CharZero K] {g h : Matrix (Fin 2) (Fin 2) K} (hg : IsIcoSymmetry g) (hh : IsIcoSymmetry h) : IsIcoSymmetry (g * h) := by p2m_exact_reverting @_root_.P2MW.S_RubinSilverberg_IsIcoSymmetry_mul.solution
