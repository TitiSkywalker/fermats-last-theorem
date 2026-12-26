module
public import Mathlib
public import Definitions.Def_Mathlib_RingTheory_Valuation_UpperRamificationGroup
public import Definitions.Def_Mathlib_RingTheory_Invariant_FixedSubringLocal
public import Definitions.Def_RamificationChain_Wild
public import Theorems.Thm_IsLocalRing_upperRamificationQuotientCompat_of_map_lowerRamificationGroup_mk_eq
public import Theorems.Thm_IsDiscreteValuationRing_map_lowerRamificationGroup_mk_eq_of_isSeparable_residueField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsDiscreteValuationRing_hasseArfChain_lowerRamificationGroup_of_forall_isCyclic_quotient
attribute [-simp] IsLocalRing.lowerRamificationGroup_subgroupOf IsLocalRing.lowerRamificationGroup_map_subtype ValuationSubring.lowerRamificationGroup_map_subtype ValuationSubring.lowerRamificationGroup_subgroupOf

set_option autoImplicit false

namespace HasseArfRed

open IsLocalRing

section upper
variable {R : Type*} [CommRing R] [IsLocalRing R] {G : Type*} [Group G] [Finite G] [MulSemiringAction G R]

end upper

section cyclicQuotient
variable {G : Type*} [Group G] [Finite G] [IsMulCommutative G]

end cyclicQuotient

end HasseArfRed

