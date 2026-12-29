module
public import Mathlib
public import Definitions.Def_GroupCohomology_TateCohomology
public import Definitions.Def_GroupCohomology_TateDimensionShift
public import Theorems.Thm_Rep_nonempty_tateCohomology_iso_of_iso
public import Theorems.Thm_Rep_nonempty_res_indBot_iso
public import Theorems.Thm_Rep_isZero_tateCohomology_indBot
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Rep_isZero_tateCohomology_res_indBot
attribute [-simp] Representation.TateResCor.cosetDecomp_apply Rep.coe_tateHneg1Res_apply Representation.TateResCor.coe_tateHneg1Cores_apply Representation.TateResCor.tateH0Res_mk Rep.coe_tateHneg1Cores_apply Rep.tateH0Res_mk Representation.TateResCor.coe_cosetNormInvariants_apply Rep.tateH0Cores_mk Representation.TateResCor.coinvariantsCores_mk Representation.TateResCor.coinvariantsTransfer_mk Representation.TateResCor.tateH0Cores_mk Representation.TateResCor.coe_tateHneg1Res_apply

set_option autoImplicit false
universe u
open CategoryTheory Rep

theorem solution {k G : Type u} [CommRing k] [Group G]
    (S : Subgroup G) [Fintype S] (A : Rep.{u} k G) (q : ℤ) :
    CategoryTheory.Limits.IsZero ((Rep.res S.subtype A.indBot).tateCohomology q) := by
  obtain ⟨e⟩ := Rep.nonempty_res_indBot_iso S A
  obtain ⟨e'⟩ := Rep.nonempty_tateCohomology_iso_of_iso e q
  exact (Rep.isZero_tateCohomology_indBot (Rep.trivial k S ((G ⧸ S) →₀ A)) q).of_iso e'
