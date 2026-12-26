module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_GaloisRep
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_ModularRep
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_EllipticCurve_FrobeniusTrace
public import Definitions.Def_GaloisRep_ModThreeCyclotomic
public import Definitions.Def_GaloisRep_Residual
public import Theorems.Thm_FrobeniusDensity_statement
public import Theorems.Thm_GaloisRep_exists_conj_of_charpoly_frobenius_eq_of_absolutelyIrreducible
public import Theorems.Thm_WeierstrassCurve_galoisTrace_frobenius_eq_apOfModel
public import Theorems.Thm_WeierstrassCurve_apply_eq_pow_det_galoisRep_of_pow_eq_one
public import Theorems.Thm_WeierstrassCurve_card_torsionBy_eq_sq_of_isAlgClosed
public import Theorems.Thm_WeierstrassCurve_galoisRepModuleEnd_factorsThroughFiniteLevel
public import Theorems.Thm_ValuationSubring_exists_isFrobeniusAt_of_liesOverPrime
public import Theorems.Thm_WeierstrassCurve_galoisRep_inertia_unipotent_of_isSemistableModel
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_natCard_inertia_map_coprime_of_isSemistableModel
attribute [-instance] FrobeniusDensity.liesOver_ratBelow AlgebraicClosure.Rat.isGalois WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly WeierstrassCurve.Affine.CoordinateRing.moduleFinite WeierstrassCurve.Affine.instDecidableEqFunctionField WeierstrassCurve.Affine.CoordinateRing.isIntegral
attribute [-simp] ResidualGaloisRep.Equiv.mk.sizeOf_spec ResidualGaloisRep.Equiv.mk.injEq FrobeniusEndo.linePencil_apply compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two WeierstrassCurve.Universal.halveX_zero WeierstrassCurve.Universal.specialize_X_one WeierstrassCurve.Universal.coeff_halve WeierstrassCurve.Universal.specialize_X_two
attribute [-simp] WeierstrassCurve.Universal.halveCoeff_zero WeierstrassCurve.Universal.specialize_X_four WeierstrassCurve.Universal.coeff_halveX WeierstrassCurve.Universal.specialize_X_three WeierstrassCurve.Universal.specialize_X_zero WeierstrassCurve.Affine.mem_fibSet WeierstrassCurve.Affine.pointHom_mk_C_C WeierstrassCurve.Affine.Point.yc_some WeierstrassCurve.Affine.Point.xc_some WeierstrassCurve.Affine.pointPull_algebraMap WeierstrassCurve.Affine.pointHom_mk_C_X WeierstrassCurve.Affine.pointHom_mk_Y WeierstrassCurve.Affine.placeOf_asIdeal

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
open scoped MatrixGroups Matrix

namespace TameE4

end TameE4

namespace TameBridge

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
local notation "Qb" => AlgebraicClosure ℚ

scoped instance fact_prime_three : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩

section Setup

variable (W : WeierstrassCurve ℤ)

theorem isElliptic_map (hΔ : W.Δ ≠ 0) : (W.map (Int.castRingHom ℚ)).IsElliptic := by
  rw [WeierstrassCurve.isElliptic_iff, WeierstrassCurve.map_Δ, isUnit_iff_ne_zero]
  simpa using hΔ

theorem isElliptic_baseChange (hΔ : W.Δ ≠ 0) :
    ((W.map (Int.castRingHom ℚ)).baseChange Qb).IsElliptic :=
  haveI := isElliptic_map W hΔ
  inferInstanceAs (((W.map (Int.castRingHom ℚ)).map (algebraMap ℚ Qb)).IsElliptic)

abbrev V : Type := Submodule.torsionBy ℤ ((W.map (Int.castRingHom ℚ))⁄Qb).Point (3 : ℕ)

noncomputable abbrev r : Γℚ →* Module.End (ZMod 3) (V W) :=
  galoisRepModuleEnd (K := Qb) ℚ (W.map (Int.castRingHom ℚ)) 3

theorem card_V (hΔ : W.Δ ≠ 0) : Nat.card (V W) = 3 ^ 2 := by
  haveI := isElliptic_baseChange W hΔ
  exact WeierstrassCurve.card_torsionBy_eq_sq_of_isAlgClosed
    ((W.map (Int.castRingHom ℚ)).baseChange Qb) (n := 3) (by norm_num) (by norm_num)

theorem finite_V (hΔ : W.Δ ≠ 0) : Finite (V W) :=
  Nat.finite_of_card_ne_zero (by rw [card_V W hΔ]; norm_num)

theorem moduleFinite_V (hΔ : W.Δ ≠ 0) : Module.Finite (ZMod 3) (V W) :=
  haveI := finite_V W hΔ
  Module.Finite.of_finite

theorem finrank_V (hΔ : W.Δ ≠ 0) : Module.finrank (ZMod 3) (V W) = 2 := by
  haveI := moduleFinite_V W hΔ
  have h := Module.natCard_eq_pow_finrank (K := ZMod 3) (V := V W)
  rw [card_V W hΔ, Nat.card_zmod] at h
  exact (Nat.pow_right_injective (by norm_num : 2 ≤ 3) h).symm

noncomputable def basisV (hΔ : W.Δ ≠ 0) : Module.Basis (Fin 2) (ZMod 3) (V W) :=
  haveI := moduleFinite_V W hΔ
  Module.finBasisOfFinrankEq (ZMod 3) (V W) (finrank_V W hΔ)

noncomputable def rho (hΔ : W.Δ ≠ 0) : Γℚ →* GL (Fin 2) (ZMod 3) :=
  (Units.map (LinearMap.toMatrixAlgEquiv (basisV W hΔ) :
      Module.End (ZMod 3) (V W) →* Matrix (Fin 2) (Fin 2) (ZMod 3))).comp (r W).toHomUnits

theorem rho_coe (hΔ : W.Δ ≠ 0) (σ : Γℚ) :
    ((rho W hΔ σ : GL (Fin 2) (ZMod 3)) : Matrix (Fin 2) (Fin 2) (ZMod 3))
      = LinearMap.toMatrix (basisV W hΔ) (basisV W hΔ) (r W σ) := rfl

end Setup

open scoped Pointwise

section Clauses

variable (W : WeierstrassCurve ℤ)

theorem rho_eq_one_of_r_eq_one (hΔ : W.Δ ≠ 0) {σ : Γℚ} (h : r W σ = 1) : rho W hΔ σ = 1 := by
  apply Units.ext
  rw [rho_coe, h]
  exact LinearMap.toMatrix_id (basisV W hΔ)

theorem det_r_eq (hΔ : W.Δ ≠ 0) (σ : Γℚ) :
    (LinearMap.det (r W σ) : ZMod 3) = ((modThreeCyclotomicChar σ : (ZMod 3)ˣ) : ZMod 3) := by
  haveI := isElliptic_map W hΔ
  rw [modThreeCyclotomicChar_apply]
  apply modularCyclotomicCharacter.unique
  intro t ht
  have ht3 : ((t : Qbˣ) : Qb) ^ 3 = 1 := by
    have h := (mem_rootsOfUnity' 3 t).mp ht
    exact h
  have key := WeierstrassCurve.apply_eq_pow_det_galoisRep_of_pow_eq_one (K := Qb)
    (W.map (Int.castRingHom ℚ)) Nat.prime_three (by norm_num) σ (t : Qb) ht3
  have hlin : (DistribSMul.toAddMonoidHom (V W) σ).toZModLinearMap 3 = r W σ :=
    LinearMap.ext fun _ => rfl
  rw [hlin] at key
  exact key

theorem det_rho (hΔ : W.Δ ≠ 0) (σ : Γℚ) :
    Matrix.GeneralLinearGroup.det (rho W hΔ σ) = modThreeCyclotomicChar σ := by
  apply Units.ext
  rw [Matrix.GeneralLinearGroup.val_det_apply, rho_coe, LinearMap.det_toMatrix]
  exact det_r_eq W hΔ σ

theorem trace_rho (hΔ : W.Δ ≠ 0) {ℓ : ℕ} (hℓ : ℓ.Prime) (hgood : W.IsGoodPrimeFor ℓ)
    (hℓ3 : ℓ ≠ 3) (A : ValuationSubring Qb) (hA : A.LiesOverPrime ℓ) (σ : Γℚ)
    (hσ : A.IsFrobeniusAt σ ℓ) :
    ((rho W hΔ σ : GL (Fin 2) (ZMod 3)) : Matrix (Fin 2) (Fin 2) (ZMod 3)).trace
      = (W.apOfModel ℓ : ZMod 3) := by
  rw [rho_coe, ← LinearMap.trace_eq_matrix_trace]
  exact WeierstrassCurve.galoisTrace_frobenius_eq_apOfModel W 3 ℓ Nat.prime_three hℓ hℓ3 hgood
    A hA σ hσ

end Clauses

section More

variable (W : WeierstrassCurve ℤ)

theorem factorsThroughFiniteLevel_r (hΔ : W.Δ ≠ 0) : GaloisFactorsThroughFiniteLevel (r W) := by
  haveI := isElliptic_map W hΔ
  exact WeierstrassCurve.galoisRepModuleEnd_factorsThroughFiniteLevel (W.map (Int.castRingHom ℚ)) 3

end More

section Identification

variable (W : WeierstrassCurve ℤ)

theorem factorsThroughFiniteLevel_of_continuous (ρ : Γℚ →* GL (Fin 2) (ZMod 3)) (hρ : Continuous ρ) :
    GaloisFactorsThroughFiniteLevel ρ := by
  have hopen : IsOpen ((ρ.ker : Subgroup Γℚ) : Set Γℚ) := by
    have hset : ((ρ.ker : Subgroup Γℚ) : Set Γℚ) = ρ ⁻¹' {1} := by
      ext σ
      simp [MonoidHom.mem_ker]
    rw [hset]
    exact (isOpen_discrete ({1} : Set (GL (Fin 2) (ZMod 3)))).preimage hρ
  obtain ⟨E, hE, hsub⟩ :=
    (krullTopology_mem_nhds_one_iff ℚ (AlgebraicClosure ℚ) _).mp (hopen.mem_nhds ρ.ker.one_mem)
  refine ⟨E, hE, fun σ hσ => ?_⟩
  have hmem : σ ∈ E.fixingSubgroup := (IntermediateField.mem_fixingSubgroup_iff E σ).mpr hσ
  exact (MonoidHom.mem_ker).mp (hsub hmem)

theorem factorsThroughFiniteLevel_rho (hΔ : W.Δ ≠ 0) : GaloisFactorsThroughFiniteLevel (rho W hΔ) := by
  obtain ⟨L, hL, h1⟩ := factorsThroughFiniteLevel_r W hΔ
  exact ⟨L, hL, fun σ hσ => rho_eq_one_of_r_eq_one W hΔ (h1 σ hσ)⟩

theorem absIrred_of_surjective (ρ : Γℚ →* GL (Fin 2) (ZMod 3)) (hs : Function.Surjective ρ)
    (u : Fin 2 → AlgebraicClosure (ZMod 3)) (hu : u ≠ 0) :
    ∃ σ : Γℚ, Matrix.mulVec ((ρ σ).val.map (algebraMap (ZMod 3) (AlgebraicClosure (ZMod 3)))) u ∉
      (AlgebraicClosure (ZMod 3)) ∙ u := by
  classical
  by_contra hall
  push Not at hall

  let U₁ : GL (Fin 2) (ZMod 3) :=
    ⟨!![1, 1; 0, 1], !![1, -1; 0, 1], by simp [Matrix.one_fin_two],
      by simp [Matrix.one_fin_two]⟩
  let U₂ : GL (Fin 2) (ZMod 3) :=
    ⟨!![1, 0; 1, 1], !![1, 0; -1, 1], by simp [Matrix.one_fin_two],
      by simp [Matrix.one_fin_two]⟩
  obtain ⟨σ₁, h₁⟩ := hs U₁
  obtain ⟨σ₂, h₂⟩ := hs U₂
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp (hall σ₁)
  obtain ⟨b, hb⟩ := Submodule.mem_span_singleton.mp (hall σ₂)
  rw [h₁] at ha
  rw [h₂] at hb
  have ha0 := congr_fun ha 0
  have ha1 := congr_fun ha 1
  have hb0 := congr_fun hb 0
  have hb1 := congr_fun hb 1
  simp [U₁, U₂, Matrix.mulVec, Fin.sum_univ_two, Matrix.map_apply] at ha0 ha1 hb0 hb1

  have hu1 : u 1 = 0 := by
    by_contra h
    have ha' : a = 1 := by
      have := ha1
      field_simp at this
      linear_combination this
    rw [ha', one_mul] at ha0
    exact h (by linear_combination -ha0)
  have hu0 : u 0 = 0 := by
    rw [hu1] at hb1
    linear_combination -hb1
  exact hu (funext fun i => by fin_cases i <;> simp [hu0, hu1])

def badPrimes : Finset ℕ := (3 * W.Δ.natAbs).primeFactors

theorem not_mem_badPrimes (hΔ : W.Δ ≠ 0) {ℓ : ℕ} (hℓ : ℓ.Prime) (h : ℓ ∉ badPrimes W) :
    ℓ ≠ 3 ∧ W.IsGoodPrimeFor ℓ := by
  have h3Δ : 3 * W.Δ.natAbs ≠ 0 := mul_ne_zero (by norm_num) (Int.natAbs_ne_zero.mpr hΔ)
  have hndvd : ¬ ℓ ∣ 3 * W.Δ.natAbs := fun hd => h (Nat.mem_primeFactors.mpr ⟨hℓ, hd, h3Δ⟩)
  refine ⟨?_, ?_⟩
  · rintro rfl
    exact hndvd (dvd_mul_right 3 _)
  · show ¬ ((ℓ : ℤ) ∣ W.Δ)
    intro hd
    exact hndvd (Dvd.dvd.mul_left (Int.natCast_dvd.mp hd) 3)

theorem charpoly_eq (hΔ : W.Δ ≠ 0) (ρ : Γℚ →* GL (Fin 2) (ZMod 3))
    (hdet : ∀ σ : Γℚ, Matrix.GeneralLinearGroup.det (ρ σ) = modThreeCyclotomicChar σ)
    (htr : ∀ ℓ : ℕ, ℓ.Prime → W.IsGoodPrimeFor ℓ → ℓ ≠ 3 →
      ∀ A : ValuationSubring (AlgebraicClosure ℚ), A.LiesOverPrime ℓ →
        ∀ σ : Γℚ, A.IsFrobeniusAt σ ℓ →
          ((ρ σ : GL (Fin 2) (ZMod 3)) : Matrix (Fin 2) (Fin 2) (ZMod 3)).trace = (W.apOfModel ℓ : ZMod 3))
    (ℓ : ℕ) (hℓ : ℓ.Prime) (hS : ℓ ∉ badPrimes W) (A : ValuationSubring (AlgebraicClosure ℚ)) (τ : Γℚ)
    (hA : A.LiesOverPrime ℓ) (hτ : A.IsFrobeniusAt τ ℓ) :
    (ρ τ).val.charpoly = (rho W hΔ τ).val.charpoly := by
  obtain ⟨hℓ3, hgood⟩ := not_mem_badPrimes W hΔ hℓ hS
  have htr1 : (ρ τ).val.trace = (W.apOfModel ℓ : ZMod 3) := htr ℓ hℓ hgood hℓ3 A hA τ hτ
  have htr2 : (rho W hΔ τ).val.trace = (W.apOfModel ℓ : ZMod 3) :=
    trace_rho W hΔ hℓ hgood hℓ3 A hA τ hτ
  have hdet1 : (ρ τ).val.det = ((modThreeCyclotomicChar τ : (ZMod 3)ˣ) : ZMod 3) := by
    rw [← Matrix.GeneralLinearGroup.val_det_apply, hdet τ]
  have hdet2 : (rho W hΔ τ).val.det = ((modThreeCyclotomicChar τ : (ZMod 3)ˣ) : ZMod 3) := by
    rw [← Matrix.GeneralLinearGroup.val_det_apply, det_rho W hΔ τ]
  rw [Matrix.charpoly_fin_two, Matrix.charpoly_fin_two, htr1, htr2, hdet1, hdet2]

theorem exists_conj (hΔ : W.Δ ≠ 0) (ρ : Γℚ →* GL (Fin 2) (ZMod 3)) (hρ : Continuous ρ)
    (hs : Function.Surjective ρ)
    (hdet : ∀ σ : Γℚ, Matrix.GeneralLinearGroup.det (ρ σ) = modThreeCyclotomicChar σ)
    (htr : ∀ ℓ : ℕ, ℓ.Prime → W.IsGoodPrimeFor ℓ → ℓ ≠ 3 →
      ∀ A : ValuationSubring (AlgebraicClosure ℚ), A.LiesOverPrime ℓ →
        ∀ σ : Γℚ, A.IsFrobeniusAt σ ℓ →
          ((ρ σ : GL (Fin 2) (ZMod 3)) : Matrix (Fin 2) (Fin 2) (ZMod 3)).trace = (W.apOfModel ℓ : ZMod 3)) :
    ∃ g : GL (Fin 2) (ZMod 3), ∀ σ : Γℚ, (rho W hΔ σ).val = g.val * (ρ σ).val * (g⁻¹).val :=
  GaloisRep.exists_conj_of_charpoly_frobenius_eq_of_absolutelyIrreducible
    (fun M _ _ _ => FrobeniusDensity.statement M) ρ (rho W hΔ)
    (factorsThroughFiniteLevel_of_continuous ρ hρ) (factorsThroughFiniteLevel_rho W hΔ)
    (absIrred_of_surjective ρ hs) (badPrimes W)
    (fun ℓ hℓ hS A τ hA hτ => charpoly_eq W hΔ ρ hdet htr ℓ hℓ hS A τ hA hτ)

end Identification

section Conjugation

theorem natCard_map_eq_of_conj {Γ : Type*} [Group Γ] {n : Type*} [DecidableEq n] [Fintype n]
    {R : Type*} [CommRing R] (f f' : Γ →* GL n R) (g : GL n R)
    (h : ∀ σ : Γ, (f' σ).val = g.val * (f σ).val * (g⁻¹).val) (I : Subgroup Γ) :
    Nat.card (I.map f') = Nat.card (I.map f) := by
  have hf' : f' = (MulAut.conj g).toMonoidHom.comp f := by
    refine MonoidHom.ext fun σ => Units.ext ?_
    simp only [MonoidHom.coe_comp, Function.comp_apply, MulAut.conj_apply,
      Units.val_mul]
    exact h σ
  rw [hf', ← Subgroup.map_map]
  exact Nat.card_congr
    ((I.map f).equivMapOfInjective (MulAut.conj g).toMonoidHom (MulAut.conj g).injective).toEquiv.symm

end Conjugation

section Tame

variable (W : WeierstrassCurve ℤ)

theorem pow_three_eq_one_of_unipotent {E : Type*} [Ring E] [Algebra (ZMod 3) E] (u : E)
    (h : (u - 1) * (u - 1) = 0) : u ^ 3 = 1 := by
  have h3 : (3 : E) = 0 := by
    have h := map_ofNat (algebraMap (ZMod 3) E) 3
    rw [show (OfNat.ofNat 3 : ZMod 3) = 0 by decide, _root_.map_zero] at h
    exact h.symm
  have key : u ^ 3 - 1 = (u - 1) * ((u - 1) * (u - 1)) + 3 * (u * (u - 1)) := by noncomm_ring
  rw [h, h3, mul_zero, zero_mul, add_zero, sub_eq_zero] at key
  exact key

theorem rho_pow_three_eq_one (hΔ : W.Δ ≠ 0) (hW : W.IsSemistableModel) {q : ℕ} (hq : q.Prime) (hq3 : q ≠ 3)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime q)
    (σ : Γℚ) (hσ : σ ∈ A.inertiaSubgroupIn ℚ) : (rho W hΔ σ) ^ 3 = 1 := by
  have hunip := WeierstrassCurve.galoisRep_inertia_unipotent_of_isSemistableModel W 3 hΔ hW (card_V W hΔ)
    (factorsThroughFiniteLevel_r W hΔ) hq hq3 A hA σ hσ
  have h1 : r W (σ ^ 3) = 1 := by
    rw [map_pow]
    exact pow_three_eq_one_of_unipotent (r W σ) hunip
  rw [← map_pow]
  exact rho_eq_one_of_r_eq_one W hΔ h1

theorem natCard_map_rho_coprime (hΔ : W.Δ ≠ 0) (hW : W.IsSemistableModel) {q : ℕ} (hq : q.Prime) (hq3 : q ≠ 3)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime q) :
    (Nat.card ((A.inertiaSubgroupIn ℚ).map (rho W hΔ))).Coprime q := by
  classical
  rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd hq]
  intro hdvd
  haveI : Fact q.Prime := ⟨hq⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := ↥((A.inertiaSubgroupIn ℚ).map (rho W hΔ))) q hdvd

  obtain ⟨σ, hσ, hσx⟩ := Subgroup.mem_map.1 x.2
  have hx3 : x ^ 3 = 1 := by
    apply Subtype.ext
    rw [SubmonoidClass.coe_pow, ← hσx, OneMemClass.coe_one]
    exact rho_pow_three_eq_one W hΔ hW hq hq3 A hA σ hσ
  have hq3dvd : q ∣ 3 := by
    rw [← hx]
    exact orderOf_dvd_of_pow_eq_one hx3
  exact hq3 ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_three).1 hq3dvd)

end Tame

theorem tame (W : WeierstrassCurve ℤ) (hΔ : W.Δ ≠ 0) (hW : W.IsSemistableModel)
    (ρ : Γℚ →* GL (Fin 2) (ZMod 3)) (hρ : Continuous ρ) (hsurj : Function.Surjective ρ)
    (hdet : ∀ σ : Γℚ, Matrix.GeneralLinearGroup.det (ρ σ) = modThreeCyclotomicChar σ)
    (htr : ∀ ℓ : ℕ, ℓ.Prime → W.IsGoodPrimeFor ℓ → ℓ ≠ 3 →
      ∀ A : ValuationSubring (AlgebraicClosure ℚ), A.LiesOverPrime ℓ →
        ∀ σ : Γℚ, A.IsFrobeniusAt σ ℓ →
          ((ρ σ : GL (Fin 2) (ZMod 3)) : Matrix (Fin 2) (Fin 2) (ZMod 3)).trace
            = (W.apOfModel ℓ : ZMod 3)) :
    ∀ q : ℕ, q.Prime → q ≠ 3 →
      ∀ A : ValuationSubring (AlgebraicClosure ℚ), A.LiesOverPrime q →
        (Nat.card ((A.inertiaSubgroupIn ℚ).map ρ)).Coprime q := by
  intro q hq hq3 A hA
  obtain ⟨g, hg⟩ := exists_conj W hΔ ρ hρ hsurj hdet htr
  rw [← natCard_map_eq_of_conj ρ (rho W hΔ) g hg (A.inertiaSubgroupIn ℚ)]
  exact natCard_map_rho_coprime W hΔ hW hq hq3 A hA

end TameBridge
p2m_reactivate "P2MW.S_WeierstrassCurve_natCard_inertia_map_coprime_of_isSemistableModel.TameBridge"

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

theorem solution
    (W : WeierstrassCurve ℤ) (hΔ : W.Δ ≠ 0) (hW : W.IsSemistableModel)
    (hirr : W.ModRepIsIrreducible 3)
    (ρ : Γℚ →* GL (Fin 2) (ZMod 3)) (hcont : Continuous ρ) (hsurj : Function.Surjective ρ)
    (hdet : ∀ σ : Γℚ, Matrix.GeneralLinearGroup.det (ρ σ) = modThreeCyclotomicChar σ)
    (htr : ∀ ℓ : ℕ, ℓ.Prime → W.IsGoodPrimeFor ℓ → ℓ ≠ 3 →
      ∀ A : ValuationSubring (AlgebraicClosure ℚ), A.LiesOverPrime ℓ →
        ∀ σ : Γℚ, A.IsFrobeniusAt σ ℓ →
          ((ρ σ : GL (Fin 2) (ZMod 3)) : Matrix (Fin 2) (Fin 2) (ZMod 3)).trace
            = (W.apOfModel ℓ : ZMod 3)) :
    ∀ q : ℕ, q.Prime → q ≠ 3 →
      ∀ A : ValuationSubring (AlgebraicClosure ℚ), A.LiesOverPrime q →
        (Nat.card ((A.inertiaSubgroupIn ℚ).map ρ)).Coprime q := by
  exact TameBridge.tame W hΔ hW ρ hcont hsurj hdet htr
