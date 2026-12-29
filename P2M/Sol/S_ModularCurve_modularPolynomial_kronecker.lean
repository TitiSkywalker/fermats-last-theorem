module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_PhiGen
public import Definitions.Def_ModularCurve_JqCoeff
public import Theorems.Thm_ModularCurve_coeffMap_qExpand
public import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot
public import Theorems.Thm_ModularCurve_qExpand_jqModC_eq_pow_unconditional
public import Theorems.Thm_ModularCurve_transcendental_jqModC
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.Algebra.CharP.Lemmas
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_modularPolynomial_kronecker
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve~coeffEmb_qExpand P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve ModularCurve.PhiGen"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData coeffMap coeffMap_coeff coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqModC_rat map_jqModC coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime qExpand_jqModC_eq_pow_unconditional transcendental_jqModC coeffMap_injective"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

theorem coeffEmb_qExpand (n : ℕ) [NeZero n] (x : LaurentSeries ℚ) :
    coeffEmb K (qExpand ℚ n x) = qExpand K n (coeffEmb K x) :=
  coeffMap_qExpand (algebraMap ℚ K) n x

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData coeffMap coeffMap_coeff coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqModC_rat map_jqModC coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime qExpand_jqModC_eq_pow_unconditional transcendental_jqModC coeffMap_injective"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

def qTwistEquiv (u : Kˣ) : LaurentSeries K ≃+* LaurentSeries K where
  toFun := qTwist u
  invFun := qTwist u⁻¹
  left_inv := fun f => by
    show qTwist u⁻¹ (qTwist u f) = f
    rw [qTwist_qTwist, inv_mul_cancel, qTwist_one_apply]
  right_inv := fun f => by
    show qTwist u (qTwist u⁻¹ f) = f
    rw [qTwist_qTwist, mul_inv_cancel, qTwist_one_apply]
  map_mul' := map_mul _
  map_add' := map_add _

omit [Algebra ℚ K] in
@[scoped simp] theorem qTwistEquiv_apply (u : Kˣ) (f : LaurentSeries K) : qTwistEquiv u f = qTwist u f := rfl

theorem exists_isPrimitiveRoot_cyclotomicField (N : ℕ) [NeZero N] :
    ∃ z : CyclotomicField N ℚ, IsPrimitiveRoot z N := by
  haveI : NeZero ((N : ℕ) : ℚ) := ⟨Nat.cast_ne_zero.mpr (NeZero.ne N)⟩
  haveI : IsCyclotomicExtension {N} ℚ (CyclotomicField N ℚ) := CyclotomicField.isCyclotomicExtension N ℚ
  exact IsCyclotomicExtension.exists_isPrimitiveRoot ℚ (CyclotomicField N ℚ) (Set.mem_singleton N) (NeZero.ne N)

def cycUnit (N : ℕ) [NeZero N] : (CyclotomicField N ℚ)ˣ :=
  ((exists_isPrimitiveRoot_cyclotomicField N).choose_spec.isUnit (NeZero.ne N)).unit

theorem cycUnit_spec (N : ℕ) [NeZero N] :
    IsPrimitiveRoot ((cycUnit N : (CyclotomicField N ℚ)ˣ) : CyclotomicField N ℚ) N := by
  rw [cycUnit, IsUnit.unit_spec]
  exact (exists_isPrimitiveRoot_cyclotomicField N).choose_spec

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData coeffMap coeffMap_coeff coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqModC_rat map_jqModC coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime qExpand_jqModC_eq_pow_unconditional transcendental_jqModC coeffMap_injective"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData coeffMap coeffMap_coeff coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqModC_rat map_jqModC coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime qExpand_jqModC_eq_pow_unconditional transcendental_jqModC coeffMap_injective"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

private theorem prod_form_ne_zero (N : ℕ) (ζ : Kˣ) (p : ℕ) [NeZero p] (e : ℕ) [NeZero e]
    (u : Kˣ) :
    (Polynomial.X - Polynomial.C (qExpand K (p * (p * e)) (qTwist (u ^ (p * p)) (coeffEmb K jq)))) *
        ∏ b ∈ Finset.range p,
          (Polynomial.X - Polynomial.C (qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq)))) ≠ 0 :=
  mul_ne_zero (Polynomial.X_sub_C_ne_zero _)
    (Polynomial.monic_prod_of_monic _ _ fun _ _ => Polynomial.monic_X_sub_C _).ne_zero

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData coeffMap coeffMap_coeff coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqModC_rat map_jqModC coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime qExpand_jqModC_eq_pow_unconditional transcendental_jqModC coeffMap_injective"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

def phiAtSeed {R : Type*} [CommRing R] {n : ℕ} [NeZero n] (data : ModularPolynomialData n) (x : R) :
    Polynomial R :=
  data.Φ.map (Polynomial.eval₂RingHom (Int.castRingHom R) x)

theorem phiAtSeed_map {R S : Type*} [CommRing R] [CommRing S] {n : ℕ} [NeZero n]
    (data : ModularPolynomialData n) (x : R) (f : R →+* S) :
    (phiAtSeed data x).map f = phiAtSeed data (f x) := by
  rw [phiAtSeed, phiAtSeed, Polynomial.map_map]
  congr 1
  refine Polynomial.ringHom_ext' ?_ ?_
  · exact RingHom.ext_int _ _
  · simp

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData coeffMap coeffMap_coeff coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqModC_rat map_jqModC coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime qExpand_jqModC_eq_pow_unconditional transcendental_jqModC coeffMap_injective"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

section kronTransport

variable {R S : Type*} [CommRing R] [CommRing S]

private theorem kron_coeffMap_qTwist (σ : R →+* S) (u : Rˣ) (f : LaurentSeries R) :
    coeffMap σ (qTwist u f) = qTwist (Units.map σ.toMonoidHom u) (coeffMap σ f) := by
  ext k
  simp only [coeffMap_coeff, qTwist_coeff, map_mul]
  congr 1
  rw [← map_zpow, Units.coe_map]
  rfl

private theorem kron_comp_evalAtJ {L : Type*} [CommRing L] (φ : LaurentSeries ℚ →+* L) :
    φ.comp evalAtJ = Polynomial.eval₂RingHom (Int.castRingHom L) (φ jq) := by
  refine Polynomial.ringHom_ext (fun a => ?_) ?_
  · have h1 : evalAtJ (Polynomial.C a) = ((a : ℤ) : LaurentSeries ℚ) := by
      simp
    rw [RingHom.comp_apply, h1, map_intCast, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_C]
    simp
  · rw [RingHom.comp_apply, evalAtJ_X, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X]

end kronTransport
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"

section kronModel

variable (ℓ : ℕ) [hℓ : Fact (Nat.Prime ℓ)]

omit hℓ in

private theorem kron_root_pow :
    (AdjoinRoot.root (Polynomial.cyclotomic ℓ ℤ)) ^ ℓ = 1 := by
  obtain ⟨c, hc⟩ := Polynomial.cyclotomic.dvd_X_pow_sub_one ℓ ℤ
  have hmk : AdjoinRoot.mk (Polynomial.cyclotomic ℓ ℤ) (Polynomial.X ^ ℓ - 1) = 0 := by
    rw [hc, map_mul, AdjoinRoot.mk_self, zero_mul]
  have h0 : Polynomial.aeval (AdjoinRoot.root (Polynomial.cyclotomic ℓ ℤ))
      (Polynomial.X ^ ℓ - 1 : Polynomial ℤ) = 0 := by
    rw [AdjoinRoot.aeval_eq]
    exact hmk
  rw [map_sub, map_pow, Polynomial.aeval_X, map_one] at h0
  exact sub_eq_zero.mp h0

private def kronZeta : (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ))ˣ where
  val := AdjoinRoot.root (Polynomial.cyclotomic ℓ ℤ)
  inv := (AdjoinRoot.root (Polynomial.cyclotomic ℓ ℤ)) ^ (ℓ - 1)
  val_inv := by
    rw [← pow_succ']
    rw [Nat.sub_add_cancel hℓ.out.one_le]
    exact kron_root_pow ℓ
  inv_val := by
    rw [← pow_succ]
    rw [Nat.sub_add_cancel hℓ.out.one_le]
    exact kron_root_pow ℓ

private def kronTheta : AdjoinRoot (Polynomial.cyclotomic ℓ ℤ) →+* ZMod ℓ :=
  AdjoinRoot.lift (Int.castRingHom (ZMod ℓ)) 1 (by
    rw [Polynomial.eval₂_eq_eval_map, Polynomial.map_cyclotomic_int,
      Polynomial.eval_one_cyclotomic_prime, ZMod.natCast_self])

private def kronIota : AdjoinRoot (Polynomial.cyclotomic ℓ ℤ) →+* CyclotomicField ℓ ℚ :=
  AdjoinRoot.lift (Int.castRingHom (CyclotomicField ℓ ℚ))
    ((cycUnit ℓ : (CyclotomicField ℓ ℚ)ˣ) : CyclotomicField ℓ ℚ) (by
      rw [Polynomial.eval₂_eq_eval_map, Polynomial.map_cyclotomic_int]
      exact Polynomial.IsRoot.eq_zero
        ((cycUnit_spec ℓ).isRoot_cyclotomic hℓ.out.pos))

private theorem kronTheta_root :
    kronTheta ℓ (AdjoinRoot.root (Polynomial.cyclotomic ℓ ℤ)) = 1 :=
  AdjoinRoot.lift_root _

private theorem kronIota_root :
    kronIota ℓ (AdjoinRoot.root (Polynomial.cyclotomic ℓ ℤ))
      = ((cycUnit ℓ : (CyclotomicField ℓ ℚ)ˣ) : CyclotomicField ℓ ℚ) :=
  AdjoinRoot.lift_root _

private theorem kronTheta_units_zeta :
    Units.map (kronTheta ℓ).toMonoidHom (kronZeta ℓ) = 1 :=
  Units.ext (by rw [Units.coe_map, Units.val_one]; exact kronTheta_root ℓ)

private theorem kronIota_units_zeta :
    Units.map (kronIota ℓ).toMonoidHom (kronZeta ℓ) = cycUnit ℓ :=
  Units.ext (by rw [Units.coe_map]; exact kronIota_root ℓ)

private theorem kronIota_injective : Function.Injective (kronIota ℓ) := by
  rw [injective_iff_map_eq_zero]
  intro a ha
  obtain ⟨g, rfl⟩ := AdjoinRoot.mk_surjective a
  rw [kronIota, AdjoinRoot.lift_mk] at ha
  rw [AdjoinRoot.mk_eq_zero]
  have hq : Polynomial.aeval ((cycUnit ℓ : (CyclotomicField ℓ ℚ)ˣ) : CyclotomicField ℓ ℚ)
      (g.map (Int.castRingHom ℚ)) = 0 := by
    rw [Polynomial.aeval_def, Polynomial.eval₂_map,
      show (algebraMap ℚ (CyclotomicField ℓ ℚ)).comp (Int.castRingHom ℚ)
        = Int.castRingHom (CyclotomicField ℓ ℚ) from RingHom.ext_int _ _]
    exact ha
  have hdvd : Polynomial.cyclotomic ℓ ℚ ∣ g.map (Int.castRingHom ℚ) := by
    rw [Polynomial.cyclotomic_eq_minpoly_rat (cycUnit_spec ℓ) hℓ.out.pos]
    exact minpoly.dvd ℚ _ hq
  rw [← Polynomial.map_cyclotomic_int ℓ ℚ] at hdvd
  exact (Polynomial.map_dvd_map (Int.castRingHom ℚ) Int.cast_injective
    (Polynomial.cyclotomic.monic ℓ ℤ)).mp hdvd

private theorem kron_charP_laurent : CharP (LaurentSeries (ZMod ℓ)) ℓ := by
  constructor
  intro x
  rw [← map_natCast (HahnSeries.C : ZMod ℓ →+* LaurentSeries (ZMod ℓ)) x,
    ← map_zero (HahnSeries.C : ZMod ℓ →+* LaurentSeries (ZMod ℓ)),
    HahnSeries.C_injective.eq_iff]
  exact CharP.cast_eq_zero_iff (ZMod ℓ) ℓ x

private theorem kron_charP_poly : CharP (Polynomial (LaurentSeries (ZMod ℓ))) ℓ := by
  haveI := kron_charP_laurent ℓ
  constructor
  intro x
  rw [← map_natCast (Polynomial.C : LaurentSeries (ZMod ℓ) →+* Polynomial (LaurentSeries (ZMod ℓ))) x,
    ← map_zero (Polynomial.C : LaurentSeries (ZMod ℓ) →+* Polynomial (LaurentSeries (ZMod ℓ))),
    Polynomial.C_injective.eq_iff]
  exact CharP.cast_eq_zero_iff (LaurentSeries (ZMod ℓ)) ℓ x

omit hℓ in

private theorem kron_coeffEmb_jq :
    coeffEmb (CyclotomicField ℓ ℚ) jq = jqModC (CyclotomicField ℓ ℚ) := by
  rw [coeffEmb, ← jqModC_rat]
  exact map_jqModC (algebraMap ℚ (CyclotomicField ℓ ℚ))

private theorem kron_specialized (data : ModularPolynomialData ℓ) :
    phiAtSeed data (jqModC (ZMod ℓ))
      = (Polynomial.X - Polynomial.C (jqModC (ZMod ℓ) ^ ℓ))
        * (Polynomial.X ^ ℓ - Polynomial.C (jqModC (ZMod ℓ))) := by
  classical

  have hK := ModularCurve.PhiGen.splits_of_prime ℓ (cycUnit ℓ) (cycUnit_spec ℓ) data
  have hLK : data.Φ.map (((coeffEmb (CyclotomicField ℓ ℚ)).comp (qExpand ℚ ℓ)).comp evalAtJ)
      = phiAtSeed data (qExpand (CyclotomicField ℓ ℚ) ℓ (jqModC (CyclotomicField ℓ ℚ))) := by
    have hseed : ((coeffEmb (CyclotomicField ℓ ℚ)).comp (qExpand ℚ ℓ)) jq
        = qExpand (CyclotomicField ℓ ℚ) ℓ (jqModC (CyclotomicField ℓ ℚ)) := by
      rw [RingHom.comp_apply, coeffEmb_qExpand, kron_coeffEmb_jq]
    rw [kron_comp_evalAtJ, hseed, phiAtSeed]

  have hseedO : coeffMap (kronIota ℓ)
      (qExpand (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)) ℓ
        (jqModC (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ))))
      = qExpand (CyclotomicField ℓ ℚ) ℓ (jqModC (CyclotomicField ℓ ℚ)) := by
    rw [coeffMap_qExpand]
    congr 1
    exact map_jqModC (kronIota ℓ)
  have hmapProd :
      ((Polynomial.X - Polynomial.C (qExpand (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)) (ℓ * ℓ)
          (jqModC (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)))))
        * ∏ b : Fin ℓ, (Polynomial.X - Polynomial.C (qTwist ((kronZeta ℓ) ^ (b : ℕ))
            (jqModC (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)))))).map (coeffMap (kronIota ℓ))
      = phiProd ℓ (conj ℓ (cycUnit ℓ)) := by
    rw [phiProd, Fin.prod_univ_succ, Polynomial.map_mul]
    congr 1
    · rw [Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C, conj_zero]
      congr 2
      rw [coeffMap_qExpand, kron_coeffEmb_jq]
      congr 1
      exact map_jqModC (kronIota ℓ)
    · rw [← Polynomial.coe_mapRingHom, map_prod]
      refine Finset.prod_congr rfl fun b _ => ?_
      rw [Polynomial.coe_mapRingHom, Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C,
        conj_succ, kron_coeffMap_qTwist, map_pow, kronIota_units_zeta, kron_coeffEmb_jq]
      exact congrArg
        (fun z => Polynomial.X - Polynomial.C (qTwist (cycUnit ℓ ^ (b : ℕ)) z))
        (map_jqModC (kronIota ℓ))
  have hO : phiAtSeed data
      (qExpand (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)) ℓ
        (jqModC (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ))))
      = (Polynomial.X - Polynomial.C (qExpand (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)) (ℓ * ℓ)
          (jqModC (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)))))
        * ∏ b : Fin ℓ, (Polynomial.X - Polynomial.C (qTwist ((kronZeta ℓ) ^ (b : ℕ))
            (jqModC (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ))))) := by
    apply Polynomial.map_injective (coeffMap (kronIota ℓ))
      (ModularCurve.coeffMap_injective (kronIota_injective ℓ))
    rw [phiAtSeed_map, hseedO, hmapProd, ← hLK]
    exact hK

  have hPush := congrArg (Polynomial.map (coeffMap (kronTheta ℓ))) hO
  rw [phiAtSeed_map] at hPush
  have hseedθ : coeffMap (kronTheta ℓ)
      (qExpand (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)) ℓ
        (jqModC (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ))))
      = qExpand (ZMod ℓ) ℓ (jqModC (ZMod ℓ)) := by
    rw [coeffMap_qExpand]
    congr 1
    exact map_jqModC (kronTheta ℓ)
  rw [hseedθ] at hPush
  have hmapθ :
      ((Polynomial.X - Polynomial.C (qExpand (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)) (ℓ * ℓ)
          (jqModC (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)))))
        * ∏ b : Fin ℓ, (Polynomial.X - Polynomial.C (qTwist ((kronZeta ℓ) ^ (b : ℕ))
            (jqModC (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)))))).map (coeffMap (kronTheta ℓ))
      = (Polynomial.X - Polynomial.C (qExpand (ZMod ℓ) (ℓ * ℓ) (jqModC (ZMod ℓ))))
        * (Polynomial.X - Polynomial.C (jqModC (ZMod ℓ))) ^ ℓ := by
    rw [Polynomial.map_mul]
    congr 1
    · rw [Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C]
      congr 2
      rw [coeffMap_qExpand]
      congr 1
      exact map_jqModC (kronTheta ℓ)
    · rw [← Polynomial.coe_mapRingHom, map_prod]
      have hfac : ∀ b : Fin ℓ,
          (Polynomial.mapRingHom (coeffMap (kronTheta ℓ)))
            (Polynomial.X - Polynomial.C (qTwist ((kronZeta ℓ) ^ (b : ℕ))
              (jqModC (AdjoinRoot (Polynomial.cyclotomic ℓ ℤ)))))
          = Polynomial.X - Polynomial.C (jqModC (ZMod ℓ)) := by
        intro b
        rw [Polynomial.coe_mapRingHom, Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C,
          kron_coeffMap_qTwist, map_pow, kronTheta_units_zeta, one_pow, qTwist_one_apply]
        congr 2
        exact map_jqModC (kronTheta ℓ)
      rw [Finset.prod_congr rfl fun b _ => hfac b, Finset.prod_const, Finset.card_univ,
        Fintype.card_fin]
  rw [hmapθ] at hPush

  haveI := kron_charP_laurent ℓ
  haveI := kron_charP_poly ℓ
  have hpow : qExpand (ZMod ℓ) ℓ (jqModC (ZMod ℓ)) = jqModC (ZMod ℓ) ^ ℓ :=
    ModularCurve.qExpand_jqModC_eq_pow_unconditional (ZMod ℓ)
  have hfrob : (Polynomial.X - Polynomial.C (jqModC (ZMod ℓ))) ^ ℓ
      = Polynomial.X ^ ℓ - Polynomial.C (jqModC (ZMod ℓ) ^ ℓ) := by
    rw [sub_pow_char, Polynomial.C_pow]
  have hspread : qExpand (ZMod ℓ) (ℓ * ℓ) (jqModC (ZMod ℓ))
      = qExpand (ZMod ℓ) ℓ (jqModC (ZMod ℓ)) ^ ℓ :=
    ((qExpand_qExpand ℓ ℓ (jqModC (ZMod ℓ))).symm).trans
      ((congrArg (qExpand (ZMod ℓ) ℓ) hpow).trans
        (map_pow (qExpand (ZMod ℓ) ℓ) (jqModC (ZMod ℓ)) ℓ))
  rw [hspread, hfrob, ← hpow] at hPush
  apply Polynomial.map_injective (qExpand (ZMod ℓ) ℓ) (qExpand_injective ℓ)
  rw [phiAtSeed_map, Polynomial.map_mul, Polynomial.map_sub, Polynomial.map_sub,
    Polynomial.map_pow, Polynomial.map_X, Polynomial.map_C, Polynomial.map_C, map_pow]
  exact hPush

end kronModel
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_injective qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ evalAtJ_X ModularPolynomialData coeffMap coeffMap_coeff coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand jqModC jqModC_rat map_jqModC coeffMap_qExpand PhiGen.splits_prime_at_slot PhiGen.splits_of_prime qExpand_jqModC_eq_pow_unconditional transcendental_jqModC coeffMap_injective" end ModularCurve
p2m_open_scoped "ModularCurve" in
open ModularCurve.W1 in
private theorem ModularCurve.phiAtSeed_map_intCast_zmod_eq (ℓ : ℕ) [hℓ : Fact (Nat.Prime ℓ)] (data : ModularPolynomialData ℓ) : data.Φ.map (Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries (ZMod ℓ))) (jqModC (ZMod ℓ))) = (Polynomial.X - Polynomial.C (jqModC (ZMod ℓ) ^ ℓ)) * (Polynomial.X ^ ℓ - Polynomial.C (jqModC (ZMod ℓ))) :=
  kron_specialized ℓ data

p2m_open_scoped "ModularCurve" in
open ModularCurve.W1 in
private theorem ModularCurve.modularPolynomial_kronecker (ℓ : ℕ) [hℓ : Fact (Nat.Prime ℓ)] (data : ModularPolynomialData ℓ) : data.Φ.map (Polynomial.mapRingHom (Int.castRingHom (ZMod ℓ))) = (Polynomial.C Polynomial.X ^ ℓ - Polynomial.X) * (Polynomial.C Polynomial.X - Polynomial.X ^ ℓ) := by
  classical

  have hcomp : (Polynomial.eval₂RingHom
        (algebraMap (ZMod ℓ) (LaurentSeries (ZMod ℓ))) (jqModC (ZMod ℓ))).comp
        (Polynomial.mapRingHom (Int.castRingHom (ZMod ℓ)))
      = Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries (ZMod ℓ))) (jqModC (ZMod ℓ)) := by
    refine Polynomial.ringHom_ext (fun a => ?_) ?_
    · rw [RingHom.comp_apply, Polynomial.coe_mapRingHom, Polynomial.map_C,
        Polynomial.coe_eval₂RingHom, Polynomial.eval₂_C, Polynomial.coe_eval₂RingHom,
        Polynomial.eval₂_C]
      exact map_intCast (algebraMap (ZMod ℓ) (LaurentSeries (ZMod ℓ))) a
    · rw [RingHom.comp_apply, Polynomial.coe_mapRingHom, Polynomial.map_X,
        Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X, Polynomial.coe_eval₂RingHom,
        Polynomial.eval₂_X]

  have hmap0 : ((data.Φ.map (Polynomial.mapRingHom (Int.castRingHom (ZMod ℓ))))
      - ((Polynomial.C Polynomial.X ^ ℓ - Polynomial.X)
        * (Polynomial.C Polynomial.X - Polynomial.X ^ ℓ))).map
        (Polynomial.eval₂RingHom
          (algebraMap (ZMod ℓ) (LaurentSeries (ZMod ℓ))) (jqModC (ZMod ℓ))) = 0 := by
    rw [Polynomial.map_sub, Polynomial.map_map, hcomp,
      ModularCurve.phiAtSeed_map_intCast_zmod_eq ℓ data]
    simp only [Polynomial.map_mul, Polynomial.map_sub, Polynomial.map_pow, Polynomial.map_C,
      Polynomial.map_X]
    rw [show (Polynomial.eval₂RingHom
        (algebraMap (ZMod ℓ) (LaurentSeries (ZMod ℓ))) (jqModC (ZMod ℓ)))
        Polynomial.X = jqModC (ZMod ℓ) from by
      rw [Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X]]
    rw [← Polynomial.C_pow]
    ring

  have hcoeff : ∀ n, ((data.Φ.map (Polynomial.mapRingHom (Int.castRingHom (ZMod ℓ))))
      - ((Polynomial.C Polynomial.X ^ ℓ - Polynomial.X)
        * (Polynomial.C Polynomial.X - Polynomial.X ^ ℓ))).coeff n = 0 := by
    intro n
    by_contra hne
    refine ModularCurve.transcendental_jqModC (ZMod ℓ) ⟨_, hne, ?_⟩
    have h := congrArg (fun P : Polynomial (LaurentSeries (ZMod ℓ)) => P.coeff n) hmap0
    simp only [Polynomial.coeff_map, Polynomial.coeff_zero] at h
    rw [Polynomial.aeval_def]
    exact h
  refine sub_eq_zero.mp (Polynomial.ext fun n => ?_)
  rw [hcoeff n, Polynomial.coeff_zero]

end
p2m_reactivate "P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve.W1"

p2m_open "ModularCurve~coeffEmb_qExpand" in open _root_.P2MW.S_ModularCurve_modularPolynomial_kronecker.ModularCurve in

theorem solution (ℓ : ℕ) [hℓ : Fact (Nat.Prime ℓ)] (data : ModularPolynomialData ℓ) : data.Φ.map (Polynomial.mapRingHom (Int.castRingHom (ZMod ℓ))) = (Polynomial.C Polynomial.X ^ ℓ - Polynomial.X) * (Polynomial.C Polynomial.X - Polynomial.X ^ ℓ) :=
  ModularCurve.modularPolynomial_kronecker ℓ data

