module
public import Definitions.Def_TaylorWiles_Primes
public import P2M.Util
public import P2M.Sol.S_FrobeniusDensity_statement
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] FrobeniusDensity.liesOver_ratBelow

open NumberField
theorem FrobeniusDensity.statement (L : Type*) [Field L] [NumberField L] [IsGalois ℚ L] :
    FrobeniusDensity.Statement L := by p2m_exact_reverting @_root_.P2MW.S_FrobeniusDensity_statement.solution
