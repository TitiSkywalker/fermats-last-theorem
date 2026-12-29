module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
public import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
public import Definitions.Def_CerednikDrinfeld_CartierModuleModel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_exists_nVarpi_eq_of_mem_etaPiece_zero_of_toLieQuot_eq

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

noncomputable section

namespace NoncritTransfer

open MvFormalGroup MvFormalGroup.CartierModule CerednikDrinfeld.GradedCartierModuleData

section Datum

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}
  (D : GradedCartierModuleData p B j)

end Datum

section Witt

variable {p : ℕ} [Fact p.Prime]

end Witt

end NoncritTransfer

end

open NoncritTransfer MvFormalGroup MvFormalGroup.CartierModule CerednikDrinfeld.GradedCartierModuleData in

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type} [CommRing B] [CharP B p] (j : Zp2 p →+* B)
    (X : FormalODModule p B)
    (hc : IsCompl (X.gradedPiece j 0) (X.gradedPiece j 1))
    (L : (X.toGradedCartierModuleData j hc).M →+ (X.toGradedCartierModuleData j hc).NMod)
    (hL : (X.toGradedCartierModuleData j hc).IsCanonicalLMap L)
    (hEta0 : ∀ z : (X.toGradedCartierModuleData j hc).NMod, z ∈ (X.toGradedCartierModuleData j hc).etaPiece L hL.isCartierLMap.map_verschiebung 0 ↔
      ∃ m : MvFormalGroup.CartierModule p X.F, m ∈ X.gradedPiece j 0 ∧ MvFormalGroup.CartierModule.endAct X.varpiEnd m = MvFormalGroup.CartierModule.verschiebungInt m ∧ z = (X.toGradedCartierModuleData j hc).nMk (m, 0))
    (hlift : ∀ m ∈ X.gradedPiece j 0, MvFormalGroup.CartierModule.endAct X.varpiEnd m = MvFormalGroup.CartierModule.verschiebungInt m →
      (∃ m₁ ∈ X.gradedPiece j 1, ∃ g : MvFormalGroup.CartierModule p X.F, m = MvFormalGroup.CartierModule.endAct X.varpiEnd m₁ + MvFormalGroup.CartierModule.verschiebungInt g) →
        ∃ z₁ ∈ (X.toGradedCartierModuleData j hc).etaPiece L hL.isCartierLMap.map_verschiebung 1, (X.toGradedCartierModuleData j hc).lambda z₁ = m)
    (z : (X.toGradedCartierModuleData j hc).NMod) (hz : z ∈ (X.toGradedCartierModuleData j hc).etaPiece L hL.isCartierLMap.map_verschiebung 0)
    (htan : ∃ m₁ ∈ X.gradedPiece j 1, (X.toGradedCartierModuleData j hc).toLieQuot z = (X.toGradedCartierModuleData j hc).vRange.mkQ (MvFormalGroup.CartierModule.endAct X.varpiEnd m₁)) :
    ∃ z₁ ∈ (X.toGradedCartierModuleData j hc).etaPiece L hL.isCartierLMap.map_verschiebung 1, (X.toGradedCartierModuleData j hc).nVarpi z₁ = z := by
  classical
  have hDV : ∀ m : CartierModule p X.F, (X.toGradedCartierModuleData j hc).verschiebung m = verschiebungInt m := fun _ => rfl
  have hDPi : ∀ m : CartierModule p X.F, (X.toGradedCartierModuleData j hc).varpi m = endAct X.varpiEnd m := fun _ => rfl
  have hnv : ∀ m m' : CartierModule p X.F, (X.toGradedCartierModuleData j hc).nVarpi ((X.toGradedCartierModuleData j hc).nMk (m, m')) = (X.toGradedCartierModuleData j hc).nMk ((X.toGradedCartierModuleData j hc).varpi m, (X.toGradedCartierModuleData j hc).varpi m') :=
    fun _ _ => rfl
  obtain ⟨m, hm, hPV, rfl⟩ := (hEta0 z).1 hz
  obtain ⟨m₁, hm₁, htq⟩ := htan
  have hta : (X.toGradedCartierModuleData j hc).toLieQuot ((X.toGradedCartierModuleData j hc).nMk (m, 0)) = (X.toGradedCartierModuleData j hc).vRange.mkQ m := rfl
  rw [hta, Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq, (X.toGradedCartierModuleData j hc).mem_vRange_iff] at htq
  obtain ⟨g, hg⟩ := htq
  rw [← hDPi] at hg
  have hmeq : m = (X.toGradedCartierModuleData j hc).varpi m₁ + (X.toGradedCartierModuleData j hc).verschiebung g := (sub_eq_iff_eq_add'.1 hg.symm)
  obtain ⟨z₁, hz₁, hlam⟩ := hlift m hm hPV ⟨m₁, hm₁, g, hmeq⟩
  refine ⟨z₁, hz₁, ?_⟩
  obtain ⟨⟨a, b⟩, rfl⟩ := (X.toGradedCartierModuleData j hc).nMk_surjective z₁
  rw [lambda_nMk] at hlam
  rw [hnv, ← hlam]
  have e : (((X.toGradedCartierModuleData j hc).varpi a, (X.toGradedCartierModuleData j hc).varpi b) : (X.toGradedCartierModuleData j hc).M × (X.toGradedCartierModuleData j hc).M) =
      ((X.toGradedCartierModuleData j hc).varpi a + (X.toGradedCartierModuleData j hc).verschiebung b, 0) - ((X.toGradedCartierModuleData j hc).verschiebung b, -(X.toGradedCartierModuleData j hc).varpi b) := by
    rw [Prod.mk_sub_mk, add_sub_cancel_right, zero_sub, neg_neg]
  rw [e, map_sub, nMk_verschiebung_neg_varpi, sub_zero]
