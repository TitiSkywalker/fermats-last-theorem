import Mathlib
import Definitions.Def_GaloisRep_Residual
import Definitions.Def_ModularCurve_CanonicalDivisorUniformizer
import Definitions.Def_ModularCurve_HeckeDifferential
import Definitions.Def_ModularCurve_QExpFrobeniusModL
import Definitions.Def_AlgebraicCurve_DifferentialPushPull
import Definitions.Def_AlgebraicCurve_RegularDifferentials
import Definitions.Def_EllipticCurve_FrobeniusTrace
import Definitions.Def_FLTPrelim_Modularity
import Definitions.Def_ModularCurve_FrobeniusModL
import Definitions.Def_ModularCurve_HeckeOperator
import Definitions.Def_ModularCurve_SupersingularModuli
import Definitions.Def_ModularCurve_X1
import Definitions.Def_ModularCurve_QExpCoeffSemilinearAut
import Theorems.Thm_AlgebraicCurve_Place_restrictAlong_eq_smul_of_forall_eq_inv_smul_pow
import Theorems.Thm_ModularCurve_exists_transcendental_finiteDimensional_qExpFunctionFieldC_of_isAlgClosed
import Theorems.Thm_AlgebraicCurve_isCurveOver_of_transcendental_of_perfectField
import Theorems.Thm_AlgebraicCurve_Place_kaehlerD_ne_zero_of_ord_eq_one
import Theorems.Thm_AlgebraicCurve_Place_ord_nonneg_of_D_eq_smul_D_of_ord_eq_one
namespace P2MW.S_ModularCurve_exists_frobeniusSemilinear_transport_kaehler_poleOrder_qExpFunctionFieldC
attribute [-instance] AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] WeierstrassCurve.reducePoint_zero WeierstrassCurve.Affine.Point.galoisRep_apply AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none

set_option autoImplicit false
set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

open scoped TensorProduct MatrixGroups

open KaehlerDifferential AlgebraicCurve

noncomputable section

namespace CartierLocalPen12

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem mem_of_ord_nonneg (v : Place K F) {f : F} (h : 0 ≤ v.ord f) : f ∈ v.toValuationSubring := by
  rcases eq_or_ne f 0 with rfl | hf
  · exact zero_mem _
  obtain ⟨π, hπ⟩ := IsDiscreteValuationRing.exists_irreducible v.toValuationSubring
  obtain ⟨u, hu⟩ := v.exists_unit_mul_zpow hf hπ
  rw [hu, show v.ord f = (((v.ord f).toNat : ℕ) : ℤ) from (Int.toNat_of_nonneg h).symm,
    zpow_natCast]
  exact mul_mem (u : v.toValuationSubring).2 (pow_mem (π : v.toValuationSubring).2 _)

theorem exists_coeff [IsCurveOver K F] {t : F} (hDt : D K F t ≠ 0) (ω : Ω[F⁄K]) : ∃ c : F, ω = c • D K F t := by
  obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' (D K F t) hDt).mp IsCurveOver.finrank_kaehler ω
  exact ⟨c, hc.symm⟩

end CartierLocalPen12

namespace SigmaTransportPen12

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

def Tw (σ : F →+* F) : Type _ := Ω[F⁄K]

variable (σ : F →+* F) (τ : K →+* K) (hστ : ∀ a : K, σ (algebraMap K F a) = algebraMap K F (τ a))

scoped instance : AddCommGroup (Tw (K := K) σ) := inferInstanceAs (AddCommGroup Ω[F⁄K])

def toTw : Ω[F⁄K] ≃+ Tw (K := K) σ := AddEquiv.refl _

scoped instance instModuleF : Module F (Tw (K := K) σ) := Module.compHom Ω[F⁄K] σ

scoped instance instModuleK : Module K (Tw (K := K) σ) := Module.compHom Ω[F⁄K] (σ.comp (algebraMap K F))

theorem smulF_def (f : F) (ω : Ω[F⁄K]) : (f • (toTw (K := K) σ ω) : Tw (K := K) σ) = toTw (K := K) σ (σ f • ω) := rfl

theorem smulK_def (a : K) (ω : Ω[F⁄K]) : (a • (toTw (K := K) σ ω) : Tw (K := K) σ) = toTw (K := K) σ (σ (algebraMap K F a) • ω) := rfl

scoped instance instTower : IsScalarTower K F (Tw (K := K) σ) :=
  ⟨fun a f ω => by
    change (toTw (K := K) σ) (σ (a • f) • (toTw (K := K) σ).symm ω) =
      (toTw (K := K) σ) (σ (algebraMap K F a) • (toTw (K := K) σ).symm ((toTw (K := K) σ) (σ f • (toTw (K := K) σ).symm ω)))
    rw [Algebra.smul_def, map_mul, mul_smul]
    rfl⟩

def twistD (hστ : ∀ a : K, σ (algebraMap K F a) = algebraMap K F (τ a)) : Derivation K F (Tw (K := K) σ) where
  toFun f := toTw (K := K) σ (D K F (σ f))
  map_add' f g := by rw [map_add, map_add, map_add]
  map_smul' a f := by
    rw [RingHom.id_apply, smulK_def, Algebra.smul_def, map_mul, Derivation.leibniz, hστ,
      Derivation.map_algebraMap, smul_zero, add_zero]
  map_one_eq_zero' := by
    show toTw (K := K) σ (D K F (σ 1)) = 0
    rw [map_one, Derivation.map_one_eq_zero]
    rfl
  leibniz' f g := by
    show toTw (K := K) σ (D K F (σ (f * g))) =
      f • toTw (K := K) σ (D K F (σ g)) + g • toTw (K := K) σ (D K F (σ f))
    rw [map_mul, Derivation.leibniz, smulF_def, smulF_def, ← map_add]

def transport : Ω[F⁄K] →+ Ω[F⁄K] :=
  ((toTw (K := K) σ).symm.toAddMonoidHom).comp ((twistD σ τ hστ).liftKaehlerDifferential).toAddMonoidHom

theorem transport_D (f : F) : transport σ τ hστ (D K F f) = D K F (σ f) := by
  show (toTw (K := K) σ).symm ((twistD σ τ hστ).liftKaehlerDifferential (D K F f)) = _
  rw [Derivation.liftKaehlerDifferential_comp_D]
  rfl

theorem transport_smul (f : F) (ω : Ω[F⁄K]) : transport σ τ hστ (f • ω) = σ f • transport σ τ hστ ω := by
  show (toTw (K := K) σ).symm ((twistD σ τ hστ).liftKaehlerDifferential (f • ω)) = _
  rw [LinearMap.map_smul]
  rfl

theorem transport_smul_D (f g : F) : transport σ τ hστ (f • D K F g) = σ f • D K F (σ g) := by
  rw [transport_smul, transport_D]

theorem transport_algebraMap_smul (a : K) (ω : Ω[F⁄K]) :
    transport σ τ hστ (a • ω) = τ a • transport σ τ hστ ω := by
  rw [← algebraMap_smul F a ω, transport_smul, hστ, algebraMap_smul]

end SigmaTransportPen12
p2m_reactivate "P2MW.S_ModularCurve_exists_frobeniusSemilinear_transport_kaehler_poleOrder_qExpFunctionFieldC.SigmaTransportPen12"

namespace SigmaTransportPen12

open ModularCurve

section Theta

variable (K : Type*) [Field K] (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField K]
  (Γ : Subgroup SL(2, ℤ))

def σF (K : Type*) [Field K] (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField K]
    (Γ : Subgroup SL(2, ℤ)) : ↥(qExpFunctionFieldC K Γ) →+* ↥(qExpFunctionFieldC K Γ) :=
  MulSemiringAction.toRingHom (AlgebraicCurve.SemilinearAut K ↥(qExpFunctionFieldC K Γ)) ↥(qExpFunctionFieldC K Γ) (qExpArithFrobC p K Γ)

theorem σF_apply (x : ↥(qExpFunctionFieldC K Γ)) : σF K p Γ x = qExpArithFrobC p K Γ • x := by
  rfl

theorem coe_σF (x : ↥(qExpFunctionFieldC K Γ)) :
    ((σF K p Γ x : ↥(qExpFunctionFieldC K Γ)) : LaurentSeries K) = coeffMap (frobenius K p) (x : LaurentSeries K) := by
  rw [σF_apply]; exact coe_qExpArithFrobC_smul p K Γ x

theorem σF_algebraMap (a : K) : σF K p Γ (algebraMap K _ a) = algebraMap K _ (frobenius K p a) := by
  rw [σF_apply, AlgebraicCurve.SemilinearAut.smul_def, AlgebraicCurve.SemilinearAut.commutes, baseAut_qExpArithFrobC_apply, frobenius_def]

def sigmaΩ (K : Type*) [Field K] (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField K]
    (Γ : Subgroup SL(2, ℤ)) : Ω[↥(qExpFunctionFieldC K Γ)⁄K] →+ Ω[↥(qExpFunctionFieldC K Γ)⁄K] :=
  transport (σF K p Γ) (frobenius K p) (σF_algebraMap K p Γ)

theorem qEuler_coeffMap (τ : K →+* K) (s : LaurentSeries K) :
    qEuler K (coeffMap τ s) = coeffMap τ (qEuler K s) := by
  ext n
  rw [qEuler_coeff, coeffMap_coeff, coeffMap_coeff, qEuler_coeff, map_mul, map_intCast]

theorem diffQExp_sigmaΩ (ω : Ω[↥(qExpFunctionFieldC K Γ)⁄K]) :
    diffQExp (qExpFunctionFieldC K Γ) (sigmaΩ K p Γ ω) = coeffMap (frobenius K p) (diffQExp (qExpFunctionFieldC K Γ) ω) := by

  have key : ∀ ω ∈ Submodule.span (↥(qExpFunctionFieldC K Γ)) (Set.range (D K ↥(qExpFunctionFieldC K Γ))),
      diffQExp (qExpFunctionFieldC K Γ) (sigmaΩ K p Γ ω) = coeffMap (frobenius K p) (diffQExp (qExpFunctionFieldC K Γ) ω) := by
    intro ω hω
    induction hω using Submodule.span_induction with
    | mem ω h =>
      obtain ⟨g, rfl⟩ := h
      show diffQExp _ (transport _ _ _ (D K _ g)) = _
      rw [transport_D, diffQExp_D, diffQExp_D, coe_σF, qEuler_coeffMap]
    | zero => simp
    | add ω η _ _ hω hη => rw [map_add, map_add, map_add, map_add, hω, hη]
    | smul f ω _ hω =>
      have hω' : diffQExp (qExpFunctionFieldC K Γ) (transport (σF K p Γ) (frobenius K p) (σF_algebraMap K p Γ) ω) =
          coeffMap (frobenius K p) (diffQExp (qExpFunctionFieldC K Γ) ω) := hω
      show diffQExp _ (transport _ _ _ (f • ω)) = _
      rw [transport_smul, map_smul, map_smul]
      change ((σF K p Γ f : ↥(qExpFunctionFieldC K Γ)) : LaurentSeries K) * diffQExp _ (transport (σF K p Γ) (frobenius K p) (σF_algebraMap K p Γ) ω) =
        coeffMap (frobenius K p) (((f : ↥(qExpFunctionFieldC K Γ)) : LaurentSeries K) * diffQExp _ ω)
      rw [map_mul, ← coe_σF, hω']
  exact key ω (by rw [KaehlerDifferential.span_range_derivation]; exact Submodule.mem_top)

theorem coeff_diffQExp_sigmaΩ (ω : Ω[↥(qExpFunctionFieldC K Γ)⁄K]) (n : ℤ) :
    (diffQExp (qExpFunctionFieldC K Γ) (sigmaΩ K p Γ ω)).coeff n = ((diffQExp (qExpFunctionFieldC K Γ) ω).coeff n) ^ p := by
  rw [diffQExp_sigmaΩ, coeffMap_coeff, frobenius_def]

theorem sigmaΩ_algebraMap_smul (a : K) (ω : Ω[↥(qExpFunctionFieldC K Γ)⁄K]) :
    sigmaΩ K p Γ (a • ω) = (a ^ p) • sigmaΩ K p Γ ω := by
  show transport _ _ _ (a • ω) = _
  rw [transport_algebraMap_smul, frobenius_def]
  rfl

end Theta
p2m_reactivate "P2MW.S_ModularCurve_exists_frobeniusSemilinear_transport_kaehler_poleOrder_qExpFunctionFieldC.SigmaTransportPen12"

end SigmaTransportPen12
p2m_reactivate "P2MW.S_ModularCurve_exists_frobeniusSemilinear_transport_kaehler_poleOrder_qExpFunctionFieldC.SigmaTransportPen12"

namespace SigmaTransportPen12
open ModularCurve AlgebraicCurve HahnSeries

section FrobPlace
variable (K : Type*) [Field K] (p : ℕ) [Fact p.Prime] [CharP K p]

omit [CharP K p] in
theorem qExpand_coeffMap {K' : Type*} [Field K'] (τ : K →+* K') (s : LaurentSeries K) :
    qExpand K' p (coeffMap τ s) = coeffMap τ (qExpand K p s) := by
  ext k
  by_cases hk : (p : ℤ) ∣ k
  · obtain ⟨m, rfl⟩ := hk
    rw [qExpand_coeff_mul, coeffMap_coeff, coeffMap_coeff, qExpand_coeff_mul]
  · rw [qExpand_coeff_of_not_dvd p _ hk, coeffMap_coeff, qExpand_coeff_of_not_dvd p _ hk, map_zero]

variable [PerfectField K]

theorem qExpand_eq_coeffMap_symm_pow (s : LaurentSeries K) :
    qExpand K p s = (coeffMap ((frobeniusEquiv K p).symm : K →+* K) s) ^ p := by
  rw [pow_char_eq_coeffMap_frobenius_qExpand p, qExpand_coeffMap, coeffMap_coeffMap]
  have h : (frobenius K p).comp ((frobeniusEquiv K p).symm : K →+* K) = RingHom.id K :=
    RingHom.ext fun a => (frobeniusEquiv K p).apply_symm_apply a
  rw [h]
  ext k
  rw [coeffMap_coeff, RingHom.id_apply]

variable (Γ : Subgroup SL(2, ℤ))

theorem qExpFrobeniusModL_eq_inv_smul_pow (f : qExpFunctionFieldC K Γ) :
    qExpFrobeniusModL K Γ p f = ((qExpArithFrobC p K Γ)⁻¹ • f) ^ p := by
  apply Subtype.ext
  rw [coe_qExpFrobeniusModL, SubmonoidClass.coe_pow, SemilinearAut.inv_smul_def]
  exact qExpand_eq_coeffMap_symm_pow K p (f : LaurentSeries K)

theorem frob_eq_smul (w : Place K (qExpFunctionFieldC K Γ)) :
    qExpFrobeniusPlaceModL K Γ p w = qExpArithFrobC p K Γ • w :=
  Place.restrictAlong_eq_smul_of_forall_eq_inv_smul_pow p (Fact.out : p.Prime).ne_zero
    (qExpArithFrobC p K Γ) (qExpFrobeniusModL K Γ p) (qExpFrobeniusModL_isIntegral K Γ p)
    (qExpFrobeniusModL_eq_inv_smul_pow K p Γ) w

omit [Fact p.Prime] [CharP K p] [PerfectField K] in
theorem smul_mem_smul {F : Type*} [Field F] [Algebra K F] (g : SemilinearAut K F) (v : Place K F)
    {x : F} (hx : x ∈ v.toValuationSubring) : g • x ∈ (g • v).toValuationSubring := by
  rw [SemilinearAut.smul_toValuationSubring]
  exact ValuationSubring.smul_mem_pointwise_smul g x v.toValuationSubring hx

end FrobPlace
p2m_reactivate "P2MW.S_ModularCurve_exists_frobeniusSemilinear_transport_kaehler_poleOrder_qExpFunctionFieldC.SigmaTransportPen12"
end SigmaTransportPen12
p2m_reactivate "P2MW.S_ModularCurve_exists_frobeniusSemilinear_transport_kaehler_poleOrder_qExpFunctionFieldC.SigmaTransportPen12"

end
p2m_reactivate "P2MW.S_ModularCurve_exists_frobeniusSemilinear_transport_kaehler_poleOrder_qExpFunctionFieldC.SigmaTransportPen12"

theorem solution
    (K : Type*) [Field K] [IsAlgClosed K] (p : ℕ) [Fact p.Prime] [CharP K p]
    (Γ : Subgroup SL(2, ℤ)) [Γ.FiniteIndex] (hT : ModularGroup.T ∈ Γ) :
    ∃ σΩ : Ω[↥(ModularCurve.qExpFunctionFieldC K Γ)⁄K] →+ Ω[↥(ModularCurve.qExpFunctionFieldC K Γ)⁄K],
      (∀ (a : K) (ω : Ω[↥(ModularCurve.qExpFunctionFieldC K Γ)⁄K]), σΩ (a • ω) = (a ^ p) • σΩ ω) ∧
      (∀ (ω : Ω[↥(ModularCurve.qExpFunctionFieldC K Γ)⁄K]) (n : ℤ),
        (ModularCurve.diffQExp (ModularCurve.qExpFunctionFieldC K Γ) (σΩ ω)).coeff n = ((ModularCurve.diffQExp (ModularCurve.qExpFunctionFieldC K Γ) ω).coeff n) ^ p) ∧
      (∀ (v : AlgebraicCurve.Place K ↥(ModularCurve.qExpFunctionFieldC K Γ)) (ω : Ω[↥(ModularCurve.qExpFunctionFieldC K Γ)⁄K]) (n : ℕ) (f : ↥(ModularCurve.qExpFunctionFieldC K Γ)),
        ω = f • v.dCoord → v.uniformizer ^ n * f ∈ v.toValuationSubring →
          ∃ g : ↥(ModularCurve.qExpFunctionFieldC K Γ), σΩ ω = g • (ModularCurve.qExpFrobeniusPlaceModL K Γ p v).dCoord ∧
            (ModularCurve.qExpFrobeniusPlaceModL K Γ p v).uniformizer ^ n * g ∈ (ModularCurve.qExpFrobeniusPlaceModL K Γ p v).toValuationSubring) := by
  classical
  have hp : p.Prime := Fact.out
  haveI : PerfectField K := IsAlgClosed.perfectField K
  obtain ⟨x, -, htr, hfd⟩ := ModularCurve.exists_transcendental_finiteDimensional_qExpFunctionFieldC_of_isAlgClosed K Γ hT
  haveI : AlgebraicCurve.IsCurveOver K ↥(ModularCurve.qExpFunctionFieldC K Γ) := AlgebraicCurve.isCurveOver_of_transcendental_of_perfectField htr hfd
  haveI := hfd
  haveI : Algebra.IsAlgebraic (IntermediateField.adjoin K ({x} : Set ↥(ModularCurve.qExpFunctionFieldC K Γ))) ↥(ModularCurve.qExpFunctionFieldC K Γ) := Algebra.IsAlgebraic.of_finite _ _
  refine ⟨SigmaTransportPen12.sigmaΩ K p Γ, SigmaTransportPen12.sigmaΩ_algebraMap_smul K p Γ,
    SigmaTransportPen12.coeff_diffQExp_sigmaΩ K p Γ, ?_⟩
  intro v ω

  set g := ModularCurve.qExpArithFrobC p K Γ with hgdef
  have hw : ModularCurve.qExpFrobeniusPlaceModL K Γ p v = g • v := SigmaTransportPen12.frob_eq_smul K p Γ v
  rw [hw]
  set w := g • v with hwdef

  set t := v.uniformizer with htdef
  set t' := w.uniformizer with ht'def
  have ht : v.ord t = 1 := v.ord_uniformizer
  have ht' : w.ord t' = 1 := w.ord_uniformizer
  have ht0 : t ≠ 0 := v.uniformizer_ne_zero
  have ht'0 : t' ≠ 0 := w.uniformizer_ne_zero
  have hdc : v.dCoord = D K ↥(ModularCurve.qExpFunctionFieldC K Γ) t := v.dCoord_eq
  have hdc' : w.dCoord = D K ↥(ModularCurve.qExpFunctionFieldC K Γ) t' := w.dCoord_eq
  have hDt' : D K ↥(ModularCurve.qExpFunctionFieldC K Γ) t' ≠ 0 := AlgebraicCurve.Place.kaehlerD_ne_zero_of_ord_eq_one x w ht'
  have ht'mem : t' ∈ w.toValuationSubring := CartierLocalPen12.mem_of_ord_nonneg w (by rw [ht']; exact zero_le_one)

  have hσΩ : ∀ f h : ↥(ModularCurve.qExpFunctionFieldC K Γ), SigmaTransportPen12.sigmaΩ K p Γ (f • D K ↥(ModularCurve.qExpFunctionFieldC K Γ) h) = (g • f) • D K ↥(ModularCurve.qExpFunctionFieldC K Γ) (g • h) := by
    intro f h
    show SigmaTransportPen12.transport _ _ _ (f • D K _ h) = _
    rw [SigmaTransportPen12.transport_smul_D, SigmaTransportPen12.σF_apply, SigmaTransportPen12.σF_apply]

  have hgt0 : g • t ≠ 0 := by
    intro h0; apply ht0
    have := congrArg (fun y => g⁻¹ • y) h0
    simpa using this
  have hσt_ord : w.ord (g • t) = 1 := by rw [hwdef, AlgebraicCurve.SemilinearAut.ord_smul]; exact ht
  set u : ↥(ModularCurve.qExpFunctionFieldC K Γ) := (g • t) * t'⁻¹ with hudef
  have hu0 : u ≠ 0 := mul_ne_zero hgt0 (inv_ne_zero ht'0)
  have hu_ord : w.ord u = 0 := by rw [hudef, w.ord_mul hgt0 (inv_ne_zero ht'0), w.ord_inv, hσt_ord, ht']; ring
  have hu_mem : u ∈ w.toValuationSubring := CartierLocalPen12.mem_of_ord_nonneg w (by rw [hu_ord])
  have huinv_mem : u⁻¹ ∈ w.toValuationSubring := CartierLocalPen12.mem_of_ord_nonneg w (by rw [w.ord_inv, hu_ord, neg_zero])
  have hgt : g • t = u * t' := by rw [hudef, mul_assoc, inv_mul_cancel₀ ht'0, mul_one]

  obtain ⟨u', hu'⟩ := CartierLocalPen12.exists_coeff hDt' (D K ↥(ModularCurve.qExpFunctionFieldC K Γ) u)
  have hu'_ord : 0 ≤ w.ord u' :=
    AlgebraicCurve.Place.ord_nonneg_of_D_eq_smul_D_of_ord_eq_one x w ht' (by rw [hu_ord]) hu'
  have hu'_mem : u' ∈ w.toValuationSubring := CartierLocalPen12.mem_of_ord_nonneg w hu'_ord
  set c : ↥(ModularCurve.qExpFunctionFieldC K Γ) := u + t' * u' with hcdef
  have hDgt : D K ↥(ModularCurve.qExpFunctionFieldC K Γ) (g • t) = c • D K ↥(ModularCurve.qExpFunctionFieldC K Γ) t' := by
    rw [hgt, Derivation.leibniz, hu', smul_smul, ← add_smul, hcdef, add_comm, mul_comm t' u']
  have hc_mem : c ∈ w.toValuationSubring := add_mem hu_mem (mul_mem ht'mem hu'_mem)

  have hmaster : ∀ f : ↥(ModularCurve.qExpFunctionFieldC K Γ), SigmaTransportPen12.sigmaΩ K p Γ (f • v.dCoord) = ((g • f) * c) • w.dCoord := by
    intro f
    rw [hdc, hσΩ, hDgt, smul_smul, hdc']
  intro n f hωf hfn
  refine ⟨(g • f) * c, by rw [hωf]; exact hmaster f, ?_⟩

  have e : t' ^ n * ((g • f) * c) = (u⁻¹) ^ n * (g • (t ^ n * f)) * c := by
    rw [smul_mul', smul_pow', hgt, mul_pow, inv_pow]
    field_simp
    try ring
  rw [e]
  exact mul_mem (mul_mem (pow_mem huinv_mem n) (SigmaTransportPen12.smul_mem_smul K g v hfn)) hc_mem
