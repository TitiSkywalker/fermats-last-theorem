module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import P2M.Util
public import P2M.Sol.S_RubinSilverberg_exists_isKleinDatum
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open RubinSilverberg
theorem RubinSilverberg.exists_isKleinDatum {K : Type*} [Field K] [IsAlgClosed K] [CharZero K] (a b : K) (hD : 4 * a ^ 3 + 27 * b ^ 2 ≠ 0) : ∃ u₀ : K, RubinSilverberg.IsKleinDatum a b u₀ := by p2m_exact_reverting @_root_.P2MW.S_RubinSilverberg_exists_isKleinDatum.solution
