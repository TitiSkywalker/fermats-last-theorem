module
public import Mathlib
public import Definitions.Def_ProjectiveLineMatrixAction
public import Definitions.Def_HeckeEis_BinaryFormRep
public import P2M.Util
public import P2M.Sol.S_HeckeEis_binaryFormEval_binaryFormRepSL
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped MatrixGroups

theorem HeckeEis.binaryFormEval_binaryFormRepSL (p : ℕ) [Fact p.Prime] (K : Type*) [CommRing K] [CharP K p] (g : SL(2, ℤ)) :
    HeckeEis.binaryFormEval p K ∘ₗ HeckeEis.binaryFormRepSL K (p - 1) g
      = HeckeEis.projLineRepSL p K g ∘ₗ HeckeEis.binaryFormEval p K := by p2m_exact_reverting @_root_.P2MW.S_HeckeEis_binaryFormEval_binaryFormRepSL.solution
