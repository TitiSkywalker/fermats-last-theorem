import Mathlib
import Definitions.Def_WeierstrassCurve_RationalEnd
import P2M.Sol.S_WeierstrassCurve_exists_intermediateField_isGalois_card_torsion_eq_sq
import Theorems.Thm_WeierstrassCurve_comp_mem_rationalHomSet
import Definitions.Def_DualIsogenyAPI
import Theorems.Thm_WeierstrassCurve_exists_isDualPair_of_mem_rationalHomSet
import Theorems.Thm_WeierstrassCurve_neg_mem_rationalHomSet
import Definitions.Def_AlgebraicCurve_PlacesOverDVR
import Definitions.Def_EllipticCurve_FunctionFieldPullback
import Definitions.Def_Isogeny_ConditionalCurrency
import Definitions.Def_WeierstrassCurve_FunctionFieldQuadratic
import Definitions.Def_WeierstrassCurve_OddOrderSummingSet
import Definitions.Def_WeierstrassCurve_VeluBundledMap
import Definitions.Def_WeierstrassCurve_VeluEquivariance
import Definitions.Def_WeierstrassCurve_VeluVariableChange
import Definitions.Def_AlgebraicCurve_PlaceEvaluation
import Definitions.Def_Submodule_LocalBox
import Definitions.Def_WeierstrassCurve_GenusOnePic0
import Definitions.Def_WeierstrassCurve_VariableChangePointEquiv
import Definitions.Def_WeierstrassCurve_VeluPointMap
import Theorems.Thm_AlgebraicCurve_Place_mem_maximalIdeal_iff_adicValuation_lt_one
import Theorems.Thm_AlgebraicCurve_Place_mem_of_ord_nonneg
import Theorems.Thm_WeierstrassCurve_exists_mem_rationalHomSet_eq_smul_of_forall_smul_eq_zero
import P2M.Sol.S_WeierstrassCurve_nonempty_torsionBy_addEquiv_zmod_prod_of_natCard_torsion_eq_sq
import Theorems.Thm_WeierstrassCurve_forall_smul_eq_zero_of_mem_rationalHomSet_of_forall_smul_eq_zero
import Definitions.Def_QuaternionAlgebra_EichlerOrder
import Definitions.Def_WeierstrassCurve_KernelIdeal
import Theorems.Thm_QuaternionAlgebra_IsOrder_ofFiniteIdele_mul_le_zsmul_ofFiniteIdele_iff_inv_smul_mem_finiteAdeleBox
import Theorems.Thm_Submodule_fg_and_span_eq_top_ofFiniteIdele
import Theorems.Thm_QuaternionAlgebra_IsOrder_finrank_eq_four
import Theorems.Thm_WeierstrassCurve_exists_mem_rationalHomSet_apply_ne_zero_of_prime_nsmul_eq_zero
namespace P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq
attribute [-instance] WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt WeierstrassCurve.Affine.instIsScalarTowerPolynomialRatFuncFunctionField_definitions WeierstrassCurve.Affine.instAlgebraRatFuncFunctionField_definitions WeierstrassCurve.Affine.instIsScalarTowerRatFuncFunctionField_definitions WeierstrassCurve.Affine.CoordinateRing.moduleFinite WeierstrassCurve.Affine.instDecidableEqFunctionField WeierstrassCurve.Affine.CoordinateRing.isIntegral
attribute [-simp] WeierstrassCurve.Affine.Point.netCol_one WeierstrassCurve.Affine.Point.xOrZero_zero WeierstrassCurve.Affine.Point.netPairing_zero_right WeierstrassCurve.Affine.Point.netW20_some WeierstrassCurve.Affine.Point.netCol_zero WeierstrassCurve.Affine.Point.netPairing_zero_left WeierstrassCurve.Affine.Point.xOrZero_some WeierstrassCurve.Affine.Point.netW20_zero TateCurve.cauchyMulInt_zero TateCurve.cauchyMulInt3_zero TateCurve.tent_one TateCurve.Gz_zero TateCurve.cauchyMulInt_one TateCurve.tent_zero TateCurve.Fz_zero TateCurve.xCoeffFull_succ TateCurve.a₆Coeff_zero TateCurve.a₄Coeff_succ TateCurve.a₄Coeff_zero TateCurve.cauchyMul_zero TateCurve.a₆Coeff_succ TateCurve.yCoeffFull_succ TateCurve.xCoeffFull_zero TateCurve.yCoeffFull_zero TateCurve.yfun_zero TateCurve.xfun_zero TateCurve.yTerm_zero TateCurve.xTerm_zero TateCurve.curve_a₂ TateCurve.b_one TateCurve.curve_a₁ TateCurve.term_zero TateCurve.curve_a₆ TateCurve.curve_a₄ TateCurve.curve_a₃ FLT.DivisorConvolution.sigma_zero_right FLT.DivisorConvolution.sigma_one_right FLT.DivisorConvolution.sigmaConv_one FLT.DivisorConvolution.sigmaConv_zero compl₂EDSAux_neg_two
attribute [-simp] compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two AddMonoid.End.dualEndDataOfSurjective_trace AddMonoid.End.dualEndDataOfSurjective_norm WeierstrassCurve.Universal.halveX_zero WeierstrassCurve.Universal.specialize_X_one WeierstrassCurve.Universal.coeff_halve WeierstrassCurve.Universal.specialize_X_two WeierstrassCurve.Universal.halveCoeff_zero WeierstrassCurve.Universal.specialize_X_four
attribute [-simp] WeierstrassCurve.Universal.coeff_halveX WeierstrassCurve.Universal.specialize_X_three WeierstrassCurve.Universal.specialize_X_zero WeierstrassCurve.veluWSum_empty WeierstrassCurve.veluQuotient_a₁ WeierstrassCurve.veluQuotient_a₃ WeierstrassCurve.veluQuotient_empty WeierstrassCurve.veluTSum_empty WeierstrassCurve.veluQuotient_a₂ WeierstrassCurve.veluX_empty WeierstrassCurve.veluY_empty WeierstrassCurve.Affine.Point.coordsOrZero_some WeierstrassCurve.Affine.Point.coordsOrZero_zero WeierstrassCurve.Affine.IsogenyEndDatum.mk.injEq WeierstrassCurve.Affine.IsogenyHomDatum.mk.sizeOf_spec WeierstrassCurve.Affine.IsogenyHomDatum.mk.injEq WeierstrassCurve.Affine.IsogenyEndDatum.mk.sizeOf_spec AlgebraicCurve.Pic0.coe_pushforwardAlongDegZero WeierstrassCurve.Affine.pointMapOfPushforward_apply WeierstrassCurve.Affine.pointClass_zero WeierstrassCurve.Affine.pic0ToPoint_pointClass WeierstrassCurve.Affine.deg_placeOfPoint WeierstrassCurve.Affine.coe_pointDivisor WeierstrassCurve.Affine.pointEquivPlace_symm_placeOfPoint WeierstrassCurve.Affine.pointEquivPlace_apply WeierstrassCurve.Affine.genusOnePic0Equiv_symm_apply WeierstrassCurve.Affine.pointDivisor_zero WeierstrassCurve.Affine.pic0ToPoint_mk WeierstrassCurve.Affine.divisorSum_single WeierstrassCurve.Affine.genusOnePic0Equiv_apply AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal WeierstrassCurve.vcInvEmbedding_apply WeierstrassCurve.map_veluU WeierstrassCurve.map_veluT WeierstrassCurve.map_veluW WeierstrassCurve.map_veluGy
attribute [-simp] WeierstrassCurve.map_veluGx WeierstrassCurve.map_veluWSum_singleton WeierstrassCurve.map_veluTSum_singleton WeierstrassCurve.veluPointMap3_zero WeierstrassCurve.Affine.ratFuncToFunctionField_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_C WeierstrassCurve.Affine.Point.yc_some WeierstrassCurve.Affine.Point.xc_some WeierstrassCurve.Affine.pointPull_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_X WeierstrassCurve.Affine.pointHom_mk_Y WeierstrassCurve.Affine.placeOf_asIdeal

set_option autoImplicit false

set_option autoImplicit false

namespace Ws47
namespace CharCount

open DirectSum

end Ws47.CharCount

set_option autoImplicit false

namespace Ws47
namespace TorsRestrict

open Module

variable {G X : Type*} [AddCommGroup G] [AddCommGroup X]

def tors (M : Type*) [AddCommGroup M] (n : ℕ) : AddSubgroup M where
  carrier := {P | n • P = 0}
  zero_mem' := by simp
  add_mem' := fun {x y} hx hy => by simp only [Set.mem_setOf_eq] at *; rw [nsmul_add, hx, hy, add_zero]
  neg_mem' := fun {x} hx => by simp only [Set.mem_setOf_eq] at *; rw [smul_neg, hx, neg_zero]

theorem mem_tors {M : Type*} [AddCommGroup M] {n : ℕ} {P : M} : P ∈ tors M n ↔ n • P = 0 := Iff.rfl

def resTors (n : ℕ) (ρ : G →+ X) : tors G n →+ tors X n where
  toFun P := ⟨ρ P.1, by rw [mem_tors, ← map_nsmul, P.2, map_zero]⟩
  map_zero' := Subtype.ext (map_zero ρ)
  map_add' P Q := Subtype.ext (map_add ρ P.1 Q.1)

@[scoped simp] theorem resTors_apply_coe (n : ℕ) (ρ : G →+ X) (P : tors G n) : ((resTors n ρ P : tors X n) : X) = ρ P.1 := rfl

end Ws47.TorsRestrict
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47"

set_option autoImplicit false

namespace Ws47
namespace Annihilator

section

variable {n : ℕ} {V : Type} [AddCommGroup V]

variable (L : AddSubgroup (V →+ ZMod n × ZMod n))
  (hL : ∀ (α : ZMod n × ZMod n →+ ZMod n × ZMod n) (σ : V →+ ZMod n × ZMod n), σ ∈ L → α.comp σ ∈ L)
include hL

end
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

section Dual

variable {n : ℕ} [NeZero n] {V : Type} [AddCommGroup V] [Finite V]

end Dual
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

section Main

variable {n : ℕ} [NeZero n] {V : Type} [AddCommGroup V] [Finite V]

end Main
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

end Ws47.Annihilator
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

set_option autoImplicit false

namespace Ws47
namespace C0B1

section Group

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]

end Group
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

section Curve

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]

theorem natCard_torsion_eq_sq (E : WeierstrassCurve κ) [E.IsElliptic] (n : ℕ) (hn : (n : κ) ≠ 0) :
    Nat.card {P : E.toAffine.Point // n • P = 0} = n ^ 2 := by
  obtain ⟨L, -, -, hcard, -⟩ :=
    WeierstrassCurve.exists_intermediateField_isGalois_card_torsion_eq_sq (F := κ) (Ω := κ) E (n := n) hn
  have hL : ∀ t : κ, t ∈ L := fun t => by simpa using L.algebraMap_mem t
  have hLinj : Function.Injective (L.val : ↥L →ₐ[κ] κ) := L.val.toRingHom.injective
  let φ : (E.baseChange ↥L).toAffine.Point →+ (E.baseChange κ).toAffine.Point :=
    WeierstrassCurve.Affine.Point.map (W' := E) L.val
  have hinj : Function.Injective φ := WeierstrassCurve.Affine.Point.map_injective (W' := E) L.val
  have hsurj : Function.Surjective φ := by
    rintro (_ | ⟨u, v, h⟩)
    · exact ⟨0, rfl⟩
    · exact ⟨.some ⟨u, hL u⟩ ⟨v, hL v⟩ ((WeierstrassCurve.Affine.baseChange_nonsingular E hLinj ⟨u, hL u⟩ ⟨v, hL v⟩).mp h), rfl⟩
  rw [← hcard]
  refine (Nat.card_congr (Equiv.ofBijective
    (fun P : {P : (E.baseChange ↥L).toAffine.Point // n • P = 0} =>
      (⟨φ P.1, by rw [← map_nsmul, P.2, map_zero]⟩ : {P : (E.baseChange κ).toAffine.Point // n • P = 0}))
    ⟨fun P Q hPQ => Subtype.ext (hinj (congrArg Subtype.val hPQ)), fun Q => ?_⟩)).symm
  obtain ⟨P, hP⟩ := hsurj Q.1
  refine ⟨⟨P, hinj ?_⟩, Subtype.ext hP⟩
  rw [map_nsmul, hP, Q.2, map_zero]

theorem isAddCyclic_of_forall_not_torsion_le (E : WeierstrassCurve κ) [E.IsElliptic]
    (K : AddSubgroup E.toAffine.Point) [Finite K]
    (hchar : ∀ p : ℕ, p.Prime → p ∣ Nat.card K → (p : κ) ≠ 0)
    (hprim : ∀ p : ℕ, p.Prime → p ∣ Nat.card K → ¬ ∀ P : E.toAffine.Point, p • P = 0 → P ∈ K) :
    IsAddCyclic K := by
  classical

  let T : ℕ → AddSubgroup E.toAffine.Point := fun n =>
    { carrier := {P | P ∈ K ∧ n • P = 0}
      zero_mem' := ⟨K.zero_mem, by simp⟩
      add_mem' := fun {x y} hx hy => ⟨K.add_mem hx.1 hy.1, by rw [nsmul_add, hx.2, hy.2, add_zero]⟩
      neg_mem' := fun {x} hx => ⟨K.neg_mem hx.1, by rw [smul_neg, hx.2, neg_zero]⟩ }
  have hTmem : ∀ n P, P ∈ T n ↔ P ∈ K ∧ n • P = 0 := fun n P => Iff.rfl
  have hTle : ∀ n, T n ≤ K := fun n P hP => hP.1
  haveI hTfin : ∀ n, Finite (T n) := fun n => Finite.of_injective _ (AddSubgroup.inclusion_injective (hTle n))

  have hprime : ∀ p : ℕ, p.Prime → p ∣ Nat.card K → Nat.card (T p) ≤ p := by
    intro p hp hpK
    let Ep : AddSubgroup E.toAffine.Point :=
      { carrier := {P | p • P = 0}
        zero_mem' := by simp
        add_mem' := fun {x y} hx hy => by
          simp only [Set.mem_setOf_eq] at *; rw [nsmul_add, hx, hy, add_zero]
        neg_mem' := fun {x} hx => by simp only [Set.mem_setOf_eq] at *; rw [smul_neg, hx, neg_zero] }
    have hEp : Nat.card Ep = p ^ 2 := by
      rw [← natCard_torsion_eq_sq E p (hchar p hp hpK)]
      exact Nat.card_congr (Equiv.refl _)
    haveI : Finite Ep := Nat.finite_of_card_ne_zero (by rw [hEp]; exact pow_ne_zero 2 hp.ne_zero)
    have hle : T p ≤ Ep := fun P hP => hP.2
    have hdvd : Nat.card (T p) ∣ p ^ 2 := hEp ▸ AddSubgroup.card_dvd_of_le hle
    have hne : Nat.card (T p) ≠ p ^ 2 := by
      intro h
      apply hprim p hp hpK
      intro P hP
      have heq : T p = Ep := AddSubgroup.eq_of_le_of_card_ge hle (by rw [h, hEp])
      have : P ∈ T p := by rw [heq]; exact hP
      exact this.1
    obtain ⟨i, hi, hcard⟩ := (Nat.dvd_prime_pow hp).mp hdvd
    interval_cases i
    · rw [hcard, pow_zero]; exact hp.one_lt.le
    · rw [hcard, pow_one]
    · exact absurd hcard hne

  have hall : ∀ g : ℕ, 0 < g → (∀ p : ℕ, p.Prime → p ∣ g → p ∣ Nat.card K) → Nat.card (T g) ≤ g := by
    intro g
    induction g using Nat.strong_induction_on with
    | _ g ih =>
      intro hg hgK
      by_cases hg1 : g = 1
      · subst hg1
        have : T 1 = ⊥ := by
          rw [eq_bot_iff]; intro P hP; exact (AddSubgroup.mem_bot).mpr (by simpa using hP.2)
        rw [this, AddSubgroup.card_bot]
      obtain ⟨p, hp, hpg⟩ := Nat.exists_prime_and_dvd hg1
      obtain ⟨g', rfl⟩ := hpg
      have hg' : 0 < g' := Nat.pos_of_mul_pos_left hg
      have hlt : g' < p * g' := lt_mul_left hg' hp.one_lt
      let f : T (p * g') →+ T p :=
        { toFun := fun P => ⟨g' • P.1, ⟨K.nsmul_mem P.2.1 g', by
              have h : (p * g') • (P : E.toAffine.Point) = 0 := P.2.2
              rwa [smul_smul]⟩⟩
          map_zero' := Subtype.ext (by simp)
          map_add' := fun x y => Subtype.ext (by simp) }
      have hkerle : Nat.card f.ker ≤ Nat.card (T g') := by
        refine Nat.card_le_card_of_injective (fun P => (⟨P.1.1, ⟨P.1.2.1, ?_⟩⟩ : T g')) ?_
        · have h := P.2; rw [AddMonoidHom.mem_ker] at h; exact congrArg Subtype.val h
        · intro P Q h
          have h' := congrArg (fun x : T g' => (x : E.toAffine.Point)) h
          exact Subtype.ext (Subtype.ext h')
      have h1 := ih g' hlt hg' (fun r hr hrg' => hgK r hr (Dvd.dvd.mul_left hrg' p))
      have h2 := hprime p hp (hgK p hp (Dvd.intro g' rfl))
      calc Nat.card (T (p * g')) = Nat.card f.ker * Nat.card f.range := by
              rw [AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup f.ker,
                Nat.card_congr (QuotientAddGroup.quotientKerEquivRange f).toEquiv, Nat.mul_comm]
        _ ≤ Nat.card (T g') * Nat.card (T p) :=
              Nat.mul_le_mul hkerle (Nat.card_le_card_of_injective _ (AddSubgroup.subtype_injective f.range))
        _ ≤ g' * p := Nat.mul_le_mul h1 h2
        _ = p * g' := Nat.mul_comm _ _

  haveI : Fintype K := Fintype.ofFinite K
  apply isAddCyclic_of_card_nsmul_eq_zero_le
  intro n hn
  set g := Nat.gcd n (Nat.card K) with hgdef
  have hgpos : 0 < g := Nat.gcd_pos_of_pos_left _ hn
  have hgle : g ≤ n := Nat.le_of_dvd hn (Nat.gcd_dvd_left _ _)
  have hKg : ∀ a : K, n • a = 0 → g • (a : E.toAffine.Point) = 0 := by
    intro a ha
    have hbez : (g : ℤ) = n * Nat.gcdA n (Nat.card K) + (Nat.card K : ℕ) * Nat.gcdB n (Nat.card K) :=
      Nat.gcd_eq_gcd_ab n (Nat.card K)
    have h1 : n • (a : E.toAffine.Point) = 0 := by rw [← AddSubgroup.coe_nsmul, ha]; rfl
    have h2 : (Nat.card K) • (a : E.toAffine.Point) = 0 := by
      rw [← AddSubgroup.coe_nsmul, card_nsmul_eq_zero']; rfl
    have : (g : ℤ) • (a : E.toAffine.Point) = 0 := by
      rw [hbez, add_zsmul, mul_comm (n : ℤ), mul_comm ((Nat.card K : ℕ) : ℤ), mul_zsmul, mul_zsmul,
        natCast_zsmul, natCast_zsmul, h1, h2, zsmul_zero, zsmul_zero, add_zero]
    rwa [natCast_zsmul] at this
  have hinj : (Finset.univ.filter fun a : K => n • a = 0).card ≤ Nat.card (T g) := by
    rw [← Fintype.card_coe]
    rw [Fintype.card_eq_nat_card]
    refine Nat.card_le_card_of_injective
      (fun a => (⟨(a.1 : E.toAffine.Point), ⟨a.1.2, hKg a.1 (Finset.mem_filter.mp a.2).2⟩⟩ : T g)) ?_
    intro a b h
    have h' := congrArg (fun x : T g => (x : E.toAffine.Point)) h
    exact Subtype.ext (Subtype.ext h')
  exact hinj.trans ((hall g hgpos (fun p hp hpg => hpg.trans (Nat.gcd_dvd_right _ _))).trans hgle)

end Curve
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

section Dual

variable {κ : Type} [Field κ] [DecidableEq κ]

end Dual
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

section Step

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]

end Step
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

end Ws47.C0B1
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

set_option autoImplicit false

namespace Ws47
namespace BGlue

open WeierstrassCurve

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]

section Rational

variable (E₁ E₂ : WeierstrassCurve κ) [E₁.IsElliptic] [E₂.IsElliptic]

def ratHom : AddSubgroup (E₁.toAffine.Point →+ E₂.toAffine.Point) where
  carrier := rationalHomSet κ E₁ E₂
  zero_mem' := zero_mem_rationalHomSet κ E₁ E₂
  add_mem' ha hb := add_mem_rationalHomSet κ E₁ E₂ ha hb
  neg_mem' ha := neg_mem_rationalHomSet κ E₁ E₂ ha

theorem closure_rationalHomSet_eq :
    AddSubgroup.closure (rationalHomSet κ E₁ E₂) = ratHom E₁ E₂ :=
  le_antisymm ((AddSubgroup.closure_le (ratHom E₁ E₂)).mpr fun _ h => h) fun _ h => AddSubgroup.subset_closure h

theorem mem_closure_iff (ρ : E₁.toAffine.Point →+ E₂.toAffine.Point) :
    ρ ∈ AddSubgroup.closure (rationalHomSet κ E₁ E₂) ↔ ρ ∈ rationalHomSet κ E₁ E₂ := by
  rw [closure_rationalHomSet_eq]; rfl

end Rational
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

section Torsion

variable (q' : ℕ) [Fact q'.Prime] [CharP κ q']

theorem exists_coprime_nsmul_eq_zero (E : WeierstrassCurve κ) [E.IsElliptic]
    (hss : ∀ P : E.toAffine.Point, q' • P = 0 → P = 0) (k : ℕ) (hk : k ≠ 0) :
    ∃ m : ℕ, (m : κ) ≠ 0 ∧ m ∣ k ∧ ∀ P : E.toAffine.Point, k • P = 0 → m • P = 0 := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    by_cases hq : q' ∣ k
    · obtain ⟨k', rfl⟩ := hq
      have hk' : k' ≠ 0 := fun h => hk (by rw [h, mul_zero])
      have hlt : k' < q' * k' := lt_mul_left (Nat.pos_of_ne_zero hk') (Fact.out : q'.Prime).one_lt
      obtain ⟨m, hm, hmk, hP⟩ := ih k' hlt hk'
      refine ⟨m, hm, hmk.trans (Dvd.intro_left q' rfl), fun P hP0 => hP P ?_⟩
      apply hss
      rw [smul_smul]; exact hP0
    · refine ⟨k, ?_, dvd_rfl, fun P hP => hP⟩
      intro h; exact hq ((CharP.cast_eq_zero_iff κ q' k).mp h)

theorem eq_zero_of_nsmul_of_prime_nsmul {A : Type*} [AddCommGroup A] {m p : ℕ} (hp : p.Prime) (hpm : ¬ p ∣ m)
    {P : A} (hm : m • P = 0) (hpP : p • P = 0) : P = 0 := by
  have hcop : Nat.Coprime m p := (Nat.coprime_comm).mp ((Nat.Prime.coprime_iff_not_dvd hp).mpr hpm)
  have hbez : (1 : ℤ) = m * Nat.gcdA m p + p * Nat.gcdB m p := by
    have := Nat.gcd_eq_gcd_ab m p
    rw [Nat.Coprime.gcd_eq_one hcop] at this; exact_mod_cast this
  have hm' : (m : ℤ) • P = 0 := by rw [natCast_zsmul]; exact hm
  have hp' : (p : ℤ) • P = 0 := by rw [natCast_zsmul]; exact hpP
  calc P = (1 : ℤ) • P := (one_zsmul P).symm
    _ = 0 := by rw [hbez, add_zsmul, mul_comm (m : ℤ), mul_comm (p : ℤ), mul_zsmul, mul_zsmul, hm', hp', zsmul_zero,
          zsmul_zero, add_zero]

theorem nonempty_torsEquiv (E : WeierstrassCurve κ) [E.IsElliptic] (m : ℕ) [NeZero m] (hm : (m : κ) ≠ 0) :
    Nonempty (ZMod m × ZMod m ≃+ TorsRestrict.tors E.toAffine.Point m) := by
  obtain ⟨e⟩ := nonempty_torsionBy_addEquiv_zmod_prod_of_natCard_torsion_eq_sq (k := κ) (Ω := κ) E m hm
    (C0B1.natCard_torsion_eq_sq E m hm)
  refine ⟨e.trans ?_⟩
  exact
    { toFun := fun P => ⟨P.1, by
        have h := P.2; rw [Submodule.mem_torsionBy_iff] at h
        rw [TorsRestrict.mem_tors]; simpa [natCast_zsmul] using h⟩
      invFun := fun P => ⟨P.1, by
        rw [Submodule.mem_torsionBy_iff]
        have h := P.2; rw [TorsRestrict.mem_tors] at h
        simpa [natCast_zsmul] using h⟩
      left_inv := fun P => rfl
      right_inv := fun P => rfl
      map_add' := fun P Q => rfl }

end Torsion
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

section Frame

variable (q' : ℕ) [Fact q'.Prime] [CharP κ q'] [Algebra (ZMod q') κ] [Algebra.IsAlgebraic (ZMod q') κ]
  (X₀ W : WeierstrassCurve κ) [X₀.IsElliptic] [W.IsElliptic]

structure Frame (Hom N : AddSubgroup (W.toAffine.Point →+ X₀.toAffine.Point)) (n : ℕ) : Prop where
  hssW : ∀ P : W.toAffine.Point, q' • P = 0 → P = 0
  hHom : Hom = AddSubgroup.closure (rationalHomSet κ W X₀)
  hfg : Hom.FG
  hrk : Module.finrank ℤ ↥Hom = 4
  hNle : N ≤ Hom
  hNst : ∀ α ∈ rationalHomSet κ X₀ X₀, ∀ σ ∈ N, α.comp σ ∈ N
  hn : (n : κ) ≠ 0
  hNn : ∀ ρ ∈ Hom, (n : ℤ) • ρ ∈ N

variable {q' X₀ W}
variable {Hom N : AddSubgroup (W.toAffine.Point →+ X₀.toAffine.Point)} {n : ℕ}

namespace Frame

variable (H : Frame q' X₀ W Hom N n)
include H

theorem mem_Hom_iff (ρ : W.toAffine.Point →+ X₀.toAffine.Point) : ρ ∈ Hom ↔ ρ ∈ rationalHomSet κ W X₀ := by
  rw [H.hHom]; exact mem_closure_iff W X₀ ρ

theorem exists_ne_zero : ∃ ρ ∈ Hom, ρ ≠ 0 := by
  by_contra hcon
  push Not at hcon
  haveI : Subsingleton ↥Hom := ⟨fun a b => Subtype.ext ((hcon a.1 a.2).trans (hcon b.1 b.2).symm)⟩
  have : Module.finrank ℤ ↥Hom = 0 := Module.finrank_zero_of_subsingleton
  rw [H.hrk] at this; exact absurd this (by norm_num)

theorem hssX₀ : ∀ P : X₀.toAffine.Point, q' • P = 0 → P = 0 := by
  obtain ⟨ρ, hρ, hρ0⟩ := H.exists_ne_zero
  exact forall_smul_eq_zero_of_mem_rationalHomSet_of_forall_smul_eq_zero q' W H.hssW X₀ ρ
    ((H.mem_Hom_iff ρ).mp hρ) hρ0

theorem torsionFree (ρ : W.toAffine.Point →+ X₀.toAffine.Point) (hρ : ρ ∈ Hom) (k : ℕ) (hk : k ≠ 0)
    (hkρ : k • ρ = 0) : ρ = 0 := by
  by_contra hρ0
  have hsurj := surjective_of_mem_rationalHomSet κ ((H.mem_Hom_iff ρ).mp hρ) hρ0

  obtain ⟨m, hm, -, hmP⟩ := exists_coprime_nsmul_eq_zero q' X₀ H.hssX₀ k hk
  have hall : ∀ P : X₀.toAffine.Point, m • P = 0 := by
    intro P; obtain ⟨Q, rfl⟩ := hsurj P
    apply hmP; show (k • ρ) Q = 0; rw [hkρ]; rfl

  obtain ⟨ℓ, hℓgt, hℓp⟩ := Nat.exists_infinite_primes (m * q' + 1)
  have hℓm : ¬ ℓ ∣ m := by
    intro h
    have : ℓ ≤ m := Nat.le_of_dvd (Nat.pos_of_ne_zero fun h0 => hm (by rw [h0, Nat.cast_zero])) h
    have : m ≤ m * q' := Nat.le_mul_of_pos_right m (Fact.out : q'.Prime).pos
    omega
  have hℓq : ℓ ≠ q' := by
    intro h; subst h
    have : m * ℓ + 1 ≤ ℓ := hℓgt
    have : ℓ ≤ m * ℓ ∨ m = 0 := by
      rcases Nat.eq_zero_or_pos m with h0 | h0
      · exact Or.inr h0
      · exact Or.inl (Nat.le_mul_of_pos_left ℓ h0)
    rcases this with h | h
    · omega
    · exact hm (by rw [h, Nat.cast_zero])
  have hℓκ : (ℓ : κ) ≠ 0 := by
    intro h; exact hℓq ((Nat.prime_dvd_prime_iff_eq (Fact.out) hℓp).mp ((CharP.cast_eq_zero_iff κ q' ℓ).mp h)).symm
  have hcard := C0B1.natCard_torsion_eq_sq X₀ ℓ hℓκ
  haveI : Finite {P : X₀.toAffine.Point // ℓ • P = 0} := Nat.finite_of_card_ne_zero (by rw [hcard]; exact pow_ne_zero 2 hℓp.ne_zero)
  have hone : Nat.card {P : X₀.toAffine.Point // ℓ • P = 0} = 1 := by
    rw [Nat.card_eq_one_iff_exists]
    refine ⟨⟨0, by simp⟩, fun y => Subtype.ext ?_⟩
    exact eq_zero_of_nsmul_of_prime_nsmul hℓp hℓm (hall y.1) y.2
  rw [hcard] at hone
  have : 1 < ℓ ^ 2 := Nat.one_lt_pow two_ne_zero hℓp.one_lt
  omega

def HomS (H : Frame q' X₀ W Hom N n) : Submodule ℤ (W.toAffine.Point →+ X₀.toAffine.Point) :=
  AddSubgroup.toIntSubmodule Hom

theorem finite_HomS : Module.Finite ℤ ↥H.HomS := by
  rw [Module.Finite.iff_fg]
  show (AddSubgroup.toIntSubmodule Hom).FG
  first
    | (rw [Submodule.fg_iff_addSubgroup_fg, AddSubgroup.toIntSubmodule_toAddSubgroup]; exact H.hfg)
    | (obtain ⟨S, hS⟩ := H.hfg
       refine ⟨S, ?_⟩
       rw [Submodule.span_int_eq_addSubgroup_closure, hS]; rfl)

theorem noZeroSMulDivisors_HomS : NoZeroSMulDivisors ℤ ↥H.HomS := by
  refine ⟨fun {z ρ} h => ?_⟩
  by_cases hz : z = 0
  · exact Or.inl hz
  · right
    apply Subtype.ext
    have hρ : (ρ : W.toAffine.Point →+ X₀.toAffine.Point) ∈ Hom := ρ.2
    have h' : z • (ρ : W.toAffine.Point →+ X₀.toAffine.Point) = 0 := by
      have := congrArg Subtype.val h; simpa using this
    have habs : z.natAbs • (ρ : W.toAffine.Point →+ X₀.toAffine.Point) = 0 := by
      rcases Int.natAbs_eq z with hz' | hz'
      · rw [← natCast_zsmul, ← hz', h']
      · rw [← natCast_zsmul, show (z.natAbs : ℤ) = -z by omega, neg_zsmul, h', neg_zero]
    exact H.torsionFree ρ hρ z.natAbs (Int.natAbs_ne_zero.mpr hz) habs

theorem free_HomS : Module.Free ℤ ↥H.HomS := by
  haveI := H.finite_HomS
  haveI := H.noZeroSMulDivisors_HomS
  exact Module.free_of_finite_type_torsion_free'

theorem finrank_HomS : Module.finrank ℤ ↥H.HomS = 4 := by
  rw [← H.hrk]
  exact LinearEquiv.finrank_eq (AddEquiv.toIntLinearEquiv
    { toFun := fun x => ⟨x.1, x.2⟩
      invFun := fun x => ⟨x.1, x.2⟩
      left_inv := fun x => rfl
      right_inv := fun x => rfl
      map_add' := fun x y => rfl })

omit H in

theorem not_isAddCyclic_zmod_prod (p : ℕ) (hp : p.Prime) : ¬ IsAddCyclic (ZMod p × ZMod p) := by
  intro hc
  haveI : Fact p.Prime := ⟨hp⟩
  haveI : NeZero p := ⟨hp.ne_zero⟩
  have hexp : AddMonoid.exponent (ZMod p × ZMod p) = Nat.card (ZMod p × ZMod p) := @IsAddCyclic.exponent_eq_card _ _ hc
  rw [Nat.card_prod, Nat.card_zmod] at hexp
  have hdvd : AddMonoid.exponent (ZMod p × ZMod p) ∣ p := by
    apply AddMonoid.exponent_dvd_of_forall_nsmul_eq_zero
    intro g; ext <;> simp
  rw [hexp] at hdvd
  have : p * p ≤ p := Nat.le_of_dvd hp.pos hdvd
  nlinarith [hp.one_lt]

theorem not_forall_qprime_multiple : ¬ ∀ ρ ∈ N, ∃ σ ∈ Hom, ρ = (q' : ℤ) • σ := by
  intro hall
  have hp : q'.Prime := Fact.out

  have hdivq : ∀ ρ ∈ Hom, ∃ σ ∈ Hom, ρ = (q' : ℤ) • σ := by
    intro ρ hρ
    obtain ⟨σ₁, hσ₁, h1⟩ := hall _ (H.hNn ρ hρ)
    have hcop : Nat.Coprime n q' := by
      rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd hp]
      intro h; exact H.hn ((CharP.cast_eq_zero_iff κ q' n).mpr h)
    have hbez : (1 : ℤ) = n * Nat.gcdA n q' + q' * Nat.gcdB n q' := by
      have := Nat.gcd_eq_gcd_ab n q'
      rw [Nat.Coprime.gcd_eq_one hcop] at this; exact_mod_cast this
    refine ⟨Nat.gcdA n q' • σ₁ + Nat.gcdB n q' • ρ, Hom.add_mem (Hom.zsmul_mem hσ₁ _) (Hom.zsmul_mem hρ _), ?_⟩
    calc ρ = (1 : ℤ) • ρ := (one_zsmul ρ).symm
      _ = (Nat.gcdA n q') • ((n : ℤ) • ρ) + (q' : ℤ) • (Nat.gcdB n q' • ρ) := by
          rw [hbez, add_zsmul, mul_comm (n : ℤ), mul_zsmul, mul_zsmul]
      _ = (q' : ℤ) • (Nat.gcdA n q' • σ₁ + Nat.gcdB n q' • ρ) := by
          rw [h1, zsmul_add, smul_comm]

  haveI := H.free_HomS
  haveI := H.finite_HomS
  let b := Module.finBasisOfFinrankEq ℤ (↥H.HomS) H.finrank_HomS
  obtain ⟨σ, hσ, hbσ⟩ := hdivq (b 0).1 (b 0).2
  have hrepr : b.repr (b 0) 0 = (q' : ℤ) * b.repr ⟨σ, hσ⟩ 0 := by
    have : (b 0 : ↥H.HomS) = (q' : ℤ) • (⟨σ, hσ⟩ : ↥H.HomS) := Subtype.ext (by simpa using hbσ)
    conv_lhs => rw [this]
    rw [map_zsmul, Finsupp.smul_apply, smul_eq_mul]
  rw [Module.Basis.repr_self, Finsupp.single_eq_same] at hrepr
  have : (q' : ℤ) ∣ 1 := ⟨_, hrepr⟩
  have := Int.eq_one_of_dvd_one (by positivity) this
  have : q' = 1 := by exact_mod_cast this
  exact hp.one_lt.ne' this

end Frame
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

end Frame
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

end Ws47.BGlue
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

set_option autoImplicit false
open scoped Quaternion TensorProduct NumberField Pointwise
open QuaternionAlgebra CerednikDrinfeld

namespace Ws47
namespace DictCyc

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]

theorem exists_coprime_nsmul_eq_zero (q' : ℕ) [Fact q'.Prime] [CharP κ q'] (E : WeierstrassCurve κ) [E.IsElliptic]
    (hss : ∀ P : E.toAffine.Point, q' • P = 0 → P = 0) (k : ℕ) (hk : k ≠ 0) :
    ∃ m : ℕ, (m : κ) ≠ 0 ∧ ∀ P : E.toAffine.Point, k • P = 0 → m • P = 0 := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    by_cases hq : q' ∣ k
    · obtain ⟨k', rfl⟩ := hq
      have hk' : k' ≠ 0 := fun h => hk (by rw [h, mul_zero])
      have hlt : k' < q' * k' := lt_mul_left (Nat.pos_of_ne_zero hk') (Fact.out : q'.Prime).one_lt
      obtain ⟨m, hm, hP⟩ := ih k' hlt hk'
      refine ⟨m, hm, fun P hP0 => hP P ?_⟩
      apply hss
      rw [smul_smul]; exact hP0
    · refine ⟨k, ?_, fun P hP => hP⟩
      intro h; exact hq ((CharP.cast_eq_zero_iff κ q' k).mp h)

variable {a b : ℚ}

theorem mem_star_image_smul_iff (d : (ℍ[ℚ, a, b])ˣ) (J : Submodule ℤ ℍ[ℚ, a, b]) (w : ℍ[ℚ, a, b]) :
    w ∈ star '' ((d • J : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]) ↔
      ∃ z ∈ J, w = star ((d : ℍ[ℚ, a, b]) * z) := by
  constructor
  · rintro ⟨v, hv, rfl⟩
    rw [SetLike.mem_coe, Units.smul_def, Submodule.mem_smul_pointwise_iff_exists] at hv
    obtain ⟨j, hj, rfl⟩ := hv
    exact ⟨j, hj, by rw [smul_eq_mul]⟩
  · rintro ⟨z, hz, rfl⟩
    refine ⟨(d : ℍ[ℚ, a, b]) * z, ?_, rfl⟩
    rw [SetLike.mem_coe, Units.smul_def, Submodule.mem_smul_pointwise_iff_exists]
    exact ⟨z, hz, by rw [smul_eq_mul]⟩

theorem isAddCyclic_ker_of_forall_inv_smul_not_mem
    (q' : ℕ) [Fact q'.Prime] [CharP κ q'] [Algebra (ZMod q') κ] [Algebra.IsAlgebraic (ZMod q') κ]
    (X₁ : WeierstrassCurve κ) [X₁.IsElliptic] (hss : ∀ P : X₁.toAffine.Point, q' • P = 0 → P = 0)
    (Λ₁ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ₁ : IsMaximalOrder Λ₁)
    (θ₁ : ↥(WeierstrassCurve.rationalEndSubring κ X₁) →+* ℍ[ℚ, a, b])
    (hθ₁ : Function.Injective θ₁)
    (x : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (W : WeierstrassCurve κ) [W.IsElliptic] (χ : X₁.toAffine.Point →+ W.toAffine.Point)
    (hχ : χ ∈ WeierstrassCurve.rationalHomSet κ X₁ W) (hχ0 : χ ≠ 0) (d : (ℍ[ℚ, a, b])ˣ)
    (hK : θ₁ '' WeierstrassCurve.kernelIdealSet κ X₁ W χ =
      star '' ((d • Submodule.ofFiniteIdele Λ₁ x : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]))
    (g : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (W' : WeierstrassCurve κ) [W'.IsElliptic] (ψ : W.toAffine.Point →+ W'.toAffine.Point)
    (hψ : ψ ∈ WeierstrassCurve.rationalHomSet κ W W')
    (hKJ : θ₁ '' WeierstrassCurve.kernelIdealSet κ X₁ W' (ψ.comp χ) =
        star '' ((d • Submodule.ofFiniteIdele Λ₁ (x * g) : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]))
    (hprim : ∀ ℓ : ℕ, ℓ.Prime → ((ℓ : ℚ)⁻¹ • ((g : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
      (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ))) ∉ Submodule.finiteAdeleBox Λ₁) :
    IsAddCyclic ψ.ker := by
  classical
  have hΛo : IsOrder Λ₁ := hΛ₁.isOrder
  set I := Submodule.ofFiniteIdele Λ₁ x with hIdef
  set J := Submodule.ofFiniteIdele Λ₁ (x * g) with hJdef

  have hssW : ∀ P : W.toAffine.Point, q' • P = 0 → P = 0 :=
    WeierstrassCurve.forall_smul_eq_zero_of_mem_rationalHomSet_of_forall_smul_eq_zero q' X₁ hss W χ hχ hχ0

  have hJne : ∃ z ∈ J, z ≠ 0 := by
    obtain ⟨-, hspan⟩ := Submodule.fg_and_span_eq_top_ofFiniteIdele Λ₁ hΛo.fg hΛo.spanTop (x * g)
    by_contra hcon
    push Not at hcon
    have hbot : (J : Set ℍ[ℚ, a, b]) ⊆ {0} := fun z hz => hcon z hz
    have : Submodule.span ℚ (J : Set ℍ[ℚ, a, b]) ≤ Submodule.span ℚ {0} := Submodule.span_mono hbot
    rw [hspan, Submodule.span_zero_singleton, top_le_iff] at this
    have h1 : (1 : ℍ[ℚ, a, b]) ∈ (⊥ : Submodule ℚ ℍ[ℚ, a, b]) := by rw [this]; trivial
    exact one_ne_zero ((Submodule.mem_bot ℚ).mp h1)
  have hψ0 : ψ ≠ 0 := by
    intro h0
    obtain ⟨z, hz, hz0⟩ := hJne
    have hw : star ((d : ℍ[ℚ, a, b]) * z) ∈ θ₁ '' WeierstrassCurve.kernelIdealSet κ X₁ W' (ψ.comp χ) := by
      rw [hKJ, mem_star_image_smul_iff]; exact ⟨z, hz, rfl⟩
    obtain ⟨e, ⟨ρ', -, he⟩, hθe⟩ := hw
    have he0 : e = 0 := by
      apply Subtype.ext
      rw [he, h0]
      ext P
      show ρ' ((0 : W.toAffine.Point →+ W'.toAffine.Point) (χ P)) = ((0 : ↥(WeierstrassCurve.rationalEndSubring κ X₁)) : AddMonoid.End (X₁.baseChange κ).toAffine.Point) P
      rw [AddMonoidHom.zero_apply]; exact (map_zero ρ').trans rfl
    rw [he0, map_zero] at hθe
    have : (d : ℍ[ℚ, a, b]) * z = 0 := by rw [← star_star ((d : ℍ[ℚ, a, b]) * z), ← hθe, star_zero]
    exact hz0 ((Units.mul_right_eq_zero d).mp this)

  obtain ⟨m, hmκ, hmker⟩ : ∃ m : ℕ, (m : κ) ≠ 0 ∧ ∀ P : W.toAffine.Point, ψ P = 0 → m • P = 0 := by
    obtain ⟨σ, -, n₀, hn₀, hdual⟩ := WeierstrassCurve.exists_isDualPair_of_mem_rationalHomSet κ W W' hψ hψ0
    obtain ⟨m, hm, hP⟩ := exists_coprime_nsmul_eq_zero q' W hssW n₀.toNat (by omega)
    refine ⟨m, hm, fun P hP0 => hP P ?_⟩
    have h1 := hdual.comp_left P
    have h2 : σ (ψ P) = σ 0 := congrArg σ hP0
    have h3 : σ 0 = n₀ • P := h2.symm.trans h1
    rw [map_zero] at h3
    rw [← natCast_zsmul, Int.toNat_of_nonneg hn₀.le]; exact h3.symm
  have hm0 : m ≠ 0 := fun h => hmκ (by rw [h, Nat.cast_zero])
  have hcardT := C0B1.natCard_torsion_eq_sq W m hmκ
  haveI : Finite {P : W.toAffine.Point // m • P = 0} := Nat.finite_of_card_ne_zero (by rw [hcardT]; exact pow_ne_zero 2 hm0)
  haveI hfin : Finite ψ.ker :=
    Finite.of_injective (fun P : ψ.ker => (⟨P.1, hmker P.1 P.2⟩ : {P : W.toAffine.Point // m • P = 0}))
      (by
        intro P Q h
        have h' := congrArg (fun x : {P : W.toAffine.Point // m • P = 0} => x.1) h
        exact Subtype.ext h')
  have hkerdvd : Nat.card ψ.ker ∣ m ^ 2 := by
    rw [← hcardT]
    let T : AddSubgroup W.toAffine.Point :=
      { carrier := {P | m • P = 0}
        zero_mem' := by simp
        add_mem' := fun {x y} hx hy => by simp only [Set.mem_setOf_eq] at *; rw [nsmul_add, hx, hy, add_zero]
        neg_mem' := fun {x} hx => by simp only [Set.mem_setOf_eq] at *; rw [smul_neg, hx, neg_zero] }
    have hle : ψ.ker ≤ T := fun P hP => hmker P hP
    have : Nat.card T = Nat.card {P : W.toAffine.Point // m • P = 0} := Nat.card_congr (Equiv.refl _)
    rw [← this]; exact AddSubgroup.card_dvd_of_le hle

  have hstep : ∀ (p : ℕ) (β : W.toAffine.Point →+ W'.toAffine.Point), β ∈ WeierstrassCurve.rationalHomSet κ W W' →
      (∀ P, ψ P = (p : ℤ) • β P) → J ≤ ((p : ℕ) : ℤ) • I := by
    intro p β hβ hψβ z hz

    have hw : star ((d : ℍ[ℚ, a, b]) * z) ∈ θ₁ '' WeierstrassCurve.kernelIdealSet κ X₁ W' (ψ.comp χ) := by
      rw [hKJ, mem_star_image_smul_iff]; exact ⟨z, hz, rfl⟩
    obtain ⟨e, ⟨ρ', hρ', he⟩, hθe⟩ := hw

    have hρ'β : ρ'.comp β ∈ WeierstrassCurve.rationalHomSet κ W X₁ :=
      WeierstrassCurve.comp_mem_rationalHomSet κ W W' X₁ hβ hρ'
    have hmemE : ((ρ'.comp β).comp χ : AddMonoid.End (X₁.baseChange κ).toAffine.Point) ∈
        WeierstrassCurve.rationalEndSubring κ X₁ :=
      Subring.subset_closure (WeierstrassCurve.comp_mem_rationalHomSet κ X₁ W X₁ hχ hρ'β)
    set e' : ↥(WeierstrassCurve.rationalEndSubring κ X₁) := ⟨(ρ'.comp β).comp χ, hmemE⟩ with he'def
    have he'K : e' ∈ WeierstrassCurve.kernelIdealSet κ X₁ W χ := ⟨ρ'.comp β, hρ'β, rfl⟩
    have hθe' : θ₁ e' ∈ star '' ((d • I : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]) := by
      rw [← hK]; exact ⟨e', he'K, rfl⟩
    obtain ⟨z', hz', hθz'⟩ := (mem_star_image_smul_iff d I _).mp hθe'

    have hee' : e = p • e' := by
      apply Subtype.ext
      rw [he]
      show (ρ'.comp (ψ.comp χ) : AddMonoid.End (X₁.baseChange κ).toAffine.Point) = ((p • e' : ↥(WeierstrassCurve.rationalEndSubring κ X₁)) : AddMonoid.End _)
      rw [AddSubmonoidClass.coe_nsmul]
      ext P
      show ρ' (ψ (χ P)) = (p • ((ρ'.comp β).comp χ : AddMonoid.End (X₁.baseChange κ).toAffine.Point)) P
      rw [hψβ]
      refine (map_zsmul ρ' (p : ℤ) (β (χ P))).trans ?_
      rw [natCast_zsmul]
      rfl
    have : star ((d : ℍ[ℚ, a, b]) * z) = p • star ((d : ℍ[ℚ, a, b]) * z') := by
      rw [← hθe, hee', map_nsmul, hθz']
    have hz_eq : (d : ℍ[ℚ, a, b]) * z = (d : ℍ[ℚ, a, b]) * (p • z') := by
      rw [← star_star ((d : ℍ[ℚ, a, b]) * z), this, star_nsmul, star_star, mul_smul_comm]
    have hz_eq' : z = ((p : ℕ) : ℤ) • z' := by
      rw [natCast_zsmul]; exact (Units.mul_right_inj d).mp hz_eq
    rw [hz_eq']
    exact Submodule.smul_mem_pointwise_smul _ _ _ hz'

  apply C0B1.isAddCyclic_of_forall_not_torsion_le W ψ.ker
  · intro p hp hpd hpκ
    have hpm : p ∣ m := Nat.Prime.dvd_of_dvd_pow hp (hpd.trans hkerdvd)
    apply hmκ
    obtain ⟨c, hc⟩ := hpm
    rw [hc, Nat.cast_mul, hpκ, zero_mul]
  · intro p hp hpd hall
    have hpm : p ∣ m := Nat.Prime.dvd_of_dvd_pow hp (hpd.trans hkerdvd)
    have hpκ : (p : κ) ≠ 0 := by
      intro h; apply hmκ
      obtain ⟨c, hc⟩ := hpm
      rw [hc, Nat.cast_mul, h, zero_mul]
    haveI : NeZero p := ⟨hp.ne_zero⟩

    obtain ⟨β, hβ, hψβ⟩ := WeierstrassCurve.exists_mem_rationalHomSet_eq_smul_of_forall_smul_eq_zero κ W W' hpκ hψ
      (fun P hP => (AddMonoidHom.mem_ker).mp (hall P (by rw [← natCast_zsmul]; exact hP)))
    have hJI : J ≤ ((p : ℕ) : ℤ) • I := hstep p β hβ (fun P => hψβ P)
    exact hprim p hp ((IsOrder.ofFiniteIdele_mul_le_zsmul_ofFiniteIdele_iff_inv_smul_mem_finiteAdeleBox hΛo x g p).mp hJI)

end Ws47.DictCyc
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

set_option autoImplicit false
open scoped Quaternion TensorProduct NumberField Pointwise
open QuaternionAlgebra CerednikDrinfeld

namespace Ws47
namespace DictIdx

open WeierstrassCurve Ws47.BGlue

variable {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]
variable {a b : ℚ}

theorem exists_nat_smul_le (M L : Submodule ℤ ℍ[ℚ, a, b]) (hM : M.FG)
    (h : ∀ z ∈ M, ∃ n : ℕ, n ≠ 0 ∧ ((n : ℕ) : ℤ) • z ∈ L) :
    ∃ N : ℕ, N ≠ 0 ∧ ∀ z ∈ M, ((N : ℕ) : ℤ) • z ∈ L := by
  classical
  obtain ⟨S, hS⟩ := hM
  choose! n hn hnz using h
  refine ⟨∏ s ∈ S, n s, Finset.prod_ne_zero_iff.mpr (fun s hs => hn s (hS ▸ Submodule.subset_span hs)), ?_⟩
  intro z hz
  rw [← hS] at hz
  induction hz using Submodule.span_induction with
  | mem s hs =>
    obtain ⟨c, hc⟩ : n s ∣ ∏ t ∈ S, n t := Finset.dvd_prod_of_mem n hs
    rw [hc, Nat.cast_mul, mul_comm, mul_smul]
    exact L.smul_mem _ (hnz s (hS ▸ Submodule.subset_span hs))
  | zero => rw [smul_zero]; exact L.zero_mem
  | add u v _ _ hu hv => rw [smul_add]; exact L.add_mem hu hv
  | smul c u _ hu => rw [smul_comm]; exact L.smul_mem c hu

theorem eq_of_natCast_zsmul_eq {N : ℕ} (hN : N ≠ 0) {z w : ℍ[ℚ, a, b]}
    (h : ((N : ℕ) : ℤ) • z = ((N : ℕ) : ℤ) • w) : z = w := by
  have h' : ((N : ℕ) : ℚ) • z = ((N : ℕ) : ℚ) • w := by
    rw [← Int.cast_smul_eq_zsmul ℚ, ← Int.cast_smul_eq_zsmul ℚ] at h
    exact_mod_cast h
  exact smul_right_injective _ (by exact_mod_cast hN : ((N : ℕ) : ℚ) ≠ 0) h'

theorem finrank_eq_four_of_fg_of_span {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : IsOrder Λ)
    (M : Submodule ℤ ℍ[ℚ, a, b]) (hM : M.FG) (hspan : Submodule.span ℚ (M : Set ℍ[ℚ, a, b]) = ⊤) :
    Module.finrank ℤ ↥M = 4 := by
  haveI : Module.Finite ℤ ↥M := Module.Finite.iff_fg.mpr hM
  haveI : Module.Finite ℤ ↥Λ := Module.Finite.iff_fg.mpr hΛ.fg

  obtain ⟨N, hN, hNM⟩ := exists_nat_smul_le M Λ hM (fun z _ =>
    exists_natCast_smul_mem_of_mem_span (by rw [hΛ.spanTop]; trivial))
  obtain ⟨N', hN', hN'Λ⟩ := exists_nat_smul_le Λ M hΛ.fg (fun z _ =>
    exists_natCast_smul_mem_of_mem_span (Λ := M) (by rw [hspan]; trivial))

  let f : ↥M →ₗ[ℤ] ↥Λ :=
    { toFun := fun z => ⟨((N : ℕ) : ℤ) • z.1, hNM z.1 z.2⟩
      map_add' := fun z w => Subtype.ext (smul_add _ z.1 w.1)
      map_smul' := fun c z => Subtype.ext (smul_comm ((N : ℕ) : ℤ) c z.1) }
  have hf : Function.Injective f := by
    intro z w h
    have h' : ((N : ℕ) : ℤ) • z.1 = ((N : ℕ) : ℤ) • w.1 := congrArg Subtype.val h
    exact Subtype.ext (eq_of_natCast_zsmul_eq hN h')
  let g : ↥Λ →ₗ[ℤ] ↥M :=
    { toFun := fun z => ⟨((N' : ℕ) : ℤ) • z.1, hN'Λ z.1 z.2⟩
      map_add' := fun z w => Subtype.ext (smul_add _ z.1 w.1)
      map_smul' := fun c z => Subtype.ext (smul_comm ((N' : ℕ) : ℤ) c z.1) }
  have hg : Function.Injective g := by
    intro z w h
    have h' : ((N' : ℕ) : ℤ) • z.1 = ((N' : ℕ) : ℤ) • w.1 := congrArg Subtype.val h
    exact Subtype.ext (eq_of_natCast_zsmul_eq hN' h')
  have h1 := LinearMap.finrank_le_finrank_of_injective hf
  have h2 := LinearMap.finrank_le_finrank_of_injective hg
  rw [hΛ.finrank_eq_four] at h1 h2
  omega

section Realised

variable (q' : ℕ) [Fact q'.Prime] [CharP κ q'] [Algebra (ZMod q') κ] [Algebra.IsAlgebraic (ZMod q') κ]
  (X₁ : WeierstrassCurve κ) [X₁.IsElliptic]
  (Λ₁ : Submodule ℤ ℍ[ℚ, a, b]) (θ₁ : ↥(rationalEndSubring κ X₁) →+* ℍ[ℚ, a, b])
  (x : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
  (W : WeierstrassCurve κ) [W.IsElliptic] (χ : X₁.toAffine.Point →+ W.toAffine.Point) (d : (ℍ[ℚ, a, b])ˣ)
  (g : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
  (W' : WeierstrassCurve κ) [W'.IsElliptic] (ψ : W.toAffine.Point →+ W'.toAffine.Point)
  (ψ' : W'.toAffine.Point →+ W.toAffine.Point)

structure RFrame : Prop where
  hss : ∀ P : X₁.toAffine.Point, q' • P = 0 → P = 0
  hΛ₁ : IsMaximalOrder Λ₁
  hθ₁ : Function.Injective θ₁
  hθ₁Λ : Set.range θ₁ = (Λ₁ : Set ℍ[ℚ, a, b])
  hχ : χ ∈ rationalHomSet κ X₁ W
  hχ0 : χ ≠ 0
  hK : θ₁ '' kernelIdealSet κ X₁ W χ =
    star '' ((d • Submodule.ofFiniteIdele Λ₁ x : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b])
  hψ : ψ ∈ rationalHomSet κ W W'
  hψ' : ψ' ∈ rationalHomSet κ W' W
  hψd : ψ'.comp ψ = Nat.card ψ.ker • AddMonoidHom.id _ ∧ ψ.comp ψ' = Nat.card ψ.ker • AddMonoidHom.id _
  hKJ : θ₁ '' kernelIdealSet κ X₁ W' (ψ.comp χ) =
    star '' ((d • Submodule.ofFiniteIdele Λ₁ (x * g) : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b])

variable {q' X₁ Λ₁ θ₁ x W χ d g W' ψ ψ'}

namespace RFrame

variable (R : RFrame q' X₁ Λ₁ θ₁ x W χ d g W' ψ ψ')
include R

theorem hΛo : IsOrder Λ₁ := R.hΛ₁.isOrder

theorem hssW : ∀ P : W.toAffine.Point, q' • P = 0 → P = 0 :=
  forall_smul_eq_zero_of_mem_rationalHomSet_of_forall_smul_eq_zero q' X₁ R.hss W χ R.hχ R.hχ0

theorem χ_surjective : Function.Surjective χ := surjective_of_mem_rationalHomSet κ R.hχ R.hχ0

omit R in

theorem mem_star_image_smul_iff (J : Submodule ℤ ℍ[ℚ, a, b]) (w : ℍ[ℚ, a, b]) :
    w ∈ star '' ((d • J : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]) ↔
      ∃ z ∈ J, w = star ((d : ℍ[ℚ, a, b]) * z) := by
  constructor
  · rintro ⟨v, hv, rfl⟩
    rw [SetLike.mem_coe, Units.smul_def, Submodule.mem_smul_pointwise_iff_exists] at hv
    obtain ⟨j, hj, rfl⟩ := hv
    exact ⟨j, hj, by rw [smul_eq_mul]⟩
  · rintro ⟨z, hz, rfl⟩
    refine ⟨(d : ℍ[ℚ, a, b]) * z, ?_, rfl⟩
    rw [SetLike.mem_coe, Units.smul_def, Submodule.mem_smul_pointwise_iff_exists]
    exact ⟨z, hz, by rw [smul_eq_mul]⟩

omit R in
theorem comp_mem_End (hχ : χ ∈ rationalHomSet κ X₁ W) (ρ : W.toAffine.Point →+ X₁.toAffine.Point)
    (hρ : ρ ∈ rationalHomSet κ W X₁) :
    (ρ.comp χ : AddMonoid.End (X₁.baseChange κ).toAffine.Point) ∈ rationalEndSubring κ X₁ :=
  Subring.subset_closure (comp_mem_rationalHomSet κ X₁ W X₁ hχ hρ)

def compχ (R : RFrame q' X₁ Λ₁ θ₁ x W χ d g W' ψ ψ') :
    ↥(ratHom W X₁) →+ ↥(rationalEndSubring κ X₁) where
  toFun ρ := ⟨ρ.1.comp χ, comp_mem_End R.hχ ρ.1 ρ.2⟩
  map_zero' := Subtype.ext (by ext P; rfl)
  map_add' ρ σ := Subtype.ext (by ext P; rfl)

theorem compχ_mem_K (ρ : ↥(ratHom W X₁)) : R.compχ ρ ∈ kernelIdealSet κ X₁ W χ := ⟨ρ.1, ρ.2, rfl⟩

theorem compχ_injective : Function.Injective R.compχ := by
  intro ρ σ h
  have h' : ρ.1.comp χ = σ.1.comp χ := by
    have := congrArg Subtype.val h; exact this
  exact Subtype.ext (AddMonoidHom.cancel_right R.χ_surjective |>.mp h')

def Φ (R : RFrame q' X₁ Λ₁ θ₁ x W χ d g W' ψ ψ') : ↥(ratHom W X₁) →+ ℍ[ℚ, a, b] where
  toFun ρ := ((d⁻¹ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b]) * star (θ₁ (R.compχ ρ))
  map_zero' := by rw [map_zero, map_zero, star_zero, mul_zero]
  map_add' ρ σ := by rw [map_add, map_add, star_add, mul_add]

theorem Φ_apply (ρ : ↥(ratHom W X₁)) : R.Φ ρ = ((d⁻¹ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b]) * star (θ₁ (R.compχ ρ)) := rfl

theorem star_d_mul_Φ (ρ : ↥(ratHom W X₁)) : star ((d : ℍ[ℚ, a, b]) * R.Φ ρ) = θ₁ (R.compχ ρ) := by
  rw [Φ_apply, ← mul_assoc, Units.mul_inv, one_mul, star_star]

theorem Φ_injective : Function.Injective R.Φ := by
  intro ρ σ h
  have : θ₁ (R.compχ ρ) = θ₁ (R.compχ σ) := by rw [← star_d_mul_Φ, ← star_d_mul_Φ, h]
  exact R.compχ_injective (R.hθ₁ this)

theorem Φ_mem_I (ρ : ↥(ratHom W X₁)) : R.Φ ρ ∈ Submodule.ofFiniteIdele Λ₁ x := by
  have : θ₁ (R.compχ ρ) ∈ θ₁ '' kernelIdealSet κ X₁ W χ := ⟨_, R.compχ_mem_K ρ, rfl⟩
  rw [R.hK, mem_star_image_smul_iff] at this
  obtain ⟨z, hz, hθz⟩ := this
  have : (d : ℍ[ℚ, a, b]) * R.Φ ρ = (d : ℍ[ℚ, a, b]) * z := by
    rw [← star_star ((d : ℍ[ℚ, a, b]) * R.Φ ρ), star_d_mul_Φ, hθz, star_star]
  rw [(Units.mul_right_inj d).mp this]; exact hz

theorem exists_Φ_eq (z : ℍ[ℚ, a, b]) (hz : z ∈ Submodule.ofFiniteIdele Λ₁ x) : ∃ ρ, R.Φ ρ = z := by
  have : star ((d : ℍ[ℚ, a, b]) * z) ∈ θ₁ '' kernelIdealSet κ X₁ W χ := by
    rw [R.hK, mem_star_image_smul_iff]; exact ⟨z, hz, rfl⟩
  obtain ⟨e, ⟨ρ, hρ, he⟩, hθe⟩ := this
  refine ⟨⟨ρ, hρ⟩, ?_⟩
  have hce : R.compχ ⟨ρ, hρ⟩ = e := Subtype.ext he.symm
  apply (Units.mul_right_inj d).mp
  rw [← star_star ((d : ℍ[ℚ, a, b]) * R.Φ _), star_d_mul_Φ, hce, hθe, star_star]

theorem Φ_range : R.Φ.range = (Submodule.ofFiniteIdele Λ₁ x).toAddSubgroup := by
  ext z
  constructor
  · rintro ⟨ρ, rfl⟩; exact R.Φ_mem_I ρ
  · intro hz; obtain ⟨ρ, hρ⟩ := R.exists_Φ_eq z hz; exact ⟨ρ, hρ⟩

end RFrame
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

end Realised
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

section Realised2

variable {q' : ℕ} [Fact q'.Prime] [CharP κ q'] [Algebra (ZMod q') κ] [Algebra.IsAlgebraic (ZMod q') κ]
  {X₁ : WeierstrassCurve κ} [X₁.IsElliptic]
  {Λ₁ : Submodule ℤ ℍ[ℚ, a, b]} {θ₁ : ↥(rationalEndSubring κ X₁) →+* ℍ[ℚ, a, b]}
  {x : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ}
  {W : WeierstrassCurve κ} [W.IsElliptic] {χ : X₁.toAffine.Point →+ W.toAffine.Point} {d : (ℍ[ℚ, a, b])ˣ}
  {g : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ}
  {W' : WeierstrassCurve κ} [W'.IsElliptic] {ψ : W.toAffine.Point →+ W'.toAffine.Point}
  {ψ' : W'.toAffine.Point →+ W.toAffine.Point}

namespace RFrame

variable (R : RFrame q' X₁ Λ₁ θ₁ x W χ d g W' ψ ψ')
include R

def N (R : RFrame q' X₁ Λ₁ θ₁ x W χ d g W' ψ ψ') : AddSubgroup (W.toAffine.Point →+ X₁.toAffine.Point) where
  carrier := {ρ | ∃ ρ' ∈ rationalHomSet κ W' X₁, ρ = ρ'.comp ψ}
  zero_mem' := ⟨0, zero_mem_rationalHomSet κ W' X₁, by ext P; rfl⟩
  add_mem' := by
    rintro ρ σ ⟨ρ', hρ', rfl⟩ ⟨σ', hσ', rfl⟩
    exact ⟨ρ' + σ', add_mem_rationalHomSet κ W' X₁ hρ' hσ', by ext P; rfl⟩
  neg_mem' := by
    rintro ρ ⟨ρ', hρ', rfl⟩
    exact ⟨-ρ', neg_mem_rationalHomSet κ W' X₁ hρ', by ext P; rfl⟩

theorem N_le : R.N ≤ ratHom W X₁ := by
  rintro ρ ⟨ρ', hρ', rfl⟩
  exact comp_mem_rationalHomSet κ W W' X₁ R.hψ hρ'

theorem Φ_mem_J (ρ : ↥(ratHom W X₁)) (hρ : ρ.1 ∈ R.N) : R.Φ ρ ∈ Submodule.ofFiniteIdele Λ₁ (x * g) := by
  obtain ⟨ρ', hρ', hρρ'⟩ := hρ
  have hK' : R.compχ ρ ∈ kernelIdealSet κ X₁ W' (ψ.comp χ) := ⟨ρ', hρ', by rw [show (R.compχ ρ).1 = ρ.1.comp χ from rfl, hρρ']; rfl⟩
  have : θ₁ (R.compχ ρ) ∈ θ₁ '' kernelIdealSet κ X₁ W' (ψ.comp χ) := ⟨_, hK', rfl⟩
  rw [R.hKJ, mem_star_image_smul_iff (d := d)] at this
  obtain ⟨z, hz, hθz⟩ := this
  have : (d : ℍ[ℚ, a, b]) * R.Φ ρ = (d : ℍ[ℚ, a, b]) * z := by
    rw [← star_star ((d : ℍ[ℚ, a, b]) * R.Φ ρ), star_d_mul_Φ, hθz, star_star]
  rw [(Units.mul_right_inj d).mp this]; exact hz

theorem exists_Φ_eq_of_mem_J (z : ℍ[ℚ, a, b]) (hz : z ∈ Submodule.ofFiniteIdele Λ₁ (x * g)) :
    ∃ ρ : ↥(ratHom W X₁), ρ.1 ∈ R.N ∧ R.Φ ρ = z := by
  have : star ((d : ℍ[ℚ, a, b]) * z) ∈ θ₁ '' kernelIdealSet κ X₁ W' (ψ.comp χ) := by
    rw [R.hKJ, mem_star_image_smul_iff (d := d)]; exact ⟨z, hz, rfl⟩
  obtain ⟨e, ⟨ρ', hρ', he⟩, hθe⟩ := this
  have hmem : ρ'.comp ψ ∈ ratHom W X₁ := comp_mem_rationalHomSet κ W W' X₁ R.hψ hρ'
  refine ⟨⟨ρ'.comp ψ, hmem⟩, ⟨ρ', hρ', rfl⟩, ?_⟩
  have hce : R.compχ ⟨ρ'.comp ψ, hmem⟩ = e := Subtype.ext (by rw [he]; rfl)
  apply (Units.mul_right_inj d).mp
  rw [← star_star ((d : ℍ[ℚ, a, b]) * R.Φ _), star_d_mul_Φ, hce, hθe, star_star]

noncomputable def ΦEquiv (R : RFrame q' X₁ Λ₁ θ₁ x W χ d g W' ψ ψ') :
    ↥(ratHom W X₁) ≃+ ↥(Submodule.ofFiniteIdele Λ₁ x) :=
  (AddMonoidHom.ofInjective R.Φ_injective).trans (AddEquiv.addSubgroupCongr R.Φ_range)

theorem I_fg_span : (Submodule.ofFiniteIdele Λ₁ x).FG ∧
    Submodule.span ℚ ((Submodule.ofFiniteIdele Λ₁ x : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]) = ⊤ :=
  Submodule.fg_and_span_eq_top_ofFiniteIdele Λ₁ R.hΛo.fg R.hΛo.spanTop x

theorem hfg : (ratHom W X₁).FG := by
  rw [← AddGroup.fg_iff_addSubgroup_fg]
  haveI : Module.Finite ℤ ↥(Submodule.ofFiniteIdele Λ₁ x) := Module.Finite.iff_fg.mpr R.I_fg_span.1
  haveI : AddGroup.FG ↥(Submodule.ofFiniteIdele Λ₁ x) := Module.Finite.iff_addGroup_fg.mp inferInstance
  exact AddGroup.fg_of_surjective (f := R.ΦEquiv.symm.toAddMonoidHom) R.ΦEquiv.symm.surjective

theorem hrk : Module.finrank ℤ ↥(ratHom W X₁) = 4 := by
  rw [LinearEquiv.finrank_eq R.ΦEquiv.toIntLinearEquiv]
  exact finrank_eq_four_of_fg_of_span R.hΛo _ R.I_fg_span.1 R.I_fg_span.2

theorem J_ne : ∃ z ∈ Submodule.ofFiniteIdele Λ₁ (x * g), z ≠ 0 := by
  obtain ⟨-, hspan⟩ := Submodule.fg_and_span_eq_top_ofFiniteIdele Λ₁ R.hΛo.fg R.hΛo.spanTop (x * g)
  by_contra hcon
  push Not at hcon
  have hbot : ((Submodule.ofFiniteIdele Λ₁ (x * g) : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]) ⊆ {0} :=
    fun z hz => hcon z hz
  have : Submodule.span ℚ ((Submodule.ofFiniteIdele Λ₁ (x * g) : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]) ≤
      Submodule.span ℚ {0} := Submodule.span_mono hbot
  rw [hspan, Submodule.span_zero_singleton, top_le_iff] at this
  have h1 : (1 : ℍ[ℚ, a, b]) ∈ (⊥ : Submodule ℚ ℍ[ℚ, a, b]) := by rw [this]; trivial
  exact one_ne_zero ((Submodule.mem_bot ℚ).mp h1)

theorem ψ_ne_zero : ψ ≠ 0 := by
  intro h0
  obtain ⟨z, hz, hz0⟩ := R.J_ne
  obtain ⟨ρ, hρN, hρz⟩ := R.exists_Φ_eq_of_mem_J z hz
  obtain ⟨ρ', -, hρρ'⟩ := hρN
  have : ρ = 0 := by
    apply Subtype.ext; rw [hρρ', h0]; ext P
    show ρ' ((0 : W.toAffine.Point →+ W'.toAffine.Point) P) = 0
    rw [AddMonoidHom.zero_apply]; exact map_zero ρ'
  rw [this, map_zero] at hρz
  exact hz0 hρz.symm

theorem ker_facts : ∃ m : ℕ, (m : κ) ≠ 0 ∧ (∀ P : W.toAffine.Point, ψ P = 0 → m • P = 0) ∧
    Finite ψ.ker ∧ Nat.card ψ.ker ∣ m ^ 2 := by
  obtain ⟨σ, -, n₀, hn₀, hdual⟩ := exists_isDualPair_of_mem_rationalHomSet κ W W' R.hψ R.ψ_ne_zero
  obtain ⟨m, hm, -, hP⟩ := exists_coprime_nsmul_eq_zero q' W R.hssW n₀.toNat (by omega)
  have hmker : ∀ P : W.toAffine.Point, ψ P = 0 → m • P = 0 := by
    intro P hP0; apply hP
    have h1 := hdual.comp_left P
    have h2 : σ (ψ P) = σ 0 := congrArg σ hP0
    have h3 : σ 0 = n₀ • P := h2.symm.trans h1
    rw [map_zero] at h3
    rw [← natCast_zsmul, Int.toNat_of_nonneg hn₀.le]; exact h3.symm
  have hm0 : m ≠ 0 := fun h => hm (by rw [h, Nat.cast_zero])
  have hcardT := C0B1.natCard_torsion_eq_sq W m hm
  haveI : Finite {P : W.toAffine.Point // m • P = 0} := Nat.finite_of_card_ne_zero (by rw [hcardT]; exact pow_ne_zero 2 hm0)
  have hfin : Finite ψ.ker :=
    Finite.of_injective (fun P : ψ.ker => (⟨P.1, hmker P.1 P.2⟩ : {P : W.toAffine.Point // m • P = 0}))
      (by intro P Q h; have h' := congrArg (fun x : {P : W.toAffine.Point // m • P = 0} => x.1) h; exact Subtype.ext h')
  refine ⟨m, hm, hmker, hfin, ?_⟩
  rw [← hcardT]
  let T : AddSubgroup W.toAffine.Point :=
    { carrier := {P | m • P = 0}
      zero_mem' := by simp
      add_mem' := fun {x y} hx hy => by simp only [Set.mem_setOf_eq] at *; rw [nsmul_add, hx, hy, add_zero]
      neg_mem' := fun {x} hx => by simp only [Set.mem_setOf_eq] at *; rw [smul_neg, hx, neg_zero] }
  have hle : ψ.ker ≤ T := fun P hP => hmker P hP
  have : Nat.card T = Nat.card {P : W.toAffine.Point // m • P = 0} := Nat.card_congr (Equiv.refl _)
  rw [← this]; exact AddSubgroup.card_dvd_of_le hle

theorem n_cast_ne_zero : ((Nat.card ψ.ker : ℕ) : κ) ≠ 0 := by
  obtain ⟨m, hm, -, hfin, hdvd⟩ := R.ker_facts
  intro h
  have hp : q'.Prime := Fact.out
  have hq : q' ∣ Nat.card ψ.ker := (CharP.cast_eq_zero_iff κ q' _).mp h
  have : q' ∣ m := Nat.Prime.dvd_of_dvd_pow hp (hq.trans hdvd)
  apply hm
  obtain ⟨c, hc⟩ := this
  rw [hc, Nat.cast_mul, (CharP.cast_eq_zero_iff κ q' q').mpr dvd_rfl, zero_mul]

theorem hNst : ∀ α ∈ rationalHomSet κ X₁ X₁, ∀ σ ∈ R.N, α.comp σ ∈ R.N := by
  rintro α hα σ ⟨ρ', hρ', rfl⟩
  exact ⟨α.comp ρ', comp_mem_rationalHomSet κ W' X₁ X₁ hρ' hα, by ext P; rfl⟩

theorem hNn : ∀ ρ ∈ ratHom W X₁, ((Nat.card ψ.ker : ℕ) : ℤ) • ρ ∈ R.N := by
  intro ρ hρ
  refine ⟨ρ.comp ψ', comp_mem_rationalHomSet κ W' W X₁ R.hψ' hρ, ?_⟩
  ext P
  show (((Nat.card ψ.ker : ℕ) : ℤ) • ρ) P = ρ (ψ' (ψ P))
  have := congrArg (fun f : W.toAffine.Point →+ W.toAffine.Point => f P) R.hψd.1
  simp only [AddMonoidHom.comp_apply, AddMonoidHom.smul_apply, AddMonoidHom.id_apply] at this
  rw [this, map_nsmul, AddMonoidHom.zsmul_apply, natCast_zsmul]

theorem frame : Frame q' X₁ W (ratHom W X₁) R.N (Nat.card ψ.ker) :=
  ⟨R.hssW, (closure_rationalHomSet_eq W X₁).symm, R.hfg, R.hrk, R.N_le, R.hNst, R.n_cast_ne_zero, R.hNn⟩

theorem exists_eq_zsmul_of_le (ℓ : ℕ)
    (hJI : Submodule.ofFiniteIdele Λ₁ (x * g) ≤ ((ℓ : ℕ) : ℤ) • Submodule.ofFiniteIdele Λ₁ x)
    (σ : W'.toAffine.Point →+ X₁.toAffine.Point) (hσ : σ ∈ rationalHomSet κ W' X₁) :
    ∃ ρ ∈ ratHom W X₁, σ.comp ψ = ((ℓ : ℕ) : ℤ) • ρ := by
  have hmem : σ.comp ψ ∈ ratHom W X₁ := comp_mem_rationalHomSet κ W W' X₁ R.hψ hσ
  have hJ : R.Φ ⟨σ.comp ψ, hmem⟩ ∈ Submodule.ofFiniteIdele Λ₁ (x * g) := R.Φ_mem_J ⟨σ.comp ψ, hmem⟩ ⟨σ, hσ, rfl⟩
  have hI := hJI hJ
  rw [Submodule.mem_smul_pointwise_iff_exists] at hI
  obtain ⟨z', hz', hz'eq⟩ := hI
  obtain ⟨ρ₀, hρ₀⟩ := R.exists_Φ_eq z' hz'
  refine ⟨ρ₀.1, ρ₀.2, ?_⟩
  have : R.Φ ⟨σ.comp ψ, hmem⟩ = R.Φ (((ℓ : ℕ) : ℤ) • ρ₀) := by
    rw [map_zsmul, hρ₀, hz'eq]
  have h2 := R.Φ_injective this
  exact congrArg Subtype.val h2

theorem ψχ_ne_zero : ψ.comp χ ≠ 0 := by
  intro h
  apply R.ψ_ne_zero
  ext Q
  obtain ⟨P, rfl⟩ := R.χ_surjective Q
  have := congrArg (fun f : X₁.toAffine.Point →+ W'.toAffine.Point => f P) h
  exact this

theorem forall_inv_smul_not_mem_of_isAddCyclic (hcyc : IsAddCyclic ψ.ker) :
    ∀ ℓ : ℕ, ℓ.Prime → ((ℓ : ℚ)⁻¹ • ((g : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) :
      (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ))) ∉ Submodule.finiteAdeleBox Λ₁ := by
  intro ℓ hℓ hmem
  haveI : NeZero ℓ := ⟨hℓ.ne_zero⟩
  have hJI := (IsOrder.ofFiniteIdele_mul_le_zsmul_ofFiniteIdele_iff_inv_smul_mem_finiteAdeleBox R.hΛo x g ℓ).mpr hmem
  by_cases hℓq : ℓ = q'
  · subst hℓq
    apply R.frame.not_forall_qprime_multiple
    rintro ρ ⟨σ, hσ, rfl⟩
    obtain ⟨ρ₀, hρ₀, h⟩ := R.exists_eq_zsmul_of_le _ hJI σ hσ
    exact ⟨ρ₀, hρ₀, h⟩
  · have hℓκ : (ℓ : κ) ≠ 0 := by
      intro h
      exact hℓq ((Nat.prime_dvd_prime_iff_eq Fact.out hℓ).mp ((CharP.cast_eq_zero_iff κ q' ℓ).mp h)).symm

    have htors : ∀ P : W.toAffine.Point, ℓ • P = 0 → ψ P = 0 := by
      intro P hP
      by_contra hQ0
      obtain ⟨σ, hσ, hσQ⟩ := exists_mem_rationalHomSet_apply_ne_zero_of_prime_nsmul_eq_zero q' X₁ a b Λ₁ R.hΛo θ₁
        R.hθ₁ R.hθ₁Λ W' (ψ.comp χ) (comp_mem_rationalHomSet κ X₁ W W' R.hχ R.hψ) R.ψχ_ne_zero ℓ hℓ hℓq (ψ P)
        (by have h := map_nsmul ψ ℓ P; rw [hP, map_zero] at h; exact h.symm) hQ0
      obtain ⟨ρ, -, hσψ⟩ := R.exists_eq_zsmul_of_le ℓ hJI σ hσ
      apply hσQ
      have h1 : σ (ψ P) = ((ℓ : ℕ) : ℤ) • ρ P := congrArg (fun f : W.toAffine.Point →+ X₁.toAffine.Point => f P) hσψ
      have h2 : ρ (ℓ • P) = ℓ • ρ P := map_nsmul ρ ℓ P
      rw [hP, map_zero] at h2
      rw [h1, natCast_zsmul]; exact h2.symm
    obtain ⟨eW⟩ := nonempty_torsEquiv W ℓ hℓκ
    let ι : TorsRestrict.tors W.toAffine.Point ℓ →+ ↥ψ.ker :=
      { toFun := fun P => ⟨P.1, (AddMonoidHom.mem_ker).mpr (htors P.1 P.2)⟩
        map_zero' := rfl
        map_add' := fun P Q => rfl }
    have hι : Function.Injective ι := by
      intro P Q h
      have h' := congrArg (fun x : ↥ψ.ker => (x : W.toAffine.Point)) h
      exact Subtype.ext h'
    have hc1 : IsAddCyclic (TorsRestrict.tors W.toAffine.Point ℓ) := isAddCyclic_of_injective ι hι
    have hc2 : IsAddCyclic (ZMod ℓ × ZMod ℓ) := isAddCyclic_of_injective eW.toAddMonoidHom eW.injective
    exact Frame.not_isAddCyclic_zmod_prod ℓ hℓ hc2

end RFrame
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"
end Realised2
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

end Ws47.DictIdx
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"
p2m_reactivate "P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47 P2MW.S_CerednikDrinfeld_isAddCyclic_ker_iff_forall_inv_smul_not_mem_finiteAdeleBox_of_image_kernelIdealSet_comp_eq.Ws47.TorsRestrict"

open scoped Quaternion TensorProduct NumberField Pointwise in
open QuaternionAlgebra CerednikDrinfeld in

theorem solution
    {κ : Type} [Field κ] [IsAlgClosed κ] [DecidableEq κ]
    (q' : ℕ) [Fact q'.Prime] [CharP κ q'] [Algebra (ZMod q') κ] [Algebra.IsAlgebraic (ZMod q') κ]
    (X₁ : WeierstrassCurve κ) [X₁.IsElliptic] (hss : ∀ P : X₁.toAffine.Point, q' • P = 0 → P = 0)
    (a b : ℚ) (hdef : IsDefiniteRamifiedExactlyAt a b q')
    (Λ₁ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ₁ : IsMaximalOrder Λ₁)
    (θ₁ : ↥(WeierstrassCurve.rationalEndSubring κ X₁) →+* ℍ[ℚ, a, b])
    (hθ₁ : Function.Injective θ₁) (hθ₁Λ : Set.range θ₁ = (Λ₁ : Set ℍ[ℚ, a, b]))
    (x : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (W : WeierstrassCurve κ) [W.IsElliptic] (χ : X₁.toAffine.Point →+ W.toAffine.Point)
    (hχ : χ ∈ WeierstrassCurve.rationalHomSet κ X₁ W) (hχ0 : χ ≠ 0) (d : (ℍ[ℚ, a, b])ˣ)
    (hK : θ₁ '' WeierstrassCurve.kernelIdealSet κ X₁ W χ =
      star '' ((d • Submodule.ofFiniteIdele Λ₁ x : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]))
    (g : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ)
    (hg : ((g : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)) ∈ Submodule.finiteAdeleBox Λ₁)
    (W' : WeierstrassCurve κ) [W'.IsElliptic] (ψ : W.toAffine.Point →+ W'.toAffine.Point)
    (hψ : ψ ∈ WeierstrassCurve.rationalHomSet κ W W') (ψ' : W'.toAffine.Point →+ W.toAffine.Point)
    (hψ' : ψ' ∈ WeierstrassCurve.rationalHomSet κ W' W)
    (hψd : ψ'.comp ψ = Nat.card ψ.ker • AddMonoidHom.id _ ∧ ψ.comp ψ' = Nat.card ψ.ker • AddMonoidHom.id _)
    (hKJ : θ₁ '' WeierstrassCurve.kernelIdealSet κ X₁ W' (ψ.comp χ) =
        star '' ((d • Submodule.ofFiniteIdele Λ₁ (x * g) : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b])) :
    (IsAddCyclic ψ.ker ↔ ∀ ℓ : ℕ, ℓ.Prime → ((ℓ : ℚ)⁻¹ • ((g : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ)ˣ) : (ℍ[ℚ, a, b] ⊗[ℚ] IsDedekindDomain.FiniteAdeleRing (𝓞 ℚ) ℚ))) ∉ Submodule.finiteAdeleBox Λ₁) :=
  have R : Ws47.DictIdx.RFrame q' X₁ Λ₁ θ₁ x W χ d g W' ψ ψ' := ⟨hss, hΛ₁, hθ₁, hθ₁Λ, hχ, hχ0, hK, hψ, hψ', hψd, hKJ⟩
  ⟨R.forall_inv_smul_not_mem_of_isAddCyclic, fun hprim => Ws47.DictCyc.isAddCyclic_ker_of_forall_inv_smul_not_mem q' X₁ hss Λ₁ hΛ₁ θ₁ hθ₁ x W χ hχ hχ0 d hK g W' ψ hψ hKJ hprim⟩
