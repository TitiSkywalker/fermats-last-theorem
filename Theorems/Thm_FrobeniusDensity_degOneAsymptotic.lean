module
public import Definitions.Def_FrobeniusDensity_DegOneAsymptotic
public import P2M.Util
public import P2M.Sol.S_FrobeniusDensity_degOneAsymptotic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] FrobeniusDensity.liesOver_ratBelow

open NumberField
theorem FrobeniusDensity.degOneAsymptotic (L : Type*) [Field L] [NumberField L] [IsGalois ℚ L] :
    FrobeniusDensity.DegOneAsymptotic L := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusDensity_degOneAsymptotic.solution
