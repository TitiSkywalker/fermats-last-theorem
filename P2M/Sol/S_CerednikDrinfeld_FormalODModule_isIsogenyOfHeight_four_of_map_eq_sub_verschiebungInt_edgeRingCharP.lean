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
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP
attribute [-instance] instTopologicallyFGOfFiniteType MvFormalGroup.SeriesPoint.instAddCommGroup MvFormalGroup.SeriesPoint.instNeg MvFormalGroup.SeriesPoint.instAdd MvFormalGroup.SeriesPoint.instZero MvFormalGroup.WittLaw.charP_mvPowerSeries MvFormalGroup.SeriesPoint.instAddGroup
attribute [-simp] MvFormalGroup.WittLaw.pairSeries_one MvFormalGroup.SeriesPoint.val_neg MvFormalGroup.WittLaw.coe_verPt MvFormalGroup.WittLaw.coeff_curveTautPt MvFormalGroup.WittLaw.coe_wittSMulPt MvFormalGroup.WittLaw.coe_frobPt MvFormalGroup.WittLaw.coeff_tautPt MvFormalGroup.WittLaw.coe_add_coeff MvFormalGroup.SeriesPoint.val_substPt MvFormalGroup.WittLaw.coeff_frobPt MvFormalGroup.WittLaw.pairSeries_zero MvFormalGroup.WittLaw.coeff_teichPt MvFormalGroup.SeriesPoint.val_mapPt MvFormalGroup.CartierModule.val_evalPtFun MvFormalGroup.CartierModule.presPiHom_apply MvFormalGroup.SeriesPoint.val_zero MvFormalGroup.SeriesPoint.val_add MvFormalGroup.CartierModule.val_evalPt MvFormalGroup.WittLaw.coeff_substPt MvFormalGroup.SeriesPoint.mk.injEq MvFormalGroup.SeriesPoint.mk.sizeOf_spec MvFormalGroup.WittLaw.coe_frobIntPt MvFormalGroup.BigWittLaw.projPoly_zero MvFormalGroup.BigWittLaw.constantCoeff_frobFactor MvFormalGroup.BigWittLaw.constantCoeff_geomSeries MvFormalGroup.BigWittLaw.wittCoordFam_apply MvFormalGroup.BigWittLaw.wittCoord_zero MvFormalGroup.BigWittLaw.constantCoeff_killProd MvFormalGroup.BigWittLaw.constantCoeff_genSeries MvFormalGroup.BigWittLaw.coeff_genSeries_zero MvFormalGroup.BigWittLaw.frobFam_apply MvFormalGroup.BigWittLaw.coeff_genSeries_succ MvFormalGroup.BigWittLaw.projFam_apply MvPowerSeries.blockPermEmbed_apply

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B29CMU"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B29CMU"

end B29R1
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B29CMU"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B29CMU"

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal MvFormalGroup MvFormalGroup.CartierModule

open scoped PadicInt Padic

namespace B30R1b

section chart
variable (p : ℕ) [Fact p.Prime] (k : Type) [Field k]

scoped instance isNoetherianRing_edgeRingCharP : IsNoetherianRing (EdgeFamily.edgeRingCharP p k) :=
  IsLocalization.isNoetherianRing (Submonoid.powers (FormalOmega.edgeQuot.discr k (0 : k) p)) _
    (show IsNoetherianRing (MvPolynomial (Fin 2) k ⧸ Ideal.span {FormalOmega.edgeRel k (0 : k)}) from inferInstance)

theorem exists_nodePoint :
    ∃ f₀ : EdgeFamily.edgeRingCharP p k →+* k,
      f₀ (EdgeFamily.edgeRingCharP.ξ p k) = 0 ∧ f₀ (EdgeFamily.edgeRingCharP.η p k) = 0 := by
  have h1 : IsUnit ((0 : k) ^ (p - 1) - 1) := by
    rw [zero_pow (Nat.sub_ne_zero_of_lt (Fact.out : p.Prime).one_lt), zero_sub]; exact isUnit_one.neg
  let pt : (FormalOmega.chartE k (0 : k) p).obj k := ⟨((0 : k), (0 : k)), by simp, h1, h1⟩
  refine ⟨(FormalOmega.chartERing.lift pt).toRingHom, ?_, ?_⟩
  · exact FormalOmega.chartERing.lift_ξ pt
  · exact FormalOmega.chartERing.lift_η pt

end chart
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B29CMU"

section series
variable {B : Type} [CommRing B]

theorem comp_mem_span (ψ φ : Series B) (hψ0 : ∀ i, MvPowerSeries.constantCoeff (ψ i) = 0)
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) (i : Fin 2) :
    (ψ.comp φ) i ∈ Ideal.span (Set.range φ) := by
  have hsub := MvPowerSeries.hasSubst_of_constantCoeff_zero hφ0
  let F : MvPowerSeries (Fin 2) B →+* MvPowerSeries (Fin 2) B :=
    (MvPowerSeries.substAlgHom hsub : MvPowerSeries (Fin 2) B →ₐ[B] _).toRingHom
  have hF : ∀ g, F g = MvPowerSeries.subst φ g := fun g => by
    show (MvPowerSeries.substAlgHom hsub) g = _; rw [← MvPowerSeries.coe_substAlgHom hsub]
  have hc : ψ i ∈ Ideal.span (Set.range (MvPowerSeries.X : Fin 2 → MvPowerSeries (Fin 2) B)) := by
    rw [MvPowerSeries.span_range_X_eq_ker_constantCoeff, RingHom.mem_ker]; exact hψ0 i
  have h1 : (Ideal.span (Set.range (MvPowerSeries.X : Fin 2 → MvPowerSeries (Fin 2) B))).map F ≤ Ideal.span (Set.range φ) := by
    rw [Ideal.map_span, Ideal.span_le]
    rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
    rw [hF, MvPowerSeries.subst_X hsub]
    exact Ideal.subset_span ⟨j, rfl⟩
  have h2 := h1 (Ideal.mem_map_of_mem F hc)
  rw [hF] at h2
  exact h2

theorem X_pow_mem_of_comp (ψ φ : Series B) (hψ0 : ∀ i, MvPowerSeries.constantCoeff (ψ i) = 0)
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0)
    (hN : ∃ N : ℕ, ∀ i : Fin 2, (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ N ∈ Ideal.span (Set.range (ψ.comp φ))) :
    ∃ N : ℕ, ∀ i : Fin 2, (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ N ∈ Ideal.span (Set.range φ) := by
  obtain ⟨N, hN⟩ := hN
  refine ⟨N, fun i => ?_⟩
  have hle : Ideal.span (Set.range (ψ.comp φ)) ≤ Ideal.span (Set.range φ) :=
    Ideal.span_le.mpr (by rintro _ ⟨j, rfl⟩; exact comp_mem_span ψ φ hψ0 hφ0 j)
  exact hle (hN i)

theorem span_range_eq_span_X_of_comp_eq_id (ψ φ : Series B) (hψ0 : ∀ i, MvPowerSeries.constantCoeff (ψ i) = 0)
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) (h : ψ.comp φ = Series.id B) :
    Ideal.span (Set.range φ) =
      Ideal.span (Set.range fun i : Fin 2 => (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ 1) := by
  have hX : (Set.range fun i : Fin 2 => (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ 1) =
      Set.range (MvPowerSeries.X : Fin 2 → MvPowerSeries (Fin 2) B) := by
    simp only [pow_one]
  rw [hX]
  apply le_antisymm
  · rw [Ideal.span_le]
    rintro _ ⟨i, rfl⟩
    rw [MvPowerSeries.span_range_X_eq_ker_constantCoeff, SetLike.mem_coe, RingHom.mem_ker]
    exact hφ0 i
  · rw [Ideal.span_le]
    rintro _ ⟨i, rfl⟩
    have := comp_mem_span ψ φ hψ0 hφ0 i
    rwa [h] at this

theorem hasKernelOfDegree_one_of_comp_eq_id (p : ℕ) [Fact p.Prime] [Nontrivial B] (ψ φ : Series B)
    (hψ0 : ∀ i, MvPowerSeries.constantCoeff (ψ i) = 0)
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) (h : ψ.comp φ = Series.id B) :
    FormalODModule.HasKernelOfDegree φ (p ^ 0) := by
  have hI := span_range_eq_span_X_of_comp_eq_id ψ φ hψ0 hφ0 h
  obtain ⟨hfree, hfin, hrank⟩ := MvPowerSeries.free_and_finite_and_finrank_quotient_span_range_X_pow B 2 (fun _ => 1)
  refine CerednikDrinfeld.FormalODModule.hasKernelOfDegree_of_span_range_eq p φ _ 0 hI hfin
    (Module.Projective.of_free) (fun κ _ f => ?_)
  have hmap : (Ideal.span (Set.range fun i : Fin 2 => (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ 1)).map
      (MvPowerSeries.map f) = Ideal.span (Set.range fun i : Fin 2 => (MvPowerSeries.X i : MvPowerSeries (Fin 2) κ) ^ 1) := by
    have hfun : (⇑(MvPowerSeries.map f) ∘ fun i : Fin 2 => (MvPowerSeries.X i : MvPowerSeries (Fin 2) B) ^ 1) =
        fun i : Fin 2 => (MvPowerSeries.X i : MvPowerSeries (Fin 2) κ) ^ 1 := by
      funext i
      show MvPowerSeries.map f (MvPowerSeries.X i ^ 1) = MvPowerSeries.X i ^ 1
      rw [map_pow, MvPowerSeries.map_X]
    rw [Ideal.map_span, ← Set.range_comp, hfun]
  rw [hmap, (MvPowerSeries.free_and_finite_and_finrank_quotient_span_range_X_pow κ 2 (fun _ => 1)).2.2]
  simp

end series
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B29CMU"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B29CMU"

section compdual
open B29CMU B29R1 B29R1asm

theorem comp_dual_eq_act (p : ℕ) [Fact p.Prime] {R : Type} [CommRing R] [CharP R p] (j : Zp2 p →+* R)
    (ξ η : R) (hξη : ξ * η = 0)
    (Y X : FormalODModule p R)
    (δ : Fin 2 → CartierModule p Y.F) (hδ : Y.IsHomogeneousVBasis j δ)
    (hδ0 : endAct Y.varpiEnd (δ 0) = verschiebungInt (δ 0))
    (hδ1 : endAct Y.varpiEnd (δ 1) = verschiebungInt (δ 1))
    (γ : Fin 2 → CartierModule p X.F)
    (ρ : FormalODModule.Hom Y X)
    (hρ0 : CartierModule.map ρ.toLawHom (δ 0) =
      (p : WittVector p R) • γ 0 - verschiebungInt (WittVector.teichmuller p (η ^ p ^ 2) • γ 1))
    (hρ1 : CartierModule.map ρ.toLawHom (δ 1) =
      (p : WittVector p R) • γ 1 - verschiebungInt (WittVector.teichmuller p (ξ ^ p ^ 2) • γ 0))
    (ρd : FormalODModule.Hom X Y)
    (hρd0 : CartierModule.map ρd.toLawHom (γ 0) =
      (p : WittVector p R) • δ 0 + verschiebungInt (WittVector.teichmuller p (η ^ p ^ 2) • δ 1))
    (hρd1 : CartierModule.map ρd.toLawHom (γ 1) =
      (p : WittVector p R) • δ 1 + verschiebungInt (WittVector.teichmuller p (ξ ^ p ^ 2) • δ 0)) :
    ρd.toSeries.comp ρ.toSeries = Y.act ((p : Zp2 p) ^ 2) := by
  have hσp : WittVector.frobenius (p : WittVector p R) = p := map_natCast _ p
  have hcase : ∀ (a b : CartierModule p Y.F) (ga gb : CartierModule p X.F) (x y : R),
      x * y = 0 →
      CartierModule.map ρ.toLawHom a = (p : WittVector p R) • ga - verschiebungInt (WittVector.teichmuller p (y ^ p ^ 2) • gb) →
      CartierModule.map ρd.toLawHom ga = (p : WittVector p R) • a + verschiebungInt (WittVector.teichmuller p (y ^ p ^ 2) • b) →
      CartierModule.map ρd.toLawHom gb = (p : WittVector p R) • b + verschiebungInt (WittVector.teichmuller p (x ^ p ^ 2) • a) →
      CartierModule.map ρd.toLawHom (CartierModule.map ρ.toLawHom a) = (p ^ 2 : ℕ) • a := by
    intro a b ga gb x y hxy ha hga hgb
    have hteich0 : ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → WittVector.teichmuller p (y ^ m) * WittVector.teichmuller p (x ^ n) = 0 := by
      intro m n hm hn
      obtain ⟨m', rfl⟩ := Nat.exists_eq_add_of_le hm
      obtain ⟨n', rfl⟩ := Nat.exists_eq_add_of_le hn
      rw [← map_mul, pow_add, pow_add, pow_one, pow_one,
        show y * y ^ m' * (x * x ^ n') = (x * y) * (y ^ m' * x ^ n') by ring, hxy, zero_mul, WittVector.teichmuller_zero]
    have hteich : WittVector.teichmuller p ((y ^ p ^ 2) ^ p) * WittVector.teichmuller p (x ^ p ^ 2) = 0 := by
      rw [← pow_mul]
      exact hteich0 _ _ (Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (pow_ne_zero _ (Fact.out : p.Prime).ne_zero) (Fact.out : p.Prime).ne_zero))
        (Nat.one_le_pow _ _ (Fact.out : p.Prime).pos)
    have e1 : WittVector.teichmuller p (y ^ p ^ 2) • verschiebungInt (WittVector.teichmuller p (x ^ p ^ 2) • a) = 0 := by
      rw [smul_verschiebungInt, WittVector.frobenius_teichmuller_eq, ← mul_smul, hteich, zero_smul, map_zero]
    have e2 : WittVector.teichmuller p (y ^ p ^ 2) • ((p : WittVector p R) • b) =
        (p : WittVector p R) • (WittVector.teichmuller p (y ^ p ^ 2) • b) := by
      rw [← mul_smul, mul_comm, mul_smul]
    rw [ha, map_sub, map_smul_witt, map_verschiebungInt, map_smul_witt, hga, hgb,
      smul_add (WittVector.teichmuller p (y ^ p ^ 2)), e1, add_zero, e2,
      smul_add, smul_verschiebungInt (p : WittVector p R), hσp, add_sub_cancel_right,
      ← mul_smul, ← Nat.cast_mul, ← pow_two, natCast_smul_eq_nsmul']
  have hlaw : (ρd.comp ρ).toLawHom = Y.actEnd ((p : Zp2 p) ^ 2) := by
    refine lawHom_eq_of_apply_basis j Y δ hδ hδ0 hδ1 _ _ (fun i => ?_)
    have hc : (ρd.comp ρ).toLawHom = ρd.toLawHom.comp ρ.toLawHom := rfl
    rw [hc, CartierModule.map_comp,
      ← CartierModule.endAct_apply (Y.actEnd _), show ((p : Zp2 p) ^ 2) = ((p ^ 2 : ℕ) : Zp2 p) by push_cast; ring,
      endAct_actEnd_natCast]
    fin_cases i
    · exact hcase (δ 0) (δ 1) (γ 0) (γ 1) _ _ hξη hρ0 hρd0 hρd1
    · exact hcase (δ 1) (δ 0) (γ 1) (γ 0) _ _ (by rw [mul_comm]; exact hξη) hρ1 hρd1 hρd0
  exact congrArg MvFormalGroup.Hom.toPowerSeries hlaw

end compdual
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B29CMU"

section node
open B29CMU B29R1 B29R1asm

theorem finrank_kerAlgebra_map_node (p : ℕ) [Fact p.Prime] {R : Type} [CommRing R] [IsNoetherianRing R] (j : Zp2 p →+* R)
    (ξ η : R) {κ : Type} [Field κ] [CharP κ p] (f₀ : R →+* κ) (hf₀ξ : f₀ ξ = 0) (hf₀η : f₀ η = 0)
    (Y X : FormalODModule p R) (hX4 : X.HasHeight 4)
    (δ : Fin 2 → CartierModule p Y.F) (hδ : Y.IsHomogeneousVBasis j δ)
    (hδ0 : endAct Y.varpiEnd (δ 0) = verschiebungInt (δ 0))
    (hδ1 : endAct Y.varpiEnd (δ 1) = verschiebungInt (δ 1))
    (γ : Fin 2 → CartierModule p X.F) (hγ : X.IsHomogeneousVBasis j γ)
    (hγ0 : endAct X.varpiEnd (γ 0) =
      (WittVector.teichmuller p (η ^ p) - WittVector.teichmuller p η) • γ 1 + verschiebungInt (γ 0))
    (hγ1 : endAct X.varpiEnd (γ 1) =
      (WittVector.teichmuller p (ξ ^ p) - WittVector.teichmuller p ξ) • γ 0 + verschiebungInt (γ 1))
    (ρ : FormalODModule.Hom Y X)
    (hρ0 : CartierModule.map ρ.toLawHom (δ 0) =
      (p : WittVector p R) • γ 0 - verschiebungInt (WittVector.teichmuller p (η ^ p ^ 2) • γ 1))
    (hρ1 : CartierModule.map ρ.toLawHom (δ 1) =
      (p : WittVector p R) • γ 1 - verschiebungInt (WittVector.teichmuller p (ξ ^ p ^ 2) • γ 0)) :
    Module.finrank κ (FormalODModule.KerAlgebra (ρ.toSeries.map f₀)) = p ^ 4 := by
  have hW0 : ∀ (x : R) (n : ℕ), f₀ x = 0 → 0 < n → WittVector.map f₀ (WittVector.teichmuller p (x ^ n)) = 0 := by
    intro x n hx hn
    rw [WittVector.map_teichmuller, map_pow, hx, zero_pow hn.ne', WittVector.teichmuller_zero]
  have hp0 : 0 < p := (Fact.out : p.Prime).pos
  have hδb := hδ.map f₀
  have hγb := hγ.map f₀
  have hδb0 : endAct (Y.map f₀).varpiEnd (baseChange f₀ (δ 0)) = verschiebungInt (baseChange f₀ (δ 0)) := by
    rw [← FormalODModule.baseChange_endAct_varpiEnd, hδ0, baseChangeEq_verschiebungInt]
  have hδb1 : endAct (Y.map f₀).varpiEnd (baseChange f₀ (δ 1)) = verschiebungInt (baseChange f₀ (δ 1)) := by
    rw [← FormalODModule.baseChange_endAct_varpiEnd, hδ1, baseChangeEq_verschiebungInt]
  have hγb0 : endAct (X.map f₀).varpiEnd (baseChange f₀ (γ 0)) = verschiebungInt (baseChange f₀ (γ 0)) := by
    rw [← FormalODModule.baseChange_endAct_varpiEnd, hγ0, map_add, baseChangeEq_smul_witt, baseChangeEq_verschiebungInt, map_sub,
      hW0 _ _ hf₀η hp0, show WittVector.teichmuller p η = WittVector.teichmuller p (η ^ 1) by rw [pow_one],
      hW0 _ _ hf₀η one_pos, sub_self, zero_smul, zero_add]
  have hγb1 : endAct (X.map f₀).varpiEnd (baseChange f₀ (γ 1)) = verschiebungInt (baseChange f₀ (γ 1)) := by
    rw [← FormalODModule.baseChange_endAct_varpiEnd, hγ1, map_add, baseChangeEq_smul_witt, baseChangeEq_verschiebungInt, map_sub,
      hW0 _ _ hf₀ξ hp0, show WittVector.teichmuller p ξ = WittVector.teichmuller p (ξ ^ 1) by rw [pow_one],
      hW0 _ _ hf₀ξ one_pos, sub_self, zero_smul, zero_add]
  set δb : Fin 2 → CartierModule p (Y.map f₀).F := fun i => baseChange f₀ (δ i) with hδbdef
  set γb : Fin 2 → CartierModule p (X.map f₀).F := fun i => baseChange f₀ (γ i) with hγbdef
  have hts : ∀ i, (ρ.map f₀).toLawHom.toPowerSeries i = MvPowerSeries.map f₀ (ρ.toLawHom.toPowerSeries i) := by
    intro i
    simp only [FormalODModule.Hom.toLawHom, IsLawHom.toHom_toPowerSeries]
    rfl
  have hnat : ∀ (m : CartierModule p Y.F), baseChange f₀ (CartierModule.map ρ.toLawHom m) =
      CartierModule.map (ρ.map f₀).toLawHom (baseChange f₀ m) :=
    fun m => baseChangeEq_map f₀ rfl rfl (φ := ρ.toLawHom) (ψ := (ρ.map f₀).toLawHom) hts m
  have hρb : ∀ i, CartierModule.map (ρ.map f₀).toLawHom (δb i) = (p : WittVector p κ) • γb i := by
    intro i; fin_cases i
    · show CartierModule.map (ρ.map f₀).toLawHom (baseChange f₀ (δ 0)) = (p : WittVector p κ) • baseChange f₀ (γ 0)
      rw [← hnat, hρ0, map_sub, baseChangeEq_smul_witt, map_natCast, baseChangeEq_verschiebungInt, baseChangeEq_smul_witt,
        hW0 _ _ hf₀η (pow_pos hp0 2), zero_smul, map_zero, sub_zero]
    · show CartierModule.map (ρ.map f₀).toLawHom (baseChange f₀ (δ 1)) = (p : WittVector p κ) • baseChange f₀ (γ 1)
      rw [← hnat, hρ1, map_sub, baseChangeEq_smul_witt, map_natCast, baseChangeEq_verschiebungInt, baseChangeEq_smul_witt,
        hW0 _ _ hf₀ξ (pow_pos hp0 2), zero_smul, map_zero, sub_zero]

  obtain ⟨ι, hι0, hι1⟩ := CerednikDrinfeld.FormalODModule.exists_hom_map_eq_of_endAct_varpiEnd_eq_verschiebungInt p
    (f₀.comp j) (Y.map f₀) (X.map f₀) δb hδb hδb0 hδb1 γb hγb hγb0 hγb1
  obtain ⟨ι', hι'0, hι'1⟩ := CerednikDrinfeld.FormalODModule.exists_hom_map_eq_of_endAct_varpiEnd_eq_verschiebungInt p
    (f₀.comp j) (X.map f₀) (Y.map f₀) γb hγb hγb0 hγb1 δb hδb hδb0 hδb1
  have hιι' : (ι'.comp ι).toLawHom = (FormalODModule.Hom.id (Y.map f₀)).toLawHom := by
    refine lawHom_eq_of_apply_basis (f₀.comp j) (Y.map f₀) δb hδb hδb0 hδb1 _ _ (fun i => ?_)
    have hc : (ι'.comp ι).toLawHom = ι'.toLawHom.comp ι.toLawHom := rfl
    have hid : (FormalODModule.Hom.id (Y.map f₀)).toLawHom = MvFormalGroup.Hom.id _ := rfl
    rw [hc, CartierModule.map_comp, hid, CartierModule.map_id]
    fin_cases i
    · show CartierModule.map ι'.toLawHom (CartierModule.map ι.toLawHom (δb 0)) = δb 0
      rw [hι0, hι'0]
    · show CartierModule.map ι'.toLawHom (CartierModule.map ι.toLawHom (δb 1)) = δb 1
      rw [hι1, hι'1]
  have hinv : ι'.toSeries.comp ι.toSeries = Series.id κ := congrArg MvFormalGroup.Hom.toPowerSeries hιι'

  have hfac : (ρ.map f₀).toLawHom = ((X.map f₀).actEnd (p : Zp2 p)).comp ι.toLawHom := by
    refine lawHom_eq_of_apply_basis (f₀.comp j) (Y.map f₀) δb hδb hδb0 hδb1 _ _ (fun i => ?_)
    rw [hρb, CartierModule.map_comp, ← CartierModule.endAct_apply ((X.map f₀).actEnd _), endAct_actEnd_natCast,
      natCast_smul_eq_nsmul']
    fin_cases i
    · show p • γb 0 = p • CartierModule.map ι.toLawHom (δb 0)
      rw [hι0]
    · show p • γb 1 = p • CartierModule.map ι.toLawHom (δb 1)
      rw [hι1]
  have hser : ρ.toSeries.map f₀ = ((X.map f₀).act (p : Zp2 p)).comp ι.toSeries := congrArg MvFormalGroup.Hom.toPowerSeries hfac

  have hι0c : ∀ i, MvPowerSeries.constantCoeff (ι.toSeries i) = 0 := ι.isODHom.1.1
  have hdegι : FormalODModule.HasKernelOfDegree ι.toSeries (p ^ 0) :=
    hasKernelOfDegree_one_of_comp_eq_id p ι'.toSeries ι.toSeries ι'.isODHom.1.1 hι0c hinv
  have hdegp : FormalODModule.HasKernelOfDegree ((X.map f₀).act (p : Zp2 p)) (p ^ 4) :=
    CerednikDrinfeld.FormalODModule.hasKernelOfDegree_map f₀ (X.act (p : Zp2 p)) (X.isLawHom_act _).1 hX4
  have hdeg : FormalODModule.HasKernelOfDegree (ρ.toSeries.map f₀) (p ^ 4) := by
    rw [hser, show p ^ 4 = p ^ 0 * p ^ 4 by rw [pow_zero, one_mul]]
    exact CerednikDrinfeld.FormalODModule.HasKernelOfDegree.comp hι0c ((X.map f₀).isLawHom_act _).1 hdegι hdegp
  have := hdeg.2.2 κ (RingHom.id κ)
  rwa [Series.map_ringHom_id] at this

end node
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B29CMU"

end B30R1b
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B29CMU P2MW.S_CerednikDrinfeld_FormalODModule_isIsogenyOfHeight_four_of_map_eq_sub_verschiebungInt_edgeRingCharP.B30R1b"

open B30R1b B29CMU B29R1 B29R1asm in
theorem solution
    (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p]
    (j : Zp2 p →+* EdgeFamily.edgeRingCharP p k)
    (Y X : FormalODModule p (EdgeFamily.edgeRingCharP p k))
    (hYs : Y.IsSpecial j) (hY4 : Y.HasHeight 4) (hXs : X.IsSpecial j) (hX4 : X.HasHeight 4)
    (δ : Fin 2 → CartierModule p Y.F) (hδ : Y.IsHomogeneousVBasis j δ)
    (hδ0 : endAct Y.varpiEnd (δ 0) = verschiebungInt (δ 0))
    (hδ1 : endAct Y.varpiEnd (δ 1) = verschiebungInt (δ 1))
    (γ : Fin 2 → CartierModule p X.F) (hγ : X.IsHomogeneousVBasis j γ)
    (hγ0 : endAct X.varpiEnd (γ 0) =
      (WittVector.teichmuller p (EdgeFamily.edgeRingCharP.η p k ^ p) - WittVector.teichmuller p (EdgeFamily.edgeRingCharP.η p k)) • γ 1 +
        verschiebungInt (γ 0))
    (hγ1 : endAct X.varpiEnd (γ 1) =
      (WittVector.teichmuller p (EdgeFamily.edgeRingCharP.ξ p k ^ p) - WittVector.teichmuller p (EdgeFamily.edgeRingCharP.ξ p k)) • γ 0 +
        verschiebungInt (γ 1))
    (ρ : FormalODModule.Hom Y X)
    (hρ0 : CartierModule.map ρ.toLawHom (δ 0) =
      (p : WittVector p (EdgeFamily.edgeRingCharP p k)) • γ 0 -
        verschiebungInt (WittVector.teichmuller p (EdgeFamily.edgeRingCharP.η p k ^ p ^ 2) • γ 1))
    (hρ1 : CartierModule.map ρ.toLawHom (δ 1) =
      (p : WittVector p (EdgeFamily.edgeRingCharP p k)) • γ 1 -
        verschiebungInt (WittVector.teichmuller p (EdgeFamily.edgeRingCharP.ξ p k ^ p ^ 2) • γ 0)) :
    Y.IsIsogenyOfHeight X ρ.toSeries 4 := by
  classical
  refine ⟨ρ.isODHom, ?_⟩
  have hρc : ∀ i, MvPowerSeries.constantCoeff (ρ.toSeries i) = 0 := ρ.isODHom.1.1
  obtain ⟨f₀, hf₀ξ, hf₀η⟩ := exists_nodePoint p k
  haveI : Nontrivial (EdgeFamily.edgeRingCharP p k) := f₀.domain_nontrivial
  haveI : CharP (EdgeFamily.edgeRingCharP p k) p := by
    rw [CharP.charP_iff_prime_eq_zero (Fact.out : p.Prime)]
    rw [← map_natCast (algebraMap k (EdgeFamily.edgeRingCharP p k)), CharP.cast_eq_zero, map_zero]

  obtain ⟨ρd, hρd0, hρd1⟩ :=
    CerednikDrinfeld.FormalODModule.exists_hom_map_eq_add_verschiebungInt_of_endAct_varpiEnd_eq_teichmuller p j
      (EdgeFamily.edgeRingCharP.ξ p k) (EdgeFamily.edgeRingCharP.η p k) (EdgeFamily.edgeRingCharP.ξ_mul_η p k)
      Y X hYs hXs δ hδ hδ0 hδ1 γ hγ hγ0 hγ1
  have hcomp : ρd.toSeries.comp ρ.toSeries = Y.act ((p : Zp2 p) ^ 2) :=
    comp_dual_eq_act p j _ _ (EdgeFamily.edgeRingCharP.ξ_mul_η p k) Y X δ hδ hδ0 hδ1 γ ρ hρ0 hρ1 ρd hρd0 hρd1
  have hY4' : FormalODModule.HasKernelOfDegree (Y.act ((p : Zp2 p) ^ 2)) (p ^ 4 * p ^ 4) := by
    rw [pow_two, Y.act_mul]
    exact CerednikDrinfeld.FormalODModule.HasKernelOfDegree.comp (Y.isLawHom_act _).1 (Y.isLawHom_act _).1 hY4 hY4
  have hN : ∃ N : ℕ, ∀ i : Fin 2,
      (MvPowerSeries.X i : MvPowerSeries (Fin 2) (EdgeFamily.edgeRingCharP p k)) ^ N ∈ Ideal.span (Set.range ρ.toSeries) := by
    apply X_pow_mem_of_comp ρd.toSeries ρ.toSeries ρd.isODHom.1.1 hρc
    rw [hcomp]
    exact CerednikDrinfeld.FormalODModule.exists_X_pow_mem_span_of_hasKernelOfDegree _ (Y.isLawHom_act _).1 hY4'

  obtain ⟨hfin, hproj⟩ := CerednikDrinfeld.FormalODModule.finite_and_projective_kerAlgebra_of_X_pow_mem ρ.toSeries hρc hN
  refine ⟨hfin, hproj, fun κ _ f => ?_⟩

  have hnode : Module.finrank k (FormalODModule.KerAlgebra (ρ.toSeries.map f₀)) = p ^ 4 :=
    finrank_kerAlgebra_map_node p j _ _ f₀ hf₀ξ hf₀η Y X hX4 δ hδ hδ0 hδ1 γ hγ hγ0 hγ1 ρ hρ0 hρ1

  obtain ⟨L, _, h, hhf, hh0⟩ :=
    CerednikDrinfeld.EdgeFamily.edgeRingCharP.exists_ker_le_and_forall_ker_le_of_apply_eq_zero p k κ f
  have e1 := MvPowerSeries.finrank_quotient_map_eq_of_ker_le ρ.toSeries hρc hN hfin f h hhf
  have e2 := MvPowerSeries.finrank_quotient_map_eq_of_ker_le ρ.toSeries hρc hN hfin f₀ h (hh0 k f₀ hf₀ξ hf₀η)
  change Module.finrank κ (MvPowerSeries (Fin 2) κ ⧸ Ideal.span (Set.range fun i => MvPowerSeries.map f (ρ.toSeries i))) = p ^ 4
  rw [e1, ← e2]
  exact hnode
