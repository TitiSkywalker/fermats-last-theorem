module
public import Definitions.Def_FrobeniusDensity_DegOneAsymptotic
public import Theorems.Thm_FrobeniusDensity_degOneAsymptotic
public import Theorems.Thm_FrobeniusDensity_statement_of_degOneAsymptotic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_FrobeniusDensity_statement
attribute [-instance] FrobeniusDensity.liesOver_ratBelow

open NumberField

theorem solution (L : Type*) [Field L] [NumberField L] [IsGalois ℚ L] :
    FrobeniusDensity.Statement L :=
  FrobeniusDensity.statement_of_degOneAsymptotic L (FrobeniusDensity.degOneAsymptotic L)
