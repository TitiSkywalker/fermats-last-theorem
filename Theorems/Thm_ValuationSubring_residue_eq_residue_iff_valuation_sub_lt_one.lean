module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_residue_eq_residue_iff_valuation_sub_lt_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.residue_eq_residue_iff_valuation_sub_lt_one {K : Type*} [Field K]
    (A : ValuationSubring K) {a b : K} (ha : a ∈ A) (hb : b ∈ A) :
    IsLocalRing.residue A ⟨a, ha⟩ = IsLocalRing.residue A ⟨b, hb⟩ ↔ A.valuation (a - b) < 1 := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_residue_eq_residue_iff_valuation_sub_lt_one.solution
