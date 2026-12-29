module
public import Mathlib
public import Definitions.Def_ValuationSubring_ResidueValuationSubring
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_ringKrullDim_eq_ringKrullDim_residueValuationSubring_add
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ValuationSubring.ringKrullDim_eq_ringKrullDim_residueValuationSubring_add
    {L : Type*} [Field L] (A S : ValuationSubring L) (h : A ≤ S) :
    ringKrullDim A = ringKrullDim (A.residueValuationSubring S h) + ringKrullDim S := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_ringKrullDim_eq_ringKrullDim_residueValuationSubring_add.solution
