import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_CartierModule
import Definitions.Def_MvFormalGroup_CartierModuleHomothety
import Definitions.Def_MvFormalGroup_CartierModuleWittAction
import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
import Definitions.Def_MvFormalGroup_CartierModuleBaseChange
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_CartierGradedPiece
import Definitions.Def_CerednikDrinfeld_CartierStructureConstants
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
import Definitions.Def_CerednikDrinfeld_EdgeFamilyConstants
import Theorems.Thm_CerednikDrinfeld_FormalODModule_finite_and_projective_kerAlgebra_of_X_pow_mem
import Theorems.Thm_CerednikDrinfeld_FormalODModule_exists_X_pow_mem_span_of_hasKernelOfDegree
import Theorems.Thm_CerednikDrinfeld_FormalODModule_HasKernelOfDegree_comp
import Theorems.Thm_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_map
import Theorems.Thm_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_of_span_range_eq
import Theorems.Thm_MvPowerSeries_free_and_finite_and_finrank_quotient_span_range_X_pow
import Theorems.Thm_MvPowerSeries_finrank_quotient_map_eq_of_ker_le
import Theorems.Thm_CerednikDrinfeld_EdgeFamily_edgeRingCharP_exists_ker_le_and_forall_ker_le_of_apply_eq_zero
import Theorems.Thm_CerednikDrinfeld_FormalODModule_exists_hom_map_eq_add_verschiebungInt_of_endAct_varpiEnd_eq_teichmuller
import Theorems.Thm_MvPowerSeries_span_range_X_eq_ker_constantCoeff
import Theorems.Thm_CerednikDrinfeld_FormalODModule_exists_hom_map_eq_of_endAct_varpiEnd_eq_verschiebungInt
import Definitions.Def_CerednikDrinfeld_GradedCartierModuleData
import Definitions.Def_CerednikDrinfeld_GradedCartierNModule
import Definitions.Def_CerednikDrinfeld_CartierModuleModel
import Theorems.Thm_MvFormalGroup_CartierModule_existsUnique_addMonoidHom_apply_eq_of_frobenius_expansion
import Theorems.Thm_MvFormalGroup_CartierModule_exists_hom_forall_map_eq_of_algebra_padicInt
import Theorems.Thm_MvFormalGroup_CartierModule_eq_of_forall_map_eq_of_algebra_padicInt
import Theorems.Thm_MvFormalGroup_CartierModule_verschiebungInt_injective_of_algebra_padicInt
import Theorems.Thm_MvFormalGroup_CartierModule_existsUnique_eq_sum_verschiebungInt_iterate_homothety_add
import Theorems.Thm_MvFormalGroup_CartierModule_existsUnique_forall_eq_sum_range_verschiebungInt_iterate_add
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlanePoints
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
import Definitions.Def_CerednikDrinfeld_CartierQuadruple
import Theorems.Thm_CerednikDrinfeld_EdgeFamily_edgeRingCharP_eq_comp_of_apply_xi_eq_zero_of_apply_eta_eq_zero
import Theorems.Thm_CerednikDrinfeld_SpecialFormal_Rigidified_IsIsomorphic_map_ringHom
import Theorems.Thm_CerednikDrinfeld_SpecialFormal_Rigidified_IsCartierQuadruple_of_isIsomorphic
import Theorems.Thm_CerednikDrinfeld_SpecialFormal_Rigidified_IsAdmissible_map_ringHom
import Theorems.Thm_CerednikDrinfeld_FormalODModule_endAct_varpiEnd_eq_teichmuller_sub_smul_add_verschiebungInt_of_hasStructureConstants_edgeConstants
import Theorems.Thm_CerednikDrinfeld_FormalODModule_forall_isCartierQuadruple_map_node_line_eq_of_rigidNum_single_eq
import Theorems.Thm_CerednikDrinfeld_FormalODModule_IsSpecial_map
import Theorems.Thm_WittVector_nonempty_ringEquiv_quotient_pIdeal_of_perfectRing
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero
attribute [-instance] instTopologicallyFGOfFiniteType MvFormalGroup.SeriesPoint.instAddCommGroup MvFormalGroup.SeriesPoint.instNeg MvFormalGroup.SeriesPoint.instAdd MvFormalGroup.SeriesPoint.instZero MvFormalGroup.WittLaw.charP_mvPowerSeries MvFormalGroup.SeriesPoint.instAddGroup
attribute [-simp] MvFormalGroup.WittLaw.pairSeries_one MvFormalGroup.SeriesPoint.val_neg MvFormalGroup.WittLaw.coe_verPt MvFormalGroup.WittLaw.coeff_curveTautPt MvFormalGroup.WittLaw.coe_wittSMulPt MvFormalGroup.WittLaw.coe_frobPt MvFormalGroup.WittLaw.coeff_tautPt MvFormalGroup.WittLaw.coe_add_coeff MvFormalGroup.SeriesPoint.val_substPt MvFormalGroup.WittLaw.coeff_frobPt MvFormalGroup.WittLaw.pairSeries_zero MvFormalGroup.WittLaw.coeff_teichPt MvFormalGroup.SeriesPoint.val_mapPt MvFormalGroup.CartierModule.val_evalPtFun MvFormalGroup.CartierModule.presPiHom_apply MvFormalGroup.SeriesPoint.val_zero MvFormalGroup.SeriesPoint.val_add MvFormalGroup.CartierModule.val_evalPt MvFormalGroup.WittLaw.coeff_substPt MvFormalGroup.SeriesPoint.mk.injEq MvFormalGroup.SeriesPoint.mk.sizeOf_spec MvFormalGroup.WittLaw.coe_frobIntPt MvFormalGroup.BigWittLaw.projPoly_zero MvFormalGroup.BigWittLaw.constantCoeff_frobFactor MvFormalGroup.BigWittLaw.constantCoeff_geomSeries MvFormalGroup.BigWittLaw.wittCoordFam_apply MvFormalGroup.BigWittLaw.wittCoord_zero MvFormalGroup.BigWittLaw.constantCoeff_killProd MvFormalGroup.BigWittLaw.constantCoeff_genSeries MvFormalGroup.BigWittLaw.coeff_genSeries_zero MvFormalGroup.BigWittLaw.frobFam_apply MvFormalGroup.BigWittLaw.coeff_genSeries_succ MvFormalGroup.BigWittLaw.projFam_apply MvPowerSeries.blockPermEmbed_apply CerednikDrinfeld.SpecialFormal.ModuliPackage.GPoint.mk.injEq CerednikDrinfeld.SpecialFormal.ModuliPackage.G_map CerednikDrinfeld.SpecialFormal.ModuliPackage.GPoint.mk.sizeOf_spec CerednikDrinfeld.SpecialFormal.ModuliPackage.GPoint.map_ψ CerednikDrinfeld.SpecialFormal.ModuliPackage.G_obj

set_option autoImplicit false

universe u

open MvFormalGroup MvFormalGroup.CartierModule

namespace B29CMU

variable {p : ℕ} [hp : Fact p.Prime]

@[reducible] noncomputable def algebraPadicInt {B : Type u} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B) :
    Algebra (PadicInt p) B :=
  (j.comp ((WittVector.map (algebraMap (ZMod p) (GaloisField p 2))).comp
    (WittVector.equiv p).symm.toRingHom)).toAlgebra

section generic

variable {R : Type u} [CommRing R] {d d' : ℕ} {Φ : MvFormalGroup d R} {Φ' : MvFormalGroup d' R}
  [Φ.IsComm] [Φ'.IsComm]

local notation "VV" => (verschiebungInt : CartierModule p Φ →+ CartierModule p Φ)
local notation "VV'" => (verschiebungInt : CartierModule p Φ' →+ CartierModule p Φ')

noncomputable def iterV (N : ℕ) : CartierModule p Φ →+ CartierModule p Φ where
  toFun := (⇑VV)^[N]
  map_zero' := Function.iterate_fixed (map_zero _) N
  map_add' a b := by
    induction N generalizing a b with
    | zero => rfl
    | succ N ih => simp only [Function.iterate_succ_apply', ih, map_add]

@[scoped simp] theorem iterV_apply (N : ℕ) (a : CartierModule p Φ) : iterV (p := p) (Φ := Φ) N a = (⇑VV)^[N] a :=
  rfl

end generic

section main

variable {B : Type u} [CommRing B]

open CerednikDrinfeld in
theorem endAct_actEnd_natCast (X : FormalODModule p B) (n : ℕ) (f : CartierModule p X.F) :
    endAct (X.actEnd (n : Zp2 p)) f = n • f := by
  have h : X.actEnd (n : Zp2 p) = (n : MvFormalGroup.End X.F) := map_natCast X.actRingHom n
  rw [h, endAct_natCast]

open CerednikDrinfeld in

noncomputable def defect (X X' : FormalODModule p B)
    (θ : CartierModule p X.F →+ CartierModule p X'.F) (cc : Zp2 p) :
    CartierModule p X.F →+ CartierModule p X'.F :=
  θ.comp (endAct (X.actEnd cc) : CartierModule p X.F →+ CartierModule p X.F) -
    (endAct (X'.actEnd cc) : CartierModule p X'.F →+ CartierModule p X'.F).comp θ

section defect

open CerednikDrinfeld

variable (X X' : FormalODModule p B) (θ : CartierModule p X.F →+ CartierModule p X'.F)
  (hθV : ∀ f, θ (verschiebungInt f) = verschiebungInt (θ f))
  (hθH : ∀ (b : B) f, θ (homothety b f) = homothety b (θ f))

end defect

section claim

open CerednikDrinfeld

variable [Algebra (PadicInt p) B] (X X' : FormalODModule p B)
  (θ : CartierModule p X.F →+ CartierModule p X'.F)
  (hθV : ∀ f, θ (verschiebungInt f) = verschiebungInt (θ f))
  (hθH : ∀ (b : B) f, θ (homothety b f) = homothety b (θ f))
  (hsep : IsHausdorff (Ideal.span {(p : B)}) B)
  (γ : Fin 2 → CartierModule p X.F) (γ' : Fin 2 → CartierModule p X'.F)
  (hγ : IsUnit (Matrix.of fun i j => tangent (γ i) j).det)
  (hγ' : IsUnit (Matrix.of fun i j => tangent (γ' i) j).det)
  (hT : ∀ (ζ : GaloisField p 2) (f : CartierModule p X.F),
      defect X X' θ (WittVector.teichmuller p ζ) f = 0)

end claim

end main

end B29CMU
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU"

namespace B29R1

open CerednikDrinfeld MvFormalGroup MvFormalGroup.CartierModule

variable {p : ℕ} [Fact p.Prime] {R : Type} [CommRing R] [CharP R p]
  (X : FormalODModule p R)

section Structural

variable (γ : Fin 2 → CartierModule p X.F) (u v : WittVector p R)
  (hPi0 : endAct X.varpiEnd (γ 0) = (WittVector.frobenius u - u) • γ 1 + verschiebungInt (γ 0))
  (hPi1 : endAct X.varpiEnd (γ 1) = (WittVector.frobenius v - v) • γ 0 + verschiebungInt (γ 1))
  (huv : ∀ a b : ℕ, ((⇑(WittVector.frobenius (p := p) (R := R)))^[a] u) * ((⇑(WittVector.frobenius (p := p) (R := R)))^[b] v) = 0)
  (hV : Function.Injective (verschiebungInt (p := p) (Φ := X.F)))

theorem cross11 (huv : ∀ a b : ℕ, ((⇑(WittVector.frobenius (p := p) (R := R)))^[a] u) *
      ((⇑(WittVector.frobenius (p := p) (R := R)))^[b] v) = 0) (a a' b b' : ℕ) :
    (((⇑(WittVector.frobenius (p := p) (R := R)))^[a] u) - ((⇑(WittVector.frobenius (p := p) (R := R)))^[a'] u)) *
      (((⇑(WittVector.frobenius (p := p) (R := R)))^[b] v) - ((⇑(WittVector.frobenius (p := p) (R := R)))^[b'] v)) = 0 := by
  rw [sub_mul, mul_sub, mul_sub, huv, huv, huv, huv]; simp

theorem VF_eq (f : CartierModule p X.F) : verschiebungInt (frobenius f) = (p : WittVector p R) • f := by
  rw [verschiebungInt_apply_eq_verschiebung, verschiebung_frobenius_eq_smul]

theorem pi_pi_eq (f : CartierModule p X.F) : endAct X.varpiEnd (endAct X.varpiEnd f) = verschiebungInt (frobenius f) := by
  rw [FormalODModule.endAct_varpiEnd_endAct_varpiEnd X f, VF_eq, natCast_smul_eq_nsmul']

include hPi0 hPi1 huv hV in

theorem frob_gamma0 :
    frobenius (γ 0) = (WittVector.frobenius (WittVector.frobenius u) - u) • γ 1 + verschiebungInt (γ 0) := by
  apply hV
  have h := pi_pi_eq X (γ 0)
  rw [hPi0, map_add, endAct_smul_witt, hPi1, endAct_verschiebungInt, hPi0, smul_add, ← mul_smul,
    show (WittVector.frobenius u - u) * (WittVector.frobenius v - v) = 0 from by
      simpa using cross11 (p := p) u v huv 1 0 1 0,
    zero_smul, zero_add, smul_verschiebungInt, map_add] at h
  have hs : WittVector.frobenius (WittVector.frobenius u - u) + (WittVector.frobenius u - u) =
      WittVector.frobenius (WittVector.frobenius u) - u := by rw [map_sub]; abel
  rw [← h, ← map_add, ← map_add, ← add_assoc, ← add_smul, hs]

include hPi0 hPi1 huv hV in

theorem frob_gamma1 :
    frobenius (γ 1) = (WittVector.frobenius (WittVector.frobenius v) - v) • γ 0 + verschiebungInt (γ 1) := by
  apply hV
  have h := pi_pi_eq X (γ 1)
  rw [hPi1, map_add, endAct_smul_witt, hPi0, endAct_verschiebungInt, hPi1, smul_add, ← mul_smul,
    show (WittVector.frobenius v - v) * (WittVector.frobenius u - u) = 0 from by
      rw [mul_comm]; simpa using cross11 (p := p) u v huv 1 0 1 0,
    zero_smul, zero_add, smul_verschiebungInt, map_add] at h
  have hs : WittVector.frobenius (WittVector.frobenius v - v) + (WittVector.frobenius v - v) =
      WittVector.frobenius (WittVector.frobenius v) - v := by rw [map_sub]; abel
  rw [← h, ← map_add, ← map_add, ← add_assoc, ← add_smul, hs]

end Structural
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU"

end B29R1
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU"

namespace B29R1asm

open CerednikDrinfeld MvFormalGroup MvFormalGroup.CartierModule

variable {p : ℕ} [Fact p.Prime]

def nodeC (R : Type) [CommRing R] : ℕ → Fin 2 → Fin 2 → R := fun n i k => if n = 1 ∧ k = i then 1 else 0

theorem sum_nodeC {R : Type} [CommRing R] {d : ℕ} {Φ : MvFormalGroup d R} [Φ.IsComm]
    (x : Fin 2 → CartierModule p Φ) (i : Fin 2) (N : ℕ) :
    (∑ m : Fin N, (⇑(verschiebungInt (p := p) (Φ := Φ)))^[(m : ℕ)]
        (∑ k : Fin 2, homothety (nodeC R m i k) (x k))) =
      if 1 < N then verschiebungInt (x i) else 0 := by
  have hterm : ∀ m : Fin N, (⇑(verschiebungInt (p := p) (Φ := Φ)))^[(m : ℕ)]
      (∑ k : Fin 2, homothety (nodeC R m i k) (x k)) = if (m : ℕ) = 1 then verschiebungInt (x i) else 0 := by
    intro m
    by_cases hm : (m : ℕ) = 1
    · rw [if_pos hm, hm, Function.iterate_one]
      congr 1
      rw [Finset.sum_eq_single i]
      · simp [nodeC, homothety_one]
      · intro k _ hk; simp [nodeC, if_neg hk, homothety_zero_left]
      · intro h; exact absurd (Finset.mem_univ i) h
    · rw [if_neg hm]
      have : (∑ k : Fin 2, homothety (nodeC R m i k) (x k)) = 0 := by
        refine Finset.sum_eq_zero fun k _ => ?_
        simp [nodeC, hm, homothety_zero_left]
      rw [this]
      exact Function.iterate_fixed (map_zero _) _
  rw [Finset.sum_congr rfl fun m _ => hterm m]
  split_ifs with hN
  · rw [Finset.sum_eq_single (⟨1, hN⟩ : Fin N)]
    · simp
    · intro m _ hm
      rw [if_neg]
      intro h; exact hm (Fin.ext h)
    · intro h; exact absurd (Finset.mem_univ _) h
  · refine Finset.sum_eq_zero fun m _ => ?_
    rw [if_neg]; intro h; exact hN (h ▸ m.isLt)

theorem expansion_of_frobenius_eq {R : Type} [CommRing R] {d : ℕ} {Φ : MvFormalGroup d R} [Φ.IsComm]
    (x : Fin 2 → CartierModule p Φ) (i : Fin 2) (hx : frobenius (x i) = verschiebungInt (x i)) (N : ℕ) :
    ∃ h : CartierModule p Φ, frobenius (x i) =
      (∑ m : Fin N, (⇑(verschiebungInt (p := p) (Φ := Φ)))^[(m : ℕ)]
        (∑ k : Fin 2, homothety (nodeC R m i k) (x k))) +
      (⇑(verschiebungInt (p := p) (Φ := Φ)))^[N] h := by
  rw [sum_nodeC, hx]
  split_ifs with hN
  · exact ⟨0, by rw [Function.iterate_fixed (map_zero _) N, add_zero]⟩
  · rcases Nat.lt_or_ge N 1 with h0 | h1
    · have : N = 0 := by omega
      subst this
      exact ⟨verschiebungInt (x i), by simp⟩
    · have : N = 1 := by omega
      subst this
      exact ⟨x i, by simp⟩

end B29R1asm
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU"

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal MvFormalGroup MvFormalGroup.CartierModule

open scoped PadicInt Padic

namespace B30R1b

section chart
variable (p : ℕ) [Fact p.Prime] (k : Type) [Field k]

scoped instance isNoetherianRing_edgeRingCharP : IsNoetherianRing (EdgeFamily.edgeRingCharP p k) :=
  IsLocalization.isNoetherianRing (Submonoid.powers (FormalOmega.edgeQuot.discr k (0 : k) p)) _
    (show IsNoetherianRing (MvPolynomial (Fin 2) k ⧸ Ideal.span {FormalOmega.edgeRel k (0 : k)}) from inferInstance)

end chart
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU"

section series
variable {B : Type} [CommRing B]

end series
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU"

section uniq
open B29CMU B29R1 B29R1asm

theorem lawHom_eq_of_apply_basis {p : ℕ} [Fact p.Prime] {R : Type} [CommRing R] [CharP R p] (j : Zp2 p →+* R)
    (Y : FormalODModule p R) {Φ' : MvFormalGroup 2 R} [Φ'.IsComm]
    (δ : Fin 2 → CartierModule p Y.F) (hδ : Y.IsHomogeneousVBasis j δ)
    (hδ0 : endAct Y.varpiEnd (δ 0) = verschiebungInt (δ 0))
    (hδ1 : endAct Y.varpiEnd (δ 1) = verschiebungInt (δ 1))
    (φ ψ : MvFormalGroup.Hom Y.F Φ') (h : ∀ i, CartierModule.map φ (δ i) = CartierModule.map ψ (δ i)) :
    φ = ψ := by
  letI : Algebra (PadicInt p) R := algebraPadicInt j
  have hVY := verschiebungInt_injective_of_algebra_padicInt p Y.F
  have h00 : ∀ a b : ℕ, ((⇑(WittVector.frobenius (p := p) (R := R)))^[a] (0 : WittVector p R)) *
      ((⇑(WittVector.frobenius (p := p) (R := R)))^[b] (0 : WittVector p R)) = 0 := by
    intro a b; rw [Function.iterate_fixed (map_zero _) a, zero_mul]
  have hδ0' : endAct Y.varpiEnd (δ 0) = (WittVector.frobenius (0 : WittVector p R) - 0) • δ 1 + verschiebungInt (δ 0) := by
    rw [map_zero, sub_zero, zero_smul, zero_add]; exact hδ0
  have hδ1' : endAct Y.varpiEnd (δ 1) = (WittVector.frobenius (0 : WittVector p R) - 0) • δ 0 + verschiebungInt (δ 1) := by
    rw [map_zero, sub_zero, zero_smul, zero_add]; exact hδ1
  have hFδ0 : frobenius (δ 0) = verschiebungInt (δ 0) := by
    have := frob_gamma0 Y δ 0 0 hδ0' hδ1' h00 hVY
    rwa [map_zero, map_zero, sub_zero, zero_smul, zero_add] at this
  have hFδ1 : frobenius (δ 1) = verschiebungInt (δ 1) := by
    have := frob_gamma1 Y δ 0 0 hδ0' hδ1' h00 hVY
    rwa [map_zero, map_zero, sub_zero, zero_smul, zero_add] at this
  have hFδ : ∀ i : Fin 2, frobenius (δ i) = verschiebungInt (δ i) := by
    intro i; fin_cases i
    · exact hFδ0
    · exact hFδ1
  set m : Fin 2 → CartierModule p Φ' := fun i => CartierModule.map φ (δ i) with hm
  have hFm : ∀ i : Fin 2, frobenius (m i) = verschiebungInt (m i) := fun i => by
    show frobenius (CartierModule.map φ (δ i)) = verschiebungInt (CartierModule.map φ (δ i))
    rw [← map_frobenius, hFδ, map_verschiebungInt]
  have hF : ∀ (i : Fin 2) (N : ℕ), ∃ h : CartierModule p Y.F, frobenius (δ i) =
      (∑ m' : Fin N, (⇑(verschiebungInt (p := p) (Φ := Y.F)))^[(m' : ℕ)]
        (∑ k : Fin 2, homothety (nodeC R m' i k) (δ k))) +
      (⇑(verschiebungInt (p := p) (Φ := Y.F)))^[N] h := fun i N => expansion_of_frobenius_eq δ i (hFδ i) N
  have hF' : ∀ (i : Fin 2) (N : ℕ), ∃ h : CartierModule p Φ', frobenius (m i) =
      (∑ m' : Fin N, (⇑(verschiebungInt (p := p) (Φ := Φ')))^[(m' : ℕ)]
        (∑ k : Fin 2, homothety (nodeC R m' i k) (m k))) +
      (⇑(verschiebungInt (p := p) (Φ := Φ')))^[N] h := fun i N => expansion_of_frobenius_eq m i (hFm i) N
  have key := (existsUnique_addMonoidHom_apply_eq_of_frobenius_expansion p Y.F Φ' δ hδ.2 m (nodeC R) hF hF').unique
    (y₁ := CartierModule.map φ) (y₂ := CartierModule.map ψ)
    ⟨fun i => rfl, fun f => map_verschiebungInt φ f, fun b f => map_homothety φ b f, fun f => map_frobenius φ f⟩
    ⟨fun i => (h i).symm, fun f => map_verschiebungInt ψ f, fun b f => map_homothety ψ b f, fun f => map_frobenius ψ f⟩
  exact eq_of_forall_map_eq_of_algebra_padicInt p Y.F Φ' φ ψ (fun f => by rw [key])

end uniq
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU"

section compdual
open B29CMU B29R1 B29R1asm

end compdual
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU"

section node
open B29CMU B29R1 B29R1asm

end node
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU"

end B30R1b
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B30R1b"

set_option autoImplicit false

open scoped TensorProduct
open LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega MvFormalGroup MvFormalGroup.CartierModule

open scoped PadicInt Padic

namespace B39GN

open B30R1b B29CMU

variable (p : ℕ) [Fact p.Prime]

theorem isField_quot (k : Type) [Field k] [CharP k p] [PerfectRing k p] :
    IsField (WittVector p k ⧸ pIdeal p (WittVector p k)) := by
  obtain ⟨e⟩ := WittVector.nonempty_ringEquiv_quotient_pIdeal_of_perfectRing p k
  exact MulEquiv.isField (Field.toIsField k) e.symm.toMulEquiv

@[reducible] noncomputable def fieldQuot (k : Type) [Field k] [CharP k p] [PerfectRing k p] :
    Field (WittVector p k ⧸ pIdeal p (WittVector p k)) :=
  (isField_quot p k).toField

scoped instance charP_quot (k : Type) [Field k] [CharP k p] [PerfectRing k p] :
    CharP (WittVector p k ⧸ pIdeal p (WittVector p k)) p := by
  haveI : Nontrivial (WittVector p k ⧸ pIdeal p (WittVector p k)) := (isField_quot p k).nontrivial
  rw [CharP.charP_iff_prime_eq_zero (Fact.out : p.Prime)]
  exact (Ideal.Quotient.eq_zero_iff_mem).mpr (Ideal.subset_span (Set.mem_singleton _))

scoped instance isNoetherianRing_edgeRingCharP (k : Type) [CommRing k] [IsNoetherianRing k] :
    IsNoetherianRing (EdgeFamily.edgeRingCharP p k) :=
  IsLocalization.isNoetherianRing (Submonoid.powers (FormalOmega.edgeQuot.discr k (0 : k) p)) _
    (show IsNoetherianRing (MvPolynomial (Fin 2) k ⧸ Ideal.span {FormalOmega.edgeRel k (0 : k)}) from inferInstance)

section rho1

variable {p}
variable {R : Type} [CommRing R] [CharP R p] {K : Type} [CommRing K] [CharP K p]

omit [CharP R p] [CharP K p] in

theorem baseChangeEq_retract {d : ℕ} {F : MvFormalGroup d K} [F.IsComm]
    (f₀ : R →+* K) (s : K →+* R) (hfs : f₀.comp s = RingHom.id K)
    (h : (F.map s).map f₀ = F) (x : CartierModule p F) :
    baseChangeEq f₀ h (baseChange s x) = x := by
  have h'' : F.map (f₀.comp s) = F := by rw [hfs, MvFormalGroup.map_ringHom_id']
  show baseChangeEq f₀ h (baseChangeEq s rfl x) = x
  rw [baseChangeEq_baseChangeEq s f₀ rfl h h'']
  have key : ∀ (g : K →+* K) (hg : g = RingHom.id K) (h₁ : F.map g = F), baseChangeEq g h₁ x = x := by
    intro g hg h₁; subst hg; exact baseChangeEq_id h₁ x
  exact key _ hfs h''

theorem map_node_eq_act (j : Zp2 p →+* R) (ξ η : R) (hξη : ξ * η = 0)
    (f₀ : R →+* K) (s : K →+* R) (hfs : f₀.comp s = RingHom.id K)
    (hf₀ξ : f₀ ξ = 0) (hf₀η : f₀ η = 0)
    (X : FormalODModule p R) (γ : Fin 2 → CartierModule p X.F) (hγ : X.IsHomogeneousVBasis j γ)
    (ha : X.HasStructureConstants γ (EdgeFamily.edgeConstants p ξ η))
    (ρ₁ : FormalODModule.Hom ((X.map f₀).map s) X)
    (hρ₁0 : CartierModule.map ρ₁.toLawHom (baseChange s (baseChange f₀ (γ 0))) =
      (p : WittVector p R) • γ 0 - verschiebungInt (WittVector.teichmuller p (η ^ p ^ 2) • γ 1))
    (hρ₁1 : CartierModule.map ρ₁.toLawHom (baseChange s (baseChange f₀ (γ 1))) =
      (p : WittVector p R) • γ 1 - verschiebungInt (WittVector.teichmuller p (ξ ^ p ^ 2) • γ 0)) :
    ρ₁.toSeries.map f₀ = (X.map f₀).act (p : Zp2 p) := by
  have hW0 : ∀ (x : R) (n : ℕ), f₀ x = 0 → 0 < n → WittVector.map f₀ (WittVector.teichmuller p (x ^ n)) = 0 := by
    intro x n hx hn
    rw [WittVector.map_teichmuller, map_pow, hx, zero_pow hn.ne', WittVector.teichmuller_zero]
  have hp0 : 0 < p := (Fact.out : p.Prime).pos
  obtain ⟨hγ0, hγ1⟩ :=
    CerednikDrinfeld.FormalODModule.endAct_varpiEnd_eq_teichmuller_sub_smul_add_verschiebungInt_of_hasStructureConstants_edgeConstants
      p j ξ η hξη X γ hγ ha
  have hγb := hγ.map f₀
  have hγb0 : endAct (X.map f₀).varpiEnd (baseChange f₀ (γ 0)) = verschiebungInt (baseChange f₀ (γ 0)) := by
    rw [← FormalODModule.baseChange_endAct_varpiEnd, hγ0, map_add, baseChangeEq_smul_witt, baseChangeEq_verschiebungInt, map_sub,
      hW0 _ _ hf₀η hp0, show WittVector.teichmuller p η = WittVector.teichmuller p (η ^ 1) by rw [pow_one],
      hW0 _ _ hf₀η one_pos, sub_self, zero_smul, zero_add]
  have hγb1 : endAct (X.map f₀).varpiEnd (baseChange f₀ (γ 1)) = verschiebungInt (baseChange f₀ (γ 1)) := by
    rw [← FormalODModule.baseChange_endAct_varpiEnd, hγ1, map_add, baseChangeEq_smul_witt, baseChangeEq_verschiebungInt, map_sub,
      hW0 _ _ hf₀ξ hp0, show WittVector.teichmuller p ξ = WittVector.teichmuller p (ξ ^ 1) by rw [pow_one],
      hW0 _ _ hf₀ξ one_pos, sub_self, zero_smul, zero_add]

  have hYF : (((X.map f₀).map s).map f₀).F = (X.map f₀).F := by
    show ((X.F.map f₀).map s).map f₀ = X.F.map f₀
    rw [MvFormalGroup.map_map_ringHom, hfs, MvFormalGroup.map_ringHom_id']
  have hlaw : IsLawHom (X.map f₀).F (X.map f₀).F (ρ₁.toSeries.map f₀) := by
    have h := (ρ₁.isODHom.map f₀).1
    rw [hYF] at h
    exact h
  have hts : ∀ i, hlaw.toHom.toPowerSeries i = MvPowerSeries.map f₀ (ρ₁.toLawHom.toPowerSeries i) := by
    intro i
    simp only [FormalODModule.Hom.toLawHom, IsLawHom.toHom_toPowerSeries]
    rfl
  have hnat : ∀ x : CartierModule p ((X.map f₀).map s).F,
      baseChange f₀ (CartierModule.map ρ₁.toLawHom x) = CartierModule.map hlaw.toHom (baseChangeEq f₀ hYF x) :=
    fun x => baseChangeEq_map f₀ hYF rfl (φ := ρ₁.toLawHom) (ψ := hlaw.toHom) hts x
  have hψ : ∀ i, CartierModule.map hlaw.toHom (baseChange f₀ (γ i)) = (p : WittVector p K) • baseChange f₀ (γ i) := by
    intro i
    have r : baseChangeEq f₀ hYF (baseChange s (baseChange f₀ (γ i))) = baseChange f₀ (γ i) :=
      baseChangeEq_retract f₀ s hfs hYF _
    have e : CartierModule.map hlaw.toHom (baseChange f₀ (γ i)) =
        baseChange f₀ (CartierModule.map ρ₁.toLawHom (baseChange s (baseChange f₀ (γ i)))) := by
      rw [hnat, r]
    rw [e]
    fin_cases i
    · show baseChange f₀ (CartierModule.map ρ₁.toLawHom (baseChange s (baseChange f₀ (γ 0)))) =
        (p : WittVector p K) • baseChange f₀ (γ 0)
      rw [hρ₁0, map_sub, baseChangeEq_smul_witt, map_natCast, baseChangeEq_verschiebungInt, baseChangeEq_smul_witt,
        hW0 _ _ hf₀η (pow_pos hp0 2), zero_smul, map_zero, sub_zero]
    · show baseChange f₀ (CartierModule.map ρ₁.toLawHom (baseChange s (baseChange f₀ (γ 1)))) =
        (p : WittVector p K) • baseChange f₀ (γ 1)
      rw [hρ₁1, map_sub, baseChangeEq_smul_witt, map_natCast, baseChangeEq_verschiebungInt, baseChangeEq_smul_witt,
        hW0 _ _ hf₀ξ (pow_pos hp0 2), zero_smul, map_zero, sub_zero]
  have hfac : hlaw.toHom = (X.map f₀).actEnd (p : Zp2 p) := by
    refine lawHom_eq_of_apply_basis (f₀.comp j) (X.map f₀) (fun i => baseChange f₀ (γ i)) hγb hγb0 hγb1 _ _ (fun i => ?_)
    show CartierModule.map hlaw.toHom (baseChange f₀ (γ i)) =
      CartierModule.map ((X.map f₀).actEnd (p : Zp2 p)) (baseChange f₀ (γ i))
    rw [hψ, ← CartierModule.endAct_apply ((X.map f₀).actEnd _), endAct_actEnd_natCast, natCast_smul_eq_nsmul']
    rfl
  have := congrArg MvFormalGroup.Hom.toPowerSeries hfac
  rw [FormalODModule.actEnd_toPowerSeries] at this
  rw [← this]
  exact (IsLawHom.toHom_toPowerSeries hlaw).symm

end rho1
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B30R1b"

section assemble

variable {p}
variable {O : Type} [CommRing O] {Φ : FormalODModule p (O ⧸ pIdeal p O)}
variable {R : Type} [CommRing R]

theorem map_node_eq (f₀ : R →+* O ⧸ pIdeal p O) (s : O ⧸ pIdeal p O →+* R) (hfs : f₀.comp s = RingHom.id _)
    (X : FormalODModule p R) (n : ℕ) (σ : Series R) (ρ₀ : Series (O ⧸ pIdeal p O))
    (h0 : ∀ i, MvPowerSeries.constantCoeff (ρ₀ i) = 0)
    (hσ : σ.map f₀ = (X.map f₀).act (p : Zp2 p)) :
    (Rigidified.mk (Φ := Φ) X n ((σ.map (Ideal.Quotient.mk (pIdeal p R))).comp
        (ρ₀.map ((Ideal.Quotient.mk (pIdeal p R)).comp s)))).map f₀ =
      Rigidified.mk (Φ := Φ) (X.map f₀) n
        ((((X.map f₀).map (Ideal.Quotient.mk (pIdeal p (O ⧸ pIdeal p O)))).act (p : Zp2 p)).comp
          (ρ₀.map (Ideal.Quotient.mk (pIdeal p (O ⧸ pIdeal p O))))) := by
  refine Rigidified.ext' rfl rfl ?_
  show ((σ.map (Ideal.Quotient.mk (pIdeal p R))).comp (ρ₀.map ((Ideal.Quotient.mk (pIdeal p R)).comp s))).map (reduceMap f₀) = _
  have h0' : ∀ i, MvPowerSeries.constantCoeff ((ρ₀.map ((Ideal.Quotient.mk (pIdeal p R)).comp s)) i) = 0 := by
    intro i
    show MvPowerSeries.constantCoeff (MvPowerSeries.map _ (ρ₀ i)) = 0
    rw [MvPowerSeries.constantCoeff_map, h0 i, map_zero]
  have hred1 : (reduceMap (p := p) f₀).comp (Ideal.Quotient.mk (pIdeal p R)) =
      (Ideal.Quotient.mk (pIdeal p (O ⧸ pIdeal p O))).comp f₀ := RingHom.ext fun _ => rfl
  have hred2 : (reduceMap (p := p) f₀).comp ((Ideal.Quotient.mk (pIdeal p R)).comp s) =
      Ideal.Quotient.mk (pIdeal p (O ⧸ pIdeal p O)) := by
    refine RingHom.ext fun x => ?_
    show Ideal.Quotient.mk (pIdeal p (O ⧸ pIdeal p O)) (f₀ (s x)) = Ideal.Quotient.mk (pIdeal p (O ⧸ pIdeal p O)) x
    rw [← RingHom.comp_apply f₀ s, hfs, RingHom.id_apply]
  rw [Series.map_comp _ _ _ h0', Series.map_map, Series.map_map, hred1, hred2, ← Series.map_map f₀, hσ]
  rfl

theorem isIsomorphic_shift {B : Type} [CommRing B] (X : FormalODModule p B) (n : ℕ) (ρ : Series (B ⧸ pIdeal p B))
    (h0 : ∀ i, MvPowerSeries.constantCoeff (ρ i) = 0) :
    (Rigidified.mk (Φ := Φ) X n ρ).IsIsomorphic
      (Rigidified.mk (Φ := Φ) X (n + 1) ((((X.map (Ideal.Quotient.mk (pIdeal p B)))).act (p : Zp2 p)).comp ρ)) := by
  refine ⟨Series.id B, Series.id B, 0, FormalODModule.IsODHom.id X, FormalODModule.IsODHom.id X,
    Series.comp_id _, Series.comp_id _, ?_⟩
  have hc : ∀ i, MvPowerSeries.constantCoeff (((X.map (Ideal.Quotient.mk (pIdeal p B))).act (p : Zp2 p)) i) = 0 :=
    ((X.map (Ideal.Quotient.mk (pIdeal p B))).isLawHom_act _).1
  show ((X.map (Ideal.Quotient.mk (pIdeal p B))).act ((p : Zp2 p) ^ (0 + (n + 1)))).comp
      (((Series.id B).map (Ideal.Quotient.mk (pIdeal p B))).comp ρ) =
    ((X.map (Ideal.Quotient.mk (pIdeal p B))).act ((p : Zp2 p) ^ (0 + n))).comp
      ((((X.map (Ideal.Quotient.mk (pIdeal p B)))).act (p : Zp2 p)).comp ρ)
  rw [Series.map_id, Series.id_comp _ h0, zero_add, zero_add, pow_succ, (X.map (Ideal.Quotient.mk (pIdeal p B))).act_mul,
    Series.comp_assoc _ _ _ hc h0]

theorem isAdmissible_node [IsNoetherianRing (O ⧸ pIdeal p O)] (ι : Zp2 p →+* O)
    (X0 : FormalODModule p (O ⧸ pIdeal p O))
    (hs : X0.IsSpecial (structureMap ι (Ideal.Quotient.mk (pIdeal p O)))) (h4 : X0.HasHeight 4)
    (m : ℕ) (ρ₀ : Series (O ⧸ pIdeal p O)) (hρ₀ : FormalODModule.IsIsogenyOfHeight Φ X0 ρ₀ (4 * m)) :
    (Rigidified.mk (Φ := Φ) X0 m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (O ⧸ pIdeal p O))))).IsAdmissible ι
      (Ideal.Quotient.mk (pIdeal p O)) := by
  refine ⟨hs, h4, ?_⟩
  show FormalODModule.IsIsogenyOfHeight (Φ.map (residueMap (Ideal.Quotient.mk (pIdeal p O))))
    (X0.map (Ideal.Quotient.mk (pIdeal p (O ⧸ pIdeal p O)))) (ρ₀.map (Ideal.Quotient.mk (pIdeal p (O ⧸ pIdeal p O)))) (4 * m)
  have hres : residueMap (p := p) (Ideal.Quotient.mk (pIdeal p O)) = Ideal.Quotient.mk (pIdeal p (O ⧸ pIdeal p O)) := by
    apply Ideal.Quotient.ringHom_ext; ext x; rfl
  rw [hres]
  exact ⟨hρ₀.1.map _, CerednikDrinfeld.FormalODModule.hasKernelOfDegree_map _ ρ₀ hρ₀.1.1.1 hρ₀.2⟩

theorem isAdmissible_edge [IsNoetherianRing (O ⧸ pIdeal p O)] [IsNoetherianRing R] (ι : Zp2 p →+* O)
    (f₀ : R →+* O ⧸ pIdeal p O) (s : O ⧸ pIdeal p O →+* R)
    (X : FormalODModule p R) (hXs : X.IsSpecial (structureMap ι (s.comp (Ideal.Quotient.mk (pIdeal p O)))))
    (hX4 : X.HasHeight 4) (m : ℕ) (ρ₀ : Series (O ⧸ pIdeal p O))
    (hρ₀ : FormalODModule.IsIsogenyOfHeight Φ (X.map f₀) ρ₀ (4 * m))
    (ρ₁ : FormalODModule.Hom ((X.map f₀).map s) X)
    (hρ₁h : FormalODModule.IsIsogenyOfHeight ((X.map f₀).map s) X ρ₁.toSeries 4) :
    (Rigidified.mk (Φ := Φ) X (m + 1) ((ρ₁.toSeries.map (Ideal.Quotient.mk (pIdeal p R))).comp
        (ρ₀.map ((Ideal.Quotient.mk (pIdeal p R)).comp s)))).IsAdmissible ι (s.comp (Ideal.Quotient.mk (pIdeal p O))) := by
  refine ⟨hXs, hX4, ?_⟩
  show FormalODModule.IsIsogenyOfHeight (Φ.map (residueMap (s.comp (Ideal.Quotient.mk (pIdeal p O)))))
    (X.map (Ideal.Quotient.mk (pIdeal p R)))
    ((ρ₁.toSeries.map (Ideal.Quotient.mk (pIdeal p R))).comp (ρ₀.map ((Ideal.Quotient.mk (pIdeal p R)).comp s))) (4 * (m + 1))
  have hres : residueMap (p := p) (s.comp (Ideal.Quotient.mk (pIdeal p O))) = (Ideal.Quotient.mk (pIdeal p R)).comp s := by
    apply Ideal.Quotient.ringHom_ext; ext x; rfl
  rw [hres]
  have h1 : FormalODModule.IsODHom ((X.map f₀).map ((Ideal.Quotient.mk (pIdeal p R)).comp s)) (X.map (Ideal.Quotient.mk (pIdeal p R)))
      (ρ₁.toSeries.map (Ideal.Quotient.mk (pIdeal p R))) := by
    have h := ρ₁.isODHom.map (Ideal.Quotient.mk (pIdeal p R))
    rw [FormalODModule.map_map s (Ideal.Quotient.mk (pIdeal p R)) (X.map f₀)] at h
    exact h
  refine ⟨h1.comp (hρ₀.1.map _), ?_⟩
  have d0 : FormalODModule.HasKernelOfDegree (ρ₀.map ((Ideal.Quotient.mk (pIdeal p R)).comp s)) (p ^ (4 * m)) :=
    CerednikDrinfeld.FormalODModule.hasKernelOfDegree_map _ ρ₀ hρ₀.1.1.1 hρ₀.2
  have d1 : FormalODModule.HasKernelOfDegree (ρ₁.toSeries.map (Ideal.Quotient.mk (pIdeal p R))) (p ^ 4) :=
    CerednikDrinfeld.FormalODModule.hasKernelOfDegree_map _ ρ₁.toSeries ρ₁.isODHom.1.1 hρ₁h.2
  rw [show p ^ (4 * (m + 1)) = p ^ (4 * m) * p ^ 4 by ring]
  exact CerednikDrinfeld.FormalODModule.HasKernelOfDegree.comp (hρ₀.1.map _).1.1 h1.1.1 d0 d1

end assemble
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B30R1b"

end B39GN
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B29CMU P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B30R1b P2MW.S_CerednikDrinfeld_FormalODModule_exists_isCartierQuadruple_map_line_eq_of_edge_isogeny_of_apply_xi_eq_zero_of_apply_eta_eq_zero.B39GN"

theorem solution
(p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p] [IsAlgClosed k]
(ι : Zp2 p →+* WittVector p k)
(Φ : FormalODModule p (WittVector p k ⧸ pIdeal p (WittVector p k)))
(hΦ : Φ.IsSpecial ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι))
(hΦ4 : Φ.HasHeight 4)
(h0Φ : Φ.lieZero ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) ≤ LinearMap.ker Φ.lieVarpi)
(hcΦ : IsCompl (Φ.gradedPiece ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) 0) (Φ.gradedPiece ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) 1))
(rΦ : (Fin 2 → ℤ_[p]) →+ (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).NMod)
(hrΦ : ∀ (L : (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).M →+ (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).NMod)
  (hL : (Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).IsCanonicalLMap L),
  Set.BijOn rΦ Set.univ ((Φ.toGradedCartierModuleData ((Ideal.Quotient.mk (pIdeal p (WittVector p k))).comp ι) hcΦ).etaPiece L hL.isCartierLMap.map_verschiebung 0 : Set _))
(g : Matrix.GeneralLinearGroup (Fin 2) ℚ_[p])
(hg : (g : Matrix (Fin 2) (Fin 2) ℚ_[p]) = Matrix.diagonal ![algebraMap ℤ_[p] ℚ_[p] (p : ℤ_[p]), 1])
(X : FormalODModule p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (γ : Fin 2 → CartierModule p X.F)
(hγ : X.IsHomogeneousVBasis (structureMap ι ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) γ)
(hγa : X.HasStructureConstants γ (EdgeFamily.edgeRingConstants p (WittVector p k ⧸ pIdeal p (WittVector p k))))
(hXs : X.IsSpecial (structureMap ι ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))))) (hX4 : X.HasHeight 4)

(f₀ : (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))) →+* (WittVector p k ⧸ pIdeal p (WittVector p k)))
(hf₀ : f₀.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) = RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))
(hf₀ξ : f₀ (EdgeFamily.edgeRingCharP.ξ p (WittVector p k ⧸ pIdeal p (WittVector p k))) = 0) (hf₀η : f₀ (EdgeFamily.edgeRingCharP.η p (WittVector p k ⧸ pIdeal p (WittVector p k))) = 0)
(m : ℕ) (ρ₀ : Series (WittVector p k ⧸ pIdeal p (WittVector p k)))
(hρ₀ : FormalODModule.IsIsogenyOfHeight Φ (X.map f₀) ρ₀ (4 * m))
(hOD₀ : FormalODModule.IsODHom (Rigidified.Φbar (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))) (Rigidified.Xbar (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))) (Rigidified.ρ (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))))
(hcb : Rigidified.IsGradedSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))
(hcΦg : Rigidified.IsGradedPhiS (Φ := Φ) ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))))
(a : ℕ)
(hN : ∀ i : Fin 2,
    p ^ a • (Rigidified.rigidNum ι hcΦ rΦ (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hOD₀ (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k))) hcb hcΦg) (Pi.single i 1) =
      p ^ (a + m) • (![((Rigidified.XbarS (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMk ((baseChange (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange f₀ (γ 0)))), 0),
          ((Rigidified.XbarS (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nVarpi (((Rigidified.XbarS (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))).toGradedCartierModuleData (Rigidified.jSbar ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) hcb).nMk ((baseChange (reduceMap (RingHom.id (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange f₀ (γ 1)))), 0))] i))
(ρ₁ : FormalODModule.Hom ((X.map f₀).map (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))) X)
(hρ₁0 : CartierModule.map ρ₁.toLawHom (baseChange (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange f₀ (γ 0))) =
    (p : WittVector p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) • γ 0 -
      verschiebungInt (WittVector.teichmuller p ((EdgeFamily.edgeRingCharP.η p (WittVector p k ⧸ pIdeal p (WittVector p k))) ^ p ^ 2) • γ 1))
(hρ₁1 : CartierModule.map ρ₁.toLawHom (baseChange (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) (baseChange f₀ (γ 1))) =
    (p : WittVector p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) • γ 1 -
      verschiebungInt (WittVector.teichmuller p ((EdgeFamily.edgeRingCharP.ξ p (WittVector p k ⧸ pIdeal p (WittVector p k))) ^ p ^ 2) • γ 0))
(hρ₁h : FormalODModule.IsIsogenyOfHeight ((X.map f₀).map (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))) X ρ₁.toSeries 4)
    (Ω : Type) [Field Ω] [IsAlgClosed Ω] [Algebra ℤ_[p] Ω] (y : (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))) →+* Ω)
    (hyξ : y (EdgeFamily.edgeRingCharP.ξ p (WittVector p k ⧸ pIdeal p (WittVector p k))) = 0) (hyη : y (EdgeFamily.edgeRingCharP.η p (WittVector p k ⧸ pIdeal p (WittVector p k))) = 0)
    :
      ∃ (Q : DrinfeldDatum (K := ℚ_[p]) (p : ℤ_[p]) Ω) (d : DeligneDatum (K := ℚ_[p]) (p : ℤ_[p]) Ω),
        ((Rigidified.mk (Φ := Φ) X (m + 1) ((ρ₁.toSeries.map (Ideal.Quotient.mk (pIdeal p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).comp (ρ₀.map ((Ideal.Quotient.mk (pIdeal p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))))).map y).IsCartierQuadruple ι hcΦ rΦ (y.comp ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) Q ∧
        Q.IsQuadrupleOf d ∧
        d.line (stdFullLattice ℚ_[p]) =
            Submodule.span Ω {(y (EdgeFamily.edgeRingCharP.ξ p (WittVector p k ⧸ pIdeal p (WittVector p k)))) ⊗ₜ[ℤ_[p]] stdBasisVec ℚ_[p] 0 + (1 : Ω) ⊗ₜ[ℤ_[p]] stdBasisVec ℚ_[p] 1} ∧
          d.line (FullLattice.act g (stdFullLattice ℚ_[p])) =
            (Submodule.span Ω {(1 : Ω) ⊗ₜ[ℤ_[p]] stdBasisVec ℚ_[p] 0 + (y (EdgeFamily.edgeRingCharP.η p (WittVector p k ⧸ pIdeal p (WittVector p k)))) ⊗ₜ[ℤ_[p]] stdBasisVec ℚ_[p] 1}).map
              (actBaseChange Ω g (stdFullLattice ℚ_[p])).toLinearMap := by
  letI _instF : Field (WittVector p k ⧸ pIdeal p (WittVector p k)) := B39GN.fieldQuot p k
  haveI _instN : Nontrivial (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))) := f₀.domain_nontrivial
  haveI _instC : CharP (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))) p := by
    rw [CharP.charP_iff_prime_eq_zero (Fact.out : p.Prime), ← map_natCast (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))), CharP.cast_eq_zero, map_zero]
  have hρ₀c : ∀ i, MvPowerSeries.constantCoeff (ρ₀ i) = 0 := hρ₀.1.1.1
  have hρb0c : ∀ i, MvPowerSeries.constantCoeff ((ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))) i) = 0 := fun i => by
    show MvPowerSeries.constantCoeff (MvPowerSeries.map _ (ρ₀ i)) = 0
    rw [MvPowerSeries.constantCoeff_map, hρ₀c i, map_zero]

  have hσ : ρ₁.toSeries.map f₀ = (X.map f₀).act (p : Zp2 p) :=
    B39GN.map_node_eq_act (structureMap ι ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))))
      (EdgeFamily.edgeRingCharP.ξ p (WittVector p k ⧸ pIdeal p (WittVector p k))) (EdgeFamily.edgeRingCharP.η p (WittVector p k ⧸ pIdeal p (WittVector p k))) (EdgeFamily.edgeRingCharP.ξ_mul_η p (WittVector p k ⧸ pIdeal p (WittVector p k)))
      f₀ (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) hf₀ hf₀ξ hf₀η X γ hγ hγa ρ₁ hρ₁0 hρ₁1

  have ht0 : (Rigidified.mk (Φ := Φ) X (m + 1) ((ρ₁.toSeries.map (Ideal.Quotient.mk (pIdeal p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).comp (ρ₀.map ((Ideal.Quotient.mk (pIdeal p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))))).map f₀ = (Rigidified.mk (Φ := Φ) (X.map f₀) (m + 1) ((((X.map f₀).map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))).act (p : Zp2 p)).comp (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))) :=
    B39GN.map_node_eq f₀ (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) hf₀ X (m + 1) ρ₁.toSeries ρ₀ hρ₀c hσ

  have hy : y = (y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp f₀ :=
    CerednikDrinfeld.EdgeFamily.edgeRingCharP.eq_comp_of_apply_xi_eq_zero_of_apply_eta_eq_zero p (WittVector p k ⧸ pIdeal p (WittVector p k)) f₀ hf₀ hf₀ξ hf₀η y hyξ hyη
  have ht : (Rigidified.mk (Φ := Φ) X (m + 1) ((ρ₁.toSeries.map (Ideal.Quotient.mk (pIdeal p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).comp (ρ₀.map ((Ideal.Quotient.mk (pIdeal p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))))).map y = (Rigidified.mk (Φ := Φ) (X.map f₀) (m + 1) ((((X.map f₀).map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))).act (p : Zp2 p)).comp (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))).map (y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))) := by
    have e : (Rigidified.mk (Φ := Φ) X (m + 1) ((ρ₁.toSeries.map (Ideal.Quotient.mk (pIdeal p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).comp (ρ₀.map ((Ideal.Quotient.mk (pIdeal p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))))).map ((y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp f₀) = (Rigidified.mk (Φ := Φ) (X.map f₀) (m + 1) ((((X.map f₀).map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))).act (p : Zp2 p)).comp (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))).map (y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))) := by
      rw [Rigidified.map_comp, ht0]
    rw [← hy] at e
    exact e

  obtain ⟨Q, d, hQ, hd, hl0, hl1⟩ :=
    CerednikDrinfeld.FormalODModule.forall_isCartierQuadruple_map_node_line_eq_of_rigidNum_single_eq p k ι Φ hΦ hΦ4 h0Φ hcΦ rΦ hrΦ
      g hg X γ hγ hγa hXs hX4 f₀ hf₀ hf₀ξ hf₀η m ρ₀ hρ₀ hOD₀ hcb hcΦg a hN Ω (y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))
  refine ⟨Q, d, ?_, hd, ?_, ?_⟩
  · rw [ht]
    have hstr : f₀.comp (structureMap ι ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k))))) = structureMap ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) :=
      RingHom.ext fun x => by
        show f₀ ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) ((Ideal.Quotient.mk (pIdeal p (WittVector p k))) (ι x))) = (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (ι x)
        rw [← RingHom.comp_apply f₀ (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))), hf₀, RingHom.id_apply]
    have hXs0 : (X.map f₀).IsSpecial (structureMap ι (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) := by
      have h := CerednikDrinfeld.FormalODModule.IsSpecial.map _ f₀ X hXs
      rw [hstr] at h
      exact h
    have hX40 : (X.map f₀).HasHeight 4 :=
      CerednikDrinfeld.FormalODModule.hasKernelOfDegree_map f₀ (X.act (p : Zp2 p)) (X.isLawHom_act _).1 hX4
    have hadm0K : (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).IsAdmissible ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) :=
      B39GN.isAdmissible_node ι (X.map f₀) hXs0 hX40 m ρ₀ hρ₀
    have hadm1K : (Rigidified.mk (Φ := Φ) (X.map f₀) (m + 1) ((((X.map f₀).map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))).act (p : Zp2 p)).comp (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))).IsAdmissible ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) := by
      have h := Rigidified.IsAdmissible.map_ringHom ι ((algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) f₀ (Rigidified.mk (Φ := Φ) X (m + 1) ((ρ₁.toSeries.map (Ideal.Quotient.mk (pIdeal p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).comp (ρ₀.map ((Ideal.Quotient.mk (pIdeal p (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))))))
        (B39GN.isAdmissible_edge ι f₀ (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))) X hXs hX4 m ρ₀ hρ₀ ρ₁ hρ₁h)
      rw [ht0, ← RingHom.comp_assoc, hf₀, RingHom.id_comp] at h
      exact h
    have hadm0 := Rigidified.IsAdmissible.map_ringHom ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) hadm0K
    have hadm1 := Rigidified.IsAdmissible.map_ringHom ι (Ideal.Quotient.mk (pIdeal p (WittVector p k))) (y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))) (Rigidified.mk (Φ := Φ) (X.map f₀) (m + 1) ((((X.map f₀).map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))).act (p : Zp2 p)).comp (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))) hadm1K
    have hiso : ((Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).map (y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))).IsIsomorphic ((Rigidified.mk (Φ := Φ) (X.map f₀) (m + 1) ((((X.map f₀).map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))).act (p : Zp2 p)).comp (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))).map (y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) :=
      Rigidified.IsIsomorphic.map_ringHom (y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))) (Rigidified.mk (Φ := Φ) (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k)))))) (Rigidified.mk (Φ := Φ) (X.map f₀) (m + 1) ((((X.map f₀).map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))).act (p : Zp2 p)).comp (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))))) hρb0c
        (Series.constantCoeff_comp (((X.map f₀).map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))).isLawHom_act _).1 hρb0c)
        (B39GN.isIsomorphic_shift (X.map f₀) m (ρ₀.map (Ideal.Quotient.mk (pIdeal p (WittVector p k ⧸ pIdeal p (WittVector p k))))) hρb0c)
    have hpΩ : IsNilpotent (p : Ω) :=
      ⟨1, by rw [pow_one, ← map_natCast (y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))) p, CharP.cast_eq_zero, map_zero]⟩
    exact Rigidified.IsCartierQuadruple.of_isIsomorphic p ι Φ hΦ hΦ4 hcΦ rΦ hrΦ ((y.comp (algebraMap (WittVector p k ⧸ pIdeal p (WittVector p k)) (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))))).comp (Ideal.Quotient.mk (pIdeal p (WittVector p k)))) hpΩ _ _
      hadm0 hadm1 hiso Q hQ
  · rw [hyξ]; exact hl0
  · rw [hyη]; exact hl1
