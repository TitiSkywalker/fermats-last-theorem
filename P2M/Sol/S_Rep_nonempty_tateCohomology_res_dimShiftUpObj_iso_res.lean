module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateDimensionShift
public import Definitions.Def_GroupCohomology_TateSeam
public import Theorems.Thm_Rep_nonempty_tateCohomology_iso_of_shortExact_of_isZero
public import Theorems.Thm_Rep_shortExact_map_resFunctor
public import Theorems.Thm_Rep_dimShiftUp_shortExact
public import Theorems.Thm_Rep_isZero_tateCohomology_res_indBot
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_nonempty_tateCohomology_res_dimShiftUpObj_iso_res
attribute [-simp] Representation.TateResCor.cosetDecomp_apply Rep.coe_tateHneg1Res_apply Representation.TateResCor.coe_tateHneg1Cores_apply Representation.TateResCor.tateH0Res_mk Rep.coe_tateHneg1Cores_apply Rep.tateH0Res_mk Representation.TateResCor.coe_cosetNormInvariants_apply Rep.tateH0Cores_mk Representation.TateResCor.coinvariantsCores_mk Representation.TateResCor.coinvariantsTransfer_mk Representation.TateResCor.tateH0Cores_mk Representation.TateResCor.coe_tateHneg1Res_apply

set_option autoImplicit false
universe u
open CategoryTheory Rep

theorem solution {k G : Type u} [CommRing k] [Group G] [Fintype G]
    (S : Subgroup G) [Fintype S] (A : Rep.{u} k G) (q : ℤ) :
    Nonempty ((Rep.res S.subtype A.dimShiftUpObj).tateCohomology q ≅ (Rep.res S.subtype A).tateCohomology (q + 1)) :=
  Rep.nonempty_tateCohomology_iso_of_shortExact_of_isZero
    (Rep.shortExact_map_resFunctor S.subtype (Rep.dimShiftUp_shortExact A)) q
    (Rep.isZero_tateCohomology_res_indBot S A q) (Rep.isZero_tateCohomology_res_indBot S A (q + 1))
