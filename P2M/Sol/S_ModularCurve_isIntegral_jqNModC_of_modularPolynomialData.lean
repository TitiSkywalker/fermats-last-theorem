import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_PhiGen
import Theorems.Thm_ModularCurve_coeff_jqModC_neg_one
import Theorems.Thm_ModularCurve_coeffMap_qExpand
import Theorems.Thm_ModularCurve_dedekindPsi_prime
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.Algebra.Field.NegOnePow
import Mathlib.Algebra.Field.Periodic
import Mathlib.Algebra.QuadraticDiscriminant
import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Nat.Factorization.PrimePow
import Mathlib.NumberTheory.ArithmeticFunction.Zeta
namespace P2MW.S_ModularCurve_isIntegral_jqNModC_of_modularPolynomialData

noncomputable section
open HahnSeries Polynomial IntermediateField

namespace ModularCurve
p2m_export "ModularCurve" "jqModC jqNModC jqModC_rat map_jqModC qExpand qExpand_coeff_of_not_dvd jq ModularPolynomialData qTwist qTwist_coeff qTwist_one_apply qTwist_qExpand evalAtJ_def EvalSymm coeffMap coeffMap_coeff coeffEmb coeff_jqModC_neg_one coeffMap_qExpand dedekindPsi_prime"
p2m_open "ModularCurve"
namespace SepFibre

section eval
variable {A B : Type*} [CommRing A] [CommRing B]

def ev (Φ : Polynomial (Polynomial ℤ)) (x y : A) : A := Φ.eval₂ (eval₂RingHom (Int.castRingHom A) x) y

theorem aeval_toRingHom_eq [Algebra ℤ A] (x : A) :
    (Polynomial.aeval (R := ℤ) x).toRingHom = eval₂RingHom (Int.castRingHom A) x :=
  Polynomial.ringHom_ext' (RingHom.ext_int _ _) (by simp)

theorem ev_eq_evalEval (Φ : Polynomial (Polynomial ℤ)) (x y : A) :
    ev Φ x y = (Φ.map (mapRingHom (Int.castRingHom A))).evalEval x y := by
  rw [ev, ← eval₂_eval₂RingHom_apply]

theorem map_ev (φ : A →+* B) (Φ : Polynomial (Polynomial ℤ)) (x y : A) :
    φ (ev Φ x y) = ev Φ (φ x) (φ y) := by
  rw [ev_eq_evalEval, ev_eq_evalEval, ← map_mapRingHom_evalEval φ, Polynomial.map_map, mapRingHom_comp,
    RingHom.ext_int (φ.comp (Int.castRingHom A)) (Int.castRingHom B)]

end eval

section rel
variable {N : ℕ} [NeZero N] (data : ModularPolynomialData N)

theorem coeffMap_injective {R S : Type*} [CommRing R] [CommRing S] {f : R →+* S} (hf : Function.Injective f) :
    Function.Injective (coeffMap f) := fun x y h => by
  ext k
  exact hf (by rw [← coeffMap_coeff, ← coeffMap_coeff, h])

theorem coeffMap_jqModC {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) : coeffMap f (jqModC R) = jqModC S :=
  map_jqModC f

theorem coeffMap_jqNModC {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (N : ℕ) [NeZero N] :
    coeffMap f (jqNModC R N) = jqNModC S N := by
  rw [jqNModC, coeffMap_qExpand, coeffMap_jqModC, jqNModC]

theorem ev_jq_int : ev data.Φ (jqModC ℤ) (jqNModC ℤ N) = 0 := by
  apply coeffMap_injective (f := Int.castRingHom ℚ) Int.cast_injective
  rw [map_ev, coeffMap_jqModC, coeffMap_jqNModC, map_zero, jqModC_rat, jqNModC, jqModC_rat]
  have h0 := data.eval_eq_zero
  rw [evalAtJ_def, aeval_toRingHom_eq] at h0
  exact h0

theorem ev_jq (A : Type*) [CommRing A] : ev data.Φ (jqModC A) (jqNModC A N) = 0 := by
  have h := congrArg (coeffMap (Int.castRingHom A)) (ev_jq_int data)
  rwa [map_ev, coeffMap_jqModC, coeffMap_jqNModC, map_zero] at h

end rel

section slice
variable {A B : Type*} [CommRing A] [CommRing B]

def slice (Φ : Polynomial (Polynomial ℤ)) (x : A) : Polynomial A :=
  (Φ.map (mapRingHom (Int.castRingHom A))).map (evalRingHom x)

theorem eval_slice (Φ : Polynomial (Polynomial ℤ)) (x y : A) : (slice Φ x).eval y = ev Φ x y := by
  rw [slice, map_evalRingHom_eval, ev_eq_evalEval]

theorem slice_monic {Φ : Polynomial (Polynomial ℤ)} (hΦ : Φ.Monic) (x : A) : (slice Φ x).Monic :=
  (hΦ.map _).map _

theorem slice_map (Φ : Polynomial (Polynomial ℤ)) (x : A) (φ : A →+* B) :
    (slice Φ x).map φ = slice Φ (φ x) := by
  simp only [slice, Polynomial.map_map]
  refine congrArg (fun f : Polynomial ℤ →+* B => Φ.map f) ?_
  exact Polynomial.ringHom_ext' (RingHom.ext_int _ _) (by simp)

end slice

section roots
variable (K : Type*) [Field K] {N : ℕ} [hN : Fact N.Prime] (data : ModularPolynomialData N)

variable (hsymm : EvalSymm data.Φ) (ζ : Kˣ) (hζ : IsPrimitiveRoot (ζ : K) N)

def root (i : Fin (N + 1)) : LaurentSeries K :=
  Fin.cases (qExpand K N (jqNModC K N)) (fun b => qTwist (ζ ^ (b : ℕ)) (jqModC K)) i

end roots

section noroot
variable (K : Type*) [Field K] {N : ℕ} [hN : Fact N.Prime] (data : ModularPolynomialData N) (hsymm : EvalSymm data.Φ)

theorem isIntegral_jqNModC {N : ℕ} [NeZero N] (data : ModularPolynomialData N) :
    IsIntegral (IntermediateField.adjoin K {jqModC K}) (jqNModC K N) := by
  set E := IntermediateField.adjoin K {jqModC K}
  let jE : E := ⟨jqModC K, IntermediateField.mem_adjoin_simple_self K (jqModC K)⟩
  refine ⟨slice data.Φ jE, slice_monic data.monic _, ?_⟩
  rw [← Polynomial.aeval_def, Polynomial.aeval_def, ← Polynomial.eval_map, slice_map, eval_slice]
  exact ev_jq data K

end noroot

end SepFibre

end ModularCurve
end

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_isIntegral_jqNModC_of_modularPolynomialData.ModularCurve in
theorem solution (K : Type*) [Field K] {N : ℕ} [NeZero N] (data : ModularPolynomialData N) :
    IsIntegral (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (jqNModC K N) :=
  SepFibre.isIntegral_jqNModC K data
