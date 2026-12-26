module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import P2M.Util
public import P2M.Sol.S_RubinSilverberg_isIcoSymmetry_icoU
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open RubinSilverberg
theorem RubinSilverberg.isIcoSymmetry_icoU {K : Type*} [Field K] [CharZero K] (ζ : K) (hζ : IsPrimitiveRoot ζ 5) : IsIcoSymmetry (icoU ζ) := by p2m_exact_reverting @_root_.P2MW.S_RubinSilverberg_isIcoSymmetry_icoU.solution
