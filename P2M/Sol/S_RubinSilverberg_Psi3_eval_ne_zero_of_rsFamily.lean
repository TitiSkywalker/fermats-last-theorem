module
public import Mathlib.FieldTheory.RatFunc.AsPolynomial
public import Mathlib.AlgebraicGeometry.EllipticCurve.DivisionPolynomial.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.Algebra.Polynomial.Degree.Lemmas
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import Theorems.Thm_RubinSilverberg_rsMember_Psi3_eval_ne_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_Psi3_eval_ne_zero_of_rsFamily

open Polynomial RubinSilverberg

namespace Glue

theorem pullback_row {K : Type*} [Field K] [CharZero K] (ζ : K) (hζ : IsPrimitiveRoot ζ 5) {a b u₀ : K}
    (ha : a ≠ 0) (hb : b ≠ 0) (hu₀ : IsKleinDatum a b u₀) (l : K) (x : RatFunc K) :
    ((rsMember (RatFunc.C a) (RatFunc.C b) (RatFunc.C u₀) (RatFunc.C l) (RatFunc.X : RatFunc K)).Ψ₃).eval x ≠ 0 :=
  rsMember_Psi3_eval_ne_zero ζ hζ ha hb hu₀ l x
section maps
variable {R S : Type*} [CommRing R] [CommRing S] {Φ : Type*} [FunLike Φ R S] [RingHomClass Φ R S]
theorem map_kleinH (f : Φ) (u : R) : f (kleinH u) = kleinH (f u) := by
  simp [kleinH, map_add, map_mul, map_pow, map_ofNat]
theorem map_kleinT (f : Φ) (u : R) : f (kleinT u) = kleinT (f u) := by
  simp [kleinT, map_sub, map_add, map_mul, map_pow, map_ofNat]
theorem map_kleinHHom (f : Φ) (n d : R) : f (kleinHHom n d) = kleinHHom (f n) (f d) := by
  simp [kleinHHom, map_sub, map_add, map_mul, map_pow, map_ofNat]
theorem map_kleinTHom (f : Φ) (n d : R) : f (kleinTHom n d) = kleinTHom (f n) (f d) := by
  simp [kleinTHom, map_sub, map_add, map_mul, map_pow, map_ofNat]
end maps

section fieldmaps
variable {K L : Type*} [Field K] [Field L] {Φ : Type*} [FunLike Φ K L] [RingHomClass Φ K L]
theorem map_rsBeta (f : Φ) (u : K) : f (rsBeta u) = rsBeta (f u) := by
  simp [rsBeta, map_div₀, map_add, map_mul, map_pow, map_ofNat, map_kleinT]
theorem map_rsGamma (f : Φ) (u : K) : f (rsGamma u) = rsGamma (f u) := by
  simp [rsGamma, map_sub, map_add, map_mul, map_pow, map_ofNat, map_kleinT]
end fieldmaps

section aeval
variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem rsFamilyA_eq_aeval (a u₀ l : K) (x : F) :
    rsFamilyA (algebraMap K F a) (algebraMap K F u₀) (algebraMap K F l) x =
      aeval x (C (a / kleinH u₀) *
        kleinHHom (C (rsBeta u₀ + l * u₀) * X + C u₀) (C (rsGamma u₀ + l) * X + 1)) := by
  rw [map_mul, map_kleinHHom, aeval_C]
  simp only [map_add, map_mul, aeval_C, aeval_X, map_one, rsFamilyA, rsNum, rsDen, ← map_rsBeta,
    ← map_rsGamma, ← map_kleinH, map_div₀]
  ring

theorem rsFamilyB_eq_aeval (b u₀ l : K) (x : F) :
    rsFamilyB (algebraMap K F b) (algebraMap K F u₀) (algebraMap K F l) x =
      aeval x (C (b / kleinT u₀) *
        kleinTHom (C (rsBeta u₀ + l * u₀) * X + C u₀) (C (rsGamma u₀ + l) * X + 1)) := by
  rw [map_mul, map_kleinTHom, aeval_C]
  simp only [map_add, map_mul, aeval_C, aeval_X, map_one, rsFamilyB, rsNum, rsDen, ← map_rsBeta,
    ← map_rsGamma, ← map_kleinT, map_div₀]
  ring

end aeval

section eta
variable {K F : Type*} [Field K] [Field F] [Algebra K F] [Infinite F]

theorem map_eq_rsFamilyA_poly {a l : K} {u₀ : F} {pa : K[X]}
    (h : ∀ t : F, rsFamilyA (algebraMap K F a) u₀ (algebraMap K F l) t = (pa.map (algebraMap K F)).eval t) :
    pa.map (algebraMap K F) = C (algebraMap K F a / kleinH u₀) *
      kleinHHom (C (rsBeta u₀ + algebraMap K F l * u₀) * X + C u₀) (C (rsGamma u₀ + algebraMap K F l) * X + 1) := by
  apply Polynomial.funext
  intro t
  rw [← h t, ← coe_aeval_eq_eval, ← rsFamilyA_eq_aeval (K := F) (F := F)]
  simp

theorem map_eq_rsFamilyB_poly {b l : K} {u₀ : F} {pb : K[X]}
    (h : ∀ t : F, rsFamilyB (algebraMap K F b) u₀ (algebraMap K F l) t = (pb.map (algebraMap K F)).eval t) :
    pb.map (algebraMap K F) = C (algebraMap K F b / kleinT u₀) *
      kleinTHom (C (rsBeta u₀ + algebraMap K F l * u₀) * X + C u₀) (C (rsGamma u₀ + algebraMap K F l) * X + 1) := by
  apply Polynomial.funext
  intro t
  rw [← h t, ← coe_aeval_eq_eval, ← rsFamilyB_eq_aeval (K := F) (F := F)]
  simp

end eta

section coeff
variable {F : Type*} [Field F]

end coeff

section disc
variable {K F : Type*} [Field K] [Field F] [CharZero F] [Algebra K F]

omit [CharZero F] in
private theorem infinite_F [CharZero F] : Infinite F := Infinite.of_injective _ Nat.cast_injective

end disc

section dorge
variable {K F : Type*} [Field K] [Field F] [CharZero F] [IsAlgClosed F] [Algebra K F]

omit [IsAlgClosed F] [Algebra K F] in
private theorem infinite_F' : Infinite F := Infinite.of_injective _ Nat.cast_injective

omit [Algebra K F] in
theorem exists_prim5 : ∃ ζ : F, IsPrimitiveRoot ζ 5 := by
  obtain ⟨z, hz⟩ := IsAlgClosed.exists_root (cyclotomic 5 F) (by
    rw [degree_cyclotomic, Nat.totient_prime (by decide : Nat.Prime 5)]; norm_num)
  exact ⟨z, isRoot_cyclotomic_iff.mp hz⟩

theorem Psi3_eval_ne_zero_of_rsFamily_aux {a b l : K} {u₀ : F} (ha : a ≠ 0) (hb : b ≠ 0)
    (hu₀ : IsKleinDatum (algebraMap K F a) (algebraMap K F b) u₀) {pa pb : K[X]}
    (hpa : ∀ t : F, rsFamilyA (algebraMap K F a) u₀ (algebraMap K F l) t = (pa.map (algebraMap K F)).eval t)
    (hpb : ∀ t : F, rsFamilyB (algebraMap K F b) u₀ (algebraMap K F l) t = (pb.map (algebraMap K F)).eval t)
    (g : K[X]) : ((⟨0, 0, 0, pa, pb⟩ : WeierstrassCurve K[X]).Ψ₃).eval g ≠ 0 := by
  haveI := infinite_F' (F := F)
  obtain ⟨ζ, hζ⟩ := exists_prim5 (F := F)
  set A := algebraMap K F a
  set B := algebraMap K F b
  set L := algebraMap K F l
  have hA : A ≠ 0 := (_root_.map_ne_zero _).mpr ha
  have hB : B ≠ 0 := (_root_.map_ne_zero _).mpr hb

  set j : K[X] →+* RatFunc F := (algebraMap F[X] (RatFunc F)).comp (mapRingHom (algebraMap K F)) with hj
  have hjinj : Function.Injective j :=
    (IsFractionRing.injective F[X] (RatFunc F)).comp (map_injective _ (algebraMap K F).injective)
  have hjpa : j pa = rsFamilyA (RatFunc.C A) (RatFunc.C u₀) (RatFunc.C L) RatFunc.X := by
    rw [hj, RingHom.comp_apply, coe_mapRingHom, map_eq_rsFamilyA_poly hpa,
      ← RatFunc.aeval_X_left_eq_algebraMap, ← RatFunc.algebraMap_eq_C, ← rsFamilyA_eq_aeval]
  have hjpb : j pb = rsFamilyB (RatFunc.C B) (RatFunc.C u₀) (RatFunc.C L) RatFunc.X := by
    rw [hj, RingHom.comp_apply, coe_mapRingHom, map_eq_rsFamilyB_poly hpb,
      ← RatFunc.aeval_X_left_eq_algebraMap, ← RatFunc.algebraMap_eq_C, ← rsFamilyB_eq_aeval]
  have hmap : (⟨0, 0, 0, pa, pb⟩ : WeierstrassCurve K[X]).map j =
      rsMember (RatFunc.C A) (RatFunc.C B) (RatFunc.C u₀) (RatFunc.C L) RatFunc.X := by
    simp only [WeierstrassCurve.map, map_zero, hjpa, hjpb, rsMember]
  intro h0
  have h1 : (((⟨0, 0, 0, pa, pb⟩ : WeierstrassCurve K[X]).map j).Ψ₃).eval (j g) = 0 := by
    rw [WeierstrassCurve.map_Ψ₃, eval_map, eval₂_at_apply, h0, map_zero]
  rw [hmap] at h1
  exact pullback_row ζ hζ hA hB hu₀ L (j g) h1

end dorge

end Glue

open RubinSilverberg in

theorem solution {K F : Type*} [Field K] [Field F] [CharZero F] [IsAlgClosed F] [Algebra K F] {a b l : K} {u₀ : F} (ha : a ≠ 0) (hb : b ≠ 0) (hu₀ : IsKleinDatum (algebraMap K F a) (algebraMap K F b) u₀) {pa pb : Polynomial K} (hpa : ∀ t : F, rsFamilyA (algebraMap K F a) u₀ (algebraMap K F l) t = (pa.map (algebraMap K F)).eval t) (hpb : ∀ t : F, rsFamilyB (algebraMap K F b) u₀ (algebraMap K F l) t = (pb.map (algebraMap K F)).eval t) (g : Polynomial K) : ((⟨0, 0, 0, pa, pb⟩ : WeierstrassCurve (Polynomial K)).Ψ₃).eval g ≠ 0 :=
  Glue.Psi3_eval_ne_zero_of_rsFamily_aux ha hb hu₀ hpa hpb g

