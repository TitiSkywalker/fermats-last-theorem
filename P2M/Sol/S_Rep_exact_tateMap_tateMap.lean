module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import Theorems.Thm_Rep_exact_tateH0Map_tateH0Map
public import Theorems.Thm_Rep_exact_tateHneg1Map_tateHneg1Map
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_exact_tateMap_tateMap

set_option autoImplicit false
universe u
open CategoryTheory Rep

theorem solution {k G : Type u} [CommRing k] [Group G] [Fintype G]
    {X : ShortComplex (Rep.{u} k G)} (hX : X.ShortExact) (n : ℤ) :
    Function.Exact (Rep.tateMap X.f n).hom (Rep.tateMap X.g n).hom := by
  match n with
  | Int.ofNat (m + 1) =>
    exact LinearMap.exact_iff.2 (groupCohomology.mapShortComplex₂_exact hX (m + 1)).moduleCat_range_eq_ker.symm
  | Int.ofNat 0 => exact Rep.exact_tateH0Map_tateH0Map hX
  | Int.negSucc 0 => exact Rep.exact_tateHneg1Map_tateHneg1Map hX
  | Int.negSucc (m + 1) =>
    exact LinearMap.exact_iff.2 (groupHomology.mapShortComplex₂_exact hX (m + 1)).moduleCat_range_eq_ker.symm
