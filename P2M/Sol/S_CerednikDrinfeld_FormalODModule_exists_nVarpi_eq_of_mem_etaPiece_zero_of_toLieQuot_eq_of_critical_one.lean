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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_exists_nVarpi_eq_of_mem_etaPiece_zero_of_toLieQuot_eq_of_critical_one

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

noncomputable section

namespace NoncritTransfer

open MvFormalGroup MvFormalGroup.CartierModule CerednikDrinfeld.GradedCartierModuleData

section Datum

variable {p : ℕ} [Fact p.Prime] {B : Type} [CommRing B] {j : Zp2 p →+* B}
  (D : GradedCartierModuleData p B j)

theorem fin_two_add_one_add_one (l : Fin 2) : l + 1 + 1 = l := by
  fin_cases l <;> rfl

theorem exists_piece_split (l : Fin 2) (g : D.M) :
    ∃ g₁ ∈ D.piece l, ∃ g₂ ∈ D.piece (l + 1), g = g₁ + g₂ := by
  have hsup : D.piece 0 ⊔ D.piece 1 = ⊤ := D.isCompl_piece.sup_eq_top
  have hg : g ∈ D.piece 0 ⊔ D.piece 1 := by rw [hsup]; exact Submodule.mem_top
  obtain ⟨g0, hg0, g1, hg1, rfl⟩ := Submodule.mem_sup.1 hg
  fin_cases l
  · exact ⟨g0, hg0, g1, hg1, rfl⟩
  · exact ⟨g1, hg1, g0, hg0, add_comm _ _⟩

theorem eq_zero_of_mem_piece_of_mem_piece_add_one (l : Fin 2) (m : D.M) (h₁ : m ∈ D.piece l)
    (h₂ : m ∈ D.piece (l + 1)) : m = 0 := by
  have hd := D.isCompl_piece.disjoint
  rw [Submodule.disjoint_def] at hd
  fin_cases l
  · exact hd _ h₁ h₂
  · exact hd _ h₂ h₁

theorem mem_piece_of_verschiebung_mem (hV : Function.Injective D.verschiebung) (l : Fin 2) (g : D.M)
    (hg : D.verschiebung g ∈ D.piece (l + 1)) : g ∈ D.piece l := by
  obtain ⟨g₁, hg₁, g₂, hg₂, rfl⟩ := exists_piece_split D l g
  have h2 : D.verschiebung g₂ ∈ D.piece l := by
    have := D.verschiebung_mem (l + 1) g₂ hg₂
    rwa [fin_two_add_one_add_one] at this
  have h2' : D.verschiebung g₂ ∈ D.piece (l + 1) := by
    have h1 : D.verschiebung g₁ ∈ D.piece (l + 1) := D.verschiebung_mem l g₁ hg₁
    have := Submodule.sub_mem _ hg h1
    rwa [map_add, add_sub_cancel_left] at this
  have hz : D.verschiebung g₂ = 0 := eq_zero_of_mem_piece_of_mem_piece_add_one D l _ h2 h2'
  have : g₂ = 0 := hV (by rw [hz, map_zero])
  rw [this, add_zero]
  exact hg₁

theorem mem_nPiece_iff (l : Fin 2) (z : D.NMod) :
    z ∈ D.nPiece l ↔ ∃ m m' : D.M, m ∈ D.piece l ∧ m' ∈ D.piece l ∧ D.nMk (m, m') = z := by
  constructor
  · rintro ⟨⟨m, m'⟩, hmm, rfl⟩
    exact ⟨m, m', hmm.1, hmm.2, rfl⟩
  · rintro ⟨m, m', hm, hm', rfl⟩
    exact ⟨(m, m'), ⟨hm, hm'⟩, rfl⟩

theorem nMk_mem_nPiece (l : Fin 2) {m m' : D.M} (hm : m ∈ D.piece l) (hm' : m' ∈ D.piece l) :
    D.nMk (m, m') ∈ D.nPiece l :=
  (mem_nPiece_iff D l _).2 ⟨m, m', hm, hm', rfl⟩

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
    (h1 : ∀ m ∈ X.gradedPiece j 1, ∃ g : MvFormalGroup.CartierModule p X.F, MvFormalGroup.CartierModule.verschiebungInt g = MvFormalGroup.CartierModule.endAct X.varpiEnd m)
    (hL1 : ∀ x y : MvFormalGroup.CartierModule p X.F, x ∈ X.gradedPiece j 1 →
      MvFormalGroup.CartierModule.verschiebungInt y = MvFormalGroup.CartierModule.endAct X.varpiEnd x → L x = (X.toGradedCartierModuleData j hc).nMk (y, 0))
    (z : (X.toGradedCartierModuleData j hc).NMod) (hz : z ∈ (X.toGradedCartierModuleData j hc).etaPiece L hL.isCartierLMap.map_verschiebung 0)
    (htan : ∃ m₁ ∈ X.gradedPiece j 1, (X.toGradedCartierModuleData j hc).toLieQuot z = (X.toGradedCartierModuleData j hc).vRange.mkQ (MvFormalGroup.CartierModule.endAct X.varpiEnd m₁)) :
    ∃ z₁ ∈ (X.toGradedCartierModuleData j hc).etaPiece L hL.isCartierLMap.map_verschiebung 1, (X.toGradedCartierModuleData j hc).nVarpi z₁ = z := by
  classical
  obtain ⟨S, instS, jS, φ, hφs, hS, Dl, hDl, f, hf, Ll, hLl, hpush⟩ := hL.exists_lift
  obtain ⟨hsemi, hF, hfV, hfPi, hpieces, γl, hγl, hγ⟩ := hf
  have hDV : ∀ m : CartierModule p X.F, (X.toGradedCartierModuleData j hc).verschiebung m = verschiebungInt m := fun _ => rfl
  have hDPi : ∀ m : CartierModule p X.F, (X.toGradedCartierModuleData j hc).varpi m = endAct X.varpiEnd m := fun _ => rfl
  have hDpiece : ∀ (l : Fin 2) (m : CartierModule p X.F), m ∈ (X.toGradedCartierModuleData j hc).piece l ↔ m ∈ X.gradedPiece j (l : ℕ) :=
    fun _ _ => Iff.rfl
  have hVinj : Function.Injective (X.toGradedCartierModuleData j hc).verschiebung := hγ.verschiebung_injective
  have hnv : ∀ m m' : CartierModule p X.F, (X.toGradedCartierModuleData j hc).nVarpi ((X.toGradedCartierModuleData j hc).nMk (m, m')) = (X.toGradedCartierModuleData j hc).nMk ((X.toGradedCartierModuleData j hc).varpi m, (X.toGradedCartierModuleData j hc).varpi m') :=
    fun _ _ => rfl
  obtain ⟨hze, hzn⟩ := AddSubgroup.mem_inf.1 hz
  obtain ⟨a, b, ha, hb, rfl⟩ := (mem_nPiece_iff (X.toGradedCartierModuleData j hc) 0 _).1 hzn
  obtain ⟨m₁, hm₁, htq⟩ := htan

  have hta : (X.toGradedCartierModuleData j hc).toLieQuot ((X.toGradedCartierModuleData j hc).nMk (a, b)) = (X.toGradedCartierModuleData j hc).vRange.mkQ a := rfl
  rw [hta, Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq, (X.toGradedCartierModuleData j hc).mem_vRange_iff] at htq
  obtain ⟨w, hw⟩ := htq
  obtain ⟨g₀, hg₀⟩ : ∃ g : (X.toGradedCartierModuleData j hc).M, (X.toGradedCartierModuleData j hc).verschiebung g = (X.toGradedCartierModuleData j hc).varpi m₁ := h1 m₁ hm₁

  rw [← hDPi] at hw
  have ha' : (X.toGradedCartierModuleData j hc).verschiebung (w + g₀) = a := by
    rw [map_add, hw, hg₀, sub_add_cancel]
  set a' : (X.toGradedCartierModuleData j hc).M := w + g₀ with ha'def
  have ha'0 : a' ∈ (X.toGradedCartierModuleData j hc).piece 1 := by
    apply mem_piece_of_verschiebung_mem (X.toGradedCartierModuleData j hc) hVinj 1
    rw [ha']
    exact ha
  set c := (X.toGradedCartierModuleData j hc).varpi a' + b with hcdef
  have hz0c : (X.toGradedCartierModuleData j hc).nMk (a, b) = (X.toGradedCartierModuleData j hc).nMk (0, c) := by
    have e : ((a, b) : (X.toGradedCartierModuleData j hc).M × (X.toGradedCartierModuleData j hc).M) = ((X.toGradedCartierModuleData j hc).verschiebung a', -(X.toGradedCartierModuleData j hc).varpi a') + (0, c) := by
      rw [Prod.mk_add_mk, add_zero, hcdef, neg_add_cancel_left, ha']
    rw [e, map_add, nMk_verschiebung_neg_varpi, zero_add]
  have hphi : (X.toGradedCartierModuleData j hc).phi L hL.isCartierLMap.map_verschiebung ((X.toGradedCartierModuleData j hc).nMk (a, b)) = (X.toGradedCartierModuleData j hc).nMk (c, 0) := by
    rw [phi_nMk, ← ha', hL.isCartierLMap.map_verschiebung, ← map_add, Prod.mk_add_mk, add_zero]
  have hfix : (X.toGradedCartierModuleData j hc).phi L hL.isCartierLMap.map_verschiebung ((X.toGradedCartierModuleData j hc).nMk (a, b)) = (X.toGradedCartierModuleData j hc).nMk (a, b) :=
    ((X.toGradedCartierModuleData j hc).mem_eta_iff L _ _).1 hze

  have hcc : (X.toGradedCartierModuleData j hc).nMk (c, -c) = 0 := by
    have e : ((c, -c) : (X.toGradedCartierModuleData j hc).M × (X.toGradedCartierModuleData j hc).M) = (c, 0) - (0, c) := by
      rw [Prod.mk_sub_mk, sub_zero, zero_sub]
    rw [e, map_sub, ← hphi, hfix, hz0c, sub_self]
  rw [nMk_apply, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at hcc
  obtain ⟨s, hs⟩ := hcc
  rw [nRelMap_apply] at hs
  have hVt : (X.toGradedCartierModuleData j hc).verschiebung ((X.toGradedCartierModuleData j hc).ofSigma s) = c := congrArg Prod.fst hs
  have hPt : (X.toGradedCartierModuleData j hc).varpi ((X.toGradedCartierModuleData j hc).ofSigma s) = c := by
    have h2 := congrArg (fun q => (X.toGradedCartierModuleData j hc).ofSigma q.2) hs
    simp only [ofSigma_toSigma] at h2
    exact neg_inj.1 h2
  set t := (X.toGradedCartierModuleData j hc).ofSigma s with htdef
  have hc1 : c ∈ (X.toGradedCartierModuleData j hc).piece 0 := Submodule.add_mem _ ((X.toGradedCartierModuleData j hc).varpi_mem 1 a' ha'0) hb
  have ht0 : t ∈ (X.toGradedCartierModuleData j hc).piece 1 := by
    apply mem_piece_of_verschiebung_mem (X.toGradedCartierModuleData j hc) hVinj 1
    rw [hVt]
    exact hc1
  have hLt : L t = (X.toGradedCartierModuleData j hc).nMk (t, 0) := hL1 t t ((hDpiece 1 t).1 ht0) (by rw [← hDV, ← hDPi, hVt, hPt])
  refine ⟨(X.toGradedCartierModuleData j hc).nMk (t, 0), AddSubgroup.mem_inf.2 ⟨((X.toGradedCartierModuleData j hc).mem_eta_iff L _ _).2 ?_, nMk_mem_nPiece (X.toGradedCartierModuleData j hc) 1 ht0 (Submodule.zero_mem _)⟩, ?_⟩
  · rw [phi_nMk, hLt, ← map_add, Prod.mk_add_mk, add_zero, add_zero]
  · rw [hnv, map_zero, hPt, ← hphi, hfix]
