module
public import Mathlib
public import Definitions.Def_ValuationSubring_ResidueValuationSubring
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_residueValuationSubring_valuation_lt_one_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.residueValuationSubring_valuation_lt_one_iff
    {L : Type*} [Field L] (A S : ValuationSubring L) (h : A ≤ S) (a : A) :
    (A.residueValuationSubring S h).valuation (IsLocalRing.residue S (A.inclusion S h a)) < 1 ↔
      A.valuation (a : L) < 1 := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_residueValuationSubring_valuation_lt_one_iff.solution
