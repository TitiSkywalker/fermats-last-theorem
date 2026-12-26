module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Theorems.Thm_Rep_exact_tateH0Map_tateDelta0
public import Theorems.Thm_Rep_exact_tateHneg1Map_tateDeltaNeg1
public import Theorems.Thm_Rep_exact_map_tateDeltaNeg2
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_exact_tateMap_tateDelta

set_option autoImplicit false
universe u
open CategoryTheory Rep

theorem solution {k G : Type u} [CommRing k] [Group G] [Fintype G]
    {X : ShortComplex (Rep.{u} k G)} (hX : X.ShortExact) (n : ℤ) :
    Function.Exact (Rep.tateMap X.g n).hom (Rep.tateδ hX n).hom := by
  match n with
  | Int.ofNat (m + 1) =>
    exact LinearMap.exact_iff.2
      (groupCohomology.mapShortComplex₃_exact hX (rfl : m + 1 + 1 = m + 2)).moduleCat_range_eq_ker.symm
  | Int.ofNat 0 => exact Rep.exact_tateH0Map_tateDelta0 hX
  | Int.negSucc 0 => exact Rep.exact_tateHneg1Map_tateDeltaNeg1 hX
  | Int.negSucc 1 => exact Rep.exact_map_tateDeltaNeg2 hX
  | Int.negSucc (m + 2) =>
    exact LinearMap.exact_iff.2
      (groupHomology.mapShortComplex₃_exact hX (rfl : m + 1 + 1 = m + 2)).moduleCat_range_eq_ker.symm
