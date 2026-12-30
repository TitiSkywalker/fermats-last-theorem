module
public import Mathlib
public import Theorems.Thm_CerednikDrinfeld_GradedCartierModuleData_nsmul_nMap_mem_eta_of_mem_eta_of_cast_eq_zero
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
public import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
public import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
public import Definitions.Def_CerednikDrinfeld_MumfordVertexType
public import Definitions.Def_CerednikDrinfeld_OmegaTubes
public import Definitions.Def_CerednikDrinfeld_CartierModuleModel
public import Definitions.Def_CerednikDrinfeld_CartierQuadruple
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_Rigidified_nsmul_rigidNum_mem_eta

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

open MvFormalGroup MvFormalGroup.CartierModule CerednikDrinfeld.GradedCartierModuleData

theorem solution
    {p : ℕ} [Fact p.Prime] {O : Type} [CommRing O] (ι : Zp2 p →+* O)
    {Φ : FormalODModule p (O ⧸ pIdeal p O)}
    (hcΦ : IsCompl (Φ.gradedPiece (Rigidified.jbar ι) 0) (Φ.gradedPiece (Rigidified.jbar ι) 1))
    (rΦ : (Fin 2 → ℤ_[p]) →+ (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).NMod)
    (LΦ : (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).M →+
      (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).NMod)
    (hLΦ : (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).IsCartierLMap LΦ)
    (hrΦ : ∀ w, rΦ w ∈ (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).eta LΦ hLΦ.map_verschiebung)
    {B : Type} [CommRing B] (ψ : O →+* B) (t : Rigidified p Φ B)
    (hOD : FormalODModule.IsODHom (t.Φbar ψ) t.Xbar t.ρ)
    {S : Type} [CommRing S] (g : B →+* S)
    (hcb : t.IsGradedSbar ι ψ g) (hcΦg : Rigidified.IsGradedPhiS (Φ := Φ) ι ψ g)
    (Lb : ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb).M →+
      ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb).NMod)
    (hLb : ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb).IsCartierLMap Lb)
    (w : Fin 2 → ℤ_[p]) :
    p • Rigidified.rigidNum ι hcΦ rΦ ψ t hOD g hcb hcΦg w ∈
      ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb).eta Lb hLb.map_verschiebung := by

  let f : CartierModule p Φ.F →+ CartierModule p (t.XbarS g).F :=
    (Rigidified.rhoC ψ t hOD.1 g).comp (Rigidified.bcPhi (Φ := Φ) ψ g)
  have hV : ∀ x, f ((Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).verschiebung x) = ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb).verschiebung (f x) := fun x => by
    show Rigidified.rhoC ψ t hOD.1 g (Rigidified.bcPhi (Φ := Φ) ψ g (verschiebungInt x)) =
      verschiebungInt (Rigidified.rhoC ψ t hOD.1 g (Rigidified.bcPhi (Φ := Φ) ψ g x))
    rw [Rigidified.bcPhi_verschiebungInt, Rigidified.rhoC_verschiebungInt]
  have hPi : ∀ x, f ((Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).varpi x) = ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb).varpi (f x) := fun x => by
    show Rigidified.rhoC ψ t hOD.1 g (Rigidified.bcPhi (Φ := Φ) ψ g (endAct Φ.varpiEnd x)) =
      endAct (t.XbarS g).varpiEnd (Rigidified.rhoC ψ t hOD.1 g (Rigidified.bcPhi (Φ := Φ) ψ g x))
    rw [Rigidified.bcPhi_endAct_varpiEnd, Rigidified.rhoC_endAct_varpiEnd ψ t hOD g]
  have hF : ∀ x, f ((Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).frobenius x) = ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb).frobenius (f x) := fun x => by
    show Rigidified.rhoC ψ t hOD.1 g (Rigidified.bcPhi (Φ := Φ) ψ g (CartierModule.frobenius x)) =
      CartierModule.frobenius (Rigidified.rhoC ψ t hOD.1 g (Rigidified.bcPhi (Φ := Φ) ψ g x))
    show CartierModule.map _ (baseChange _ (baseChange _ (CartierModule.frobenius x))) =
      CartierModule.frobenius (CartierModule.map _ (baseChange _ (baseChange _ x)))
    rw [baseChangeEq_frobenius, baseChangeEq_frobenius, map_frobenius]

  have key : Rigidified.rigidNum ι hcΦ rΦ ψ t hOD g hcb hcΦg w = (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).nMap ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb) f hV hPi (rΦ w) := by
    obtain ⟨⟨a, b⟩, hab⟩ := (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).nMk_surjective (rΦ w)
    show (((Rigidified.PhibarS (Φ := Φ) ψ g).toGradedCartierModuleData (Rigidified.jPhiS ι ψ g) hcΦg).nMap ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb)
        (Rigidified.rhoC ψ t hOD.1 g) (Rigidified.rhoC_verschiebungInt ψ t hOD.1 g)
        (Rigidified.rhoC_endAct_varpiEnd ψ t hOD g))
      (((Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).nMap ((Rigidified.PhibarS (Φ := Φ) ψ g).toGradedCartierModuleData (Rigidified.jPhiS ι ψ g) hcΦg)
        (Rigidified.bcPhi (Φ := Φ) ψ g) (Rigidified.bcPhi_verschiebungInt (Φ := Φ) ψ g)
        (Rigidified.bcPhi_endAct_varpiEnd (Φ := Φ) ψ g)) (rΦ w)) = (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ).nMap ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb) f hV hPi (rΦ w)
    rw [← hab, nMap_nMk, nMap_nMk, nMap_nMk]
    rfl
  have hp0 : ((p : ℕ) : S ⧸ pIdeal p S) = 0 :=
    Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span (Set.mem_singleton _))
  rw [key]
  exact CerednikDrinfeld.GradedCartierModuleData.nsmul_nMap_mem_eta_of_mem_eta_of_cast_eq_zero p hp0 (Φ.toGradedCartierModuleData (Rigidified.jbar ι) hcΦ) ((t.XbarS g).toGradedCartierModuleData (Rigidified.jSbar ι ψ g) hcb) f hF hV hPi
    LΦ hLΦ Lb hLb (rΦ w) (hrΦ w)
