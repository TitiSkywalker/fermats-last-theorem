module
public import Definitions.Def_FrobeniusDensity_DegOneAsymptotic
public import P2M.Util
public import P2M.Sol.S_FrobeniusDensity_statement_of_degOneAsymptotic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField
theorem FrobeniusDensity.statement_of_degOneAsymptotic (L : Type*) [Field L] [NumberField L]
    [IsGalois ℚ L] (hL : FrobeniusDensity.DegOneAsymptotic L) :
    FrobeniusDensity.Statement L := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusDensity_statement_of_degOneAsymptotic.solution
