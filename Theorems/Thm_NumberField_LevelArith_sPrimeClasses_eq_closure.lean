module
public import Mathlib
public import Definitions.Def_GroupCohomology_ContinuousUnramified
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevel
public import Definitions.Def_GroupCohomology_ContinuousUnramifiedLevelMap
public import Definitions.Def_NumberField_LevelArithmeticModP
public import P2M.Util
public import P2M.Sol.S_NumberField_LevelArith_sPrimeClasses_eq_closure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open NumberField.LevelArith
open scoped NumberField.LevelArith

theorem NumberField.LevelArith.sPrimeClasses_eq_closure
    (E F : Type) [Field E] [Field F] [NumberField F] [Algebra E F] (S : Set Nat.Primes) :
    sPrimeClasses E F S = Subgroup.closure (primeClass F '' placesOverPrimes F S) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_LevelArith_sPrimeClasses_eq_closure.solution
