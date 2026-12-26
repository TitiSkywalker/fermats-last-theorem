module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateSeam
public import Definitions.Def_GroupCohomology_TateShiftMaps
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_tateMap_id

set_option autoImplicit false
universe u
open CategoryTheory Rep

theorem solution {k G : Type u} [CommRing k] [Group G] [Fintype G] (A : Rep.{u} k G) (n : ℤ) :
    Rep.tateMap (𝟙 A) n = 𝟙 (A.tateCohomology n) := by
  match n with
  | Int.ofNat (m + 1) => exact groupCohomology.map_id (m + 1)
  | Int.ofNat 0 =>
    show ModuleCat.ofHom (Rep.tateH0Map (𝟙 A)) = _
    rw [Rep.tateH0Map_id]
    rfl
  | Int.negSucc 0 =>
    show ModuleCat.ofHom (Rep.tateHneg1Map (𝟙 A)) = _
    rw [Rep.tateHneg1Map_id]
    rfl
  | Int.negSucc (m + 1) => exact groupHomology.map_id (m + 1)
